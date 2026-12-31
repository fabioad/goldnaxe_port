/*
 * Golden Axe (Sega System 16B) - Selecao de personagem: carrossel, placas e espadas
 * Pseudo-C do Ghidra 12.1.3, ROM $020FC a $028D7. Serve para leitura: nao compila.
 * obj = registrador A6 (objeto em execucao); a5 = registrador A5.
 */
#define FLAGS                      0x00
#define MANIPULADOR                0x02
#define QUADRO                     0x06
#define ORDEM_DE_DESENHO           0x09
#define PALETA                     0x0B
#define X                          0x10
#define Z                          0x14
#define Y                          0x18
#define ESTADO                     0x22
#define PASSO_DO_SCRIPT            0x23
#define DURACAO_DO_PASSO           0x24
#define TEMPORIZADOR               0x26
#define X_BASE                     0x2C
#define REGISTRO_DE_IA             0x38
#define VEL_X                      0x40
#define ACEL_X                     0x42
#define ALVO_VEL_X                 0x44
#define VEL_Z                      0x46
#define ACEL_Z                     0x48
#define VEL_Y                      0x4C

/* $020FC */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_020FC(void)

{
  undefined2 *puVar1;
  short sVar2;
  char cVar3;
  undefined2 *puVar4;
  
  _DAT_00140000 = 0x35;
  do {
    sVar2 = sub_02166();
  } while (sVar2 != 0);
  cVar3 = '\0';
  sVar2 = 2;
  puVar1 = &ram_C180;
  do {
    puVar4 = puVar1;
    *(char *)(puVar4 + -0x9d) = cVar3;
    *(char *)(puVar4 + 0x23) = cVar3;
    *(undefined1 *)(puVar4 + -0xba) = 0x80;
    cVar3 = cVar3 + '\x01';
    sVar2 = sVar2 + -1;
    puVar1 = puVar4 + 0x40;
  } while (sVar2 != -1);
  if ((DAT_0000d345 & '\x01' << (ram0x0000d33a & 7)) != 0) {
    puVar4[0x40] = 0x8000;
    puVar4[0x4f] = 0x1494;
    puVar4[0x50] = 0x1000;
    *(code **)(puVar4 + 0x41) = sub_0218E;
    return;
  }
  return;
}

/* $02166 */
void sub_02166(void)

{
  uint uVar1;
  uint uVar2;
  short sVar3;
  short sVar4;
  short *in_A0;
  undefined2 *puVar5;
  undefined2 *puVar6;
  undefined2 *puVar7;
  undefined2 *puVar8;
  
  puVar5 = (undefined2 *)(&DAT_00100c00 + *in_A0);
  uVar1 = *(uint *)(in_A0 + 1);
  puVar7 = *(undefined2 **)(in_A0 + 3);
  uVar2 = uVar1 << 0x10 | uVar1 >> 0x10;
  do {
    uVar2 = uVar2 << 0x10 | uVar2 >> 0x10;
    puVar6 = puVar5;
    puVar8 = puVar7;
    do {
      puVar7 = puVar8 + 1;
      *puVar6 = *puVar8;
      sVar4 = (short)(uVar2 >> 0x10);
      sVar3 = (short)uVar2 + -1;
      uVar2 = CONCAT22(sVar4,sVar3);
      puVar6 = puVar6 + 1;
      puVar8 = puVar7;
    } while (sVar3 != -1);
    puVar5 = puVar5 + 0x40;
    sVar4 = sVar4 + -1;
    uVar2 = CONCAT22((short)uVar1,sVar4);
  } while (sVar4 != -1);
  return;
}

/* $0218E */
ushort sub_0218E(void)

{
  ushort uVar1;
  int obj;
  
  uVar1 = aleatorio();
  uVar1 = uVar1 & 3;
  if (uVar1 == 0) {
    *(short *)(obj + VEL_X) = *(short *)(obj + VEL_X) + 1;
    uVar1 = sub_021B4();
  }
  return uVar1;
}

/* $021B4 */
void sub_021B4(void)

{
  byte bVar1;
  short in_D0w;
  short sVar2;
  byte *obj;
  
  sVar2 = 0xf;
  do {
    if (-1 < *(short *)obj) {
      obj[FLAGS] = 0x80;
      obj[1] = 0;
      *(code **)(obj + MANIPULADOR) = sub_0224C;
      obj[ORDEM_DE_DESENHO] = 1;
      obj[0xd] = 0;
      obj[PASSO_DO_SCRIPT] = 0;
      obj[DURACAO_DO_PASSO] = 0;
      obj[VEL_X] = 6;
      bVar1 = *(byte *)((int)(short)(in_D0w * 2) + (int)in_D0w + 0x2918);
      if ((bVar1 & 1) != 0) {
        *obj = *obj | 1;
      }
      sVar2 = 0x287;
      if ((bVar1 & 2) != 0) {
        sVar2 = 0x28d;
      }
      *(short *)(obj + QUADRO) = sVar2;
      sub_079B4();
      obj[VEL_Y] = 0;
      obj[0x4d] = 0;
      obj[0x4e] = 0;
      obj[0x4f] = 0x30;
      obj[0x50] = 8;
      obj[0x51] = 0;
      obj[PALETA] = 0x59;
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    obj = obj + 0x80;
    sVar2 = sVar2 + -1;
  } while (sVar2 != -1);
  return;
}

/* $0224C */
void sub_0224C(void)

{
  short sVar1;
  byte *obj;
  
  if (*(short *)(obj + VEL_Y) == 0) {
    obj[DURACAO_DO_PASSO] = obj[DURACAO_DO_PASSO] + 1;
    if (obj[DURACAO_DO_PASSO] < obj[VEL_X]) goto LAB_000022b4;
    obj[DURACAO_DO_PASSO] = 0;
    *(short *)(obj + QUADRO) = *(short *)(obj + QUADRO) + 1;
    obj[PASSO_DO_SCRIPT] = obj[PASSO_DO_SCRIPT] + 1;
    if (obj[PASSO_DO_SCRIPT] < 5) goto LAB_000022b4;
    sVar1 = 0xf;
    if (*(short *)(obj + QUADRO) != 0x28c) {
      sVar1 = 0x1b;
    }
    *(short *)(obj + Y) = sVar1 + *(short *)(obj + Y);
    obj[VEL_Y] = 2;
    obj[0x4d] = 0;
  }
  else if ((*obj & 8) == 0) {
    obj[FLAGS] = 0;
    obj[1] = 0;
    libera_paleta();
    oculta_sprite();
    return;
  }
  sub_045EC();
  integra_y();
LAB_000022b4:
  desenha_topo_centro();
  return;
}

/* $022BA */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_022BA(void)

{
  if ((contador_de_quadros._0_1_ != '\0') &&
     (ram_EC2C = (char)contador_de_quadros, (char)contador_de_quadros == '\0')) {
    ram_EC2C = '\x01';
  }
  ram_C038 = 0xe000;
  ram_C03C = 0xc180;
  objetos._0_2_ = 0x8000;
  ram0xffffc002 = carrossel_personagem;
  ram_C03A = 0xc000;
  ram_C009 = 2;
  ram_C00D = 0x81;
  ram_C023 = 0;
  ram_C024 = 1;
  ram_C028 = PTR_DAT_00002946;
  puRamffffc04a = PTR_DAT_0000294a;
  ram_C00B = (undefined1)DAT_0000294e;
  ram_C040 = DAT_00002950;
  ram_C04E = 0x1050;
  ram_C050 = 0x1494;
  ram_C034 = 0x1000;
  ram_C042 = 0x20;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $022CC */
void sub_022CC(void)

{
  if ((contador_de_quadros._0_1_ != '\0') &&
     (ram_EC2C = (char)contador_de_quadros, (char)contador_de_quadros == '\0')) {
    ram_EC2C = '\x01';
  }
  ram_C1B8 = 0xe080;
  ram_C1BC = 0xc000;
  ram_C180 = 0x8000;
  ram_C182 = carrossel_personagem;
  ram_C1BA = 0xc180;
  ram_C189 = 2;
  ram_C18D = 0x81;
  ram_C1A3 = 0;
  ram_C1A4 = 1;
  ram_C1A8 = PTR_DAT_00002946;
  ram_C1CA = PTR_DAT_0000294a;
  ram_C18B = (undefined1)DAT_0000294e;
  ram_C1C0 = DAT_00002950;
  ram_C1CE = 0x10e8;
  ram_C1D0 = 0x1494;
  ram_C1B4 = 0x1000;
  ram_C1C2 = 0x20;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $0236A */
void sub_0236A(void)

{
  sub_0238E();
  return;
}

/* $02372 */
void sub_02372(void)

{
  char *pcVar1;
  short sVar2;
  byte bVar3;
  char extraout_D1b;
  char cVar4;
  int iVar5;
  
  if ((ram_EC28 & 1) != 0) {
    sub_0238E();
  }
  sVar2 = ram_C1BC;
  if ((ram_EC29 & 1) != 0) {
    iVar5 = (int)ram_C1BC;
    if (-1 < ram_C1C8) {
      bVar3 = ram_C1A2;
      if (*(char *)(iVar5 + 0x48) != '\0') {
        cVar4 = '\x01';
        if (ram_C1C4 == 0) goto LAB_000023b4;
        if (ram_C1C4 < 0) {
          cVar4 = -1;
        }
        do {
          bVar3 = cVar4 + bVar3;
          if ((char)bVar3 < '\0') {
            bVar3 = 2;
          }
          else if (2 < bVar3) {
            bVar3 = 0;
          }
LAB_000023b4:
        } while (bVar3 == *(byte *)(iVar5 + 0x22));
      }
      *(byte *)(ram_C1B8 + 0x37) = bVar3;
      ram_C1C8 = -1;
      sub_023E8();
      if (-1 < *(char *)(iVar5 + 0x48)) {
        iVar5 = (int)sVar2;
        do {
          *(undefined1 *)(iVar5 + 0x47) = 0;
          if (extraout_D1b == *(char *)(iVar5 + 0x46)) {
            *(char *)(iVar5 + 0x47) = *(char *)(iVar5 + 0x47) + '\x01';
          }
          pcVar1 = (char *)(iVar5 + 0x46);
          iVar5 = iVar5 + 0x80;
        } while (*pcVar1 != '\x02');
      }
    }
  }
  return;
}

/* $0238E */
void sub_0238E(void)

{
  short sVar1;
  char *pcVar2;
  byte bVar3;
  char extraout_D1b;
  char cVar4;
  int iVar5;
  int obj;
  
  sVar1 = *(short *)(obj + 0x3c);
  iVar5 = (int)sVar1;
  if (-1 < *(char *)(obj + ACEL_Z)) {
    bVar3 = *(byte *)(obj + ESTADO);
    if (*(char *)(iVar5 + 0x48) != '\0') {
      cVar4 = '\x01';
      if (*(short *)(obj + ALVO_VEL_X) == 0) goto LAB_000023b4;
      if (*(short *)(obj + ALVO_VEL_X) < 0) {
        cVar4 = -1;
      }
      do {
        bVar3 = cVar4 + bVar3;
        if ((char)bVar3 < '\0') {
          bVar3 = 2;
        }
        else if (2 < bVar3) {
          bVar3 = 0;
        }
LAB_000023b4:
      } while (bVar3 == *(byte *)(iVar5 + 0x22));
    }
    *(byte *)(*(short *)(obj + REGISTRO_DE_IA) + 0x37) = bVar3;
    *(undefined1 *)(obj + ACEL_Z) = 0xff;
    sub_023E8();
    if (-1 < *(char *)(iVar5 + 0x48)) {
      iVar5 = (int)sVar1;
      do {
        *(undefined1 *)(iVar5 + 0x47) = 0;
        if (extraout_D1b == *(char *)(iVar5 + 0x46)) {
          *(char *)(iVar5 + 0x47) = *(char *)(iVar5 + 0x47) + '\x01';
        }
        pcVar2 = (char *)(iVar5 + 0x46);
        iVar5 = iVar5 + 0x80;
      } while (*pcVar2 != '\x02');
    }
  }
  return;
}

/* $023E8 */
void sub_023E8(void)

{
  char *pcVar1;
  char in_D1b;
  undefined1 unaff_D2b;
  int obj;
  
  do {
    *(undefined1 *)(obj + 0x47) = unaff_D2b;
    if (in_D1b == *(char *)(obj + VEL_Z)) {
      *(char *)(obj + 0x47) = *(char *)(obj + 0x47) + '\x01';
    }
    pcVar1 = (char *)(obj + VEL_Z);
    obj = obj + 0x80;
  } while (*pcVar1 != '\x02');
  return;
}

/* $02404 */
void sub_02404(void)

{
  byte *pbVar1;
  byte bVar2;
  int iVar3;
  int obj;
  
  if (*(char *)(obj + 0x47) == '\x02') {
    iVar3 = (int)*(short *)(obj + 0x3a);
    if (*(char *)(*(short *)(iVar3 + 0x38) + 0x37) != *(char *)(iVar3 + 0x22)) {
      return;
    }
    if (*(short *)(iVar3 + 0x44) != 0) {
      return;
    }
    pbVar1 = (byte *)(obj + 0x49);
    bVar2 = *pbVar1;
    *pbVar1 = *pbVar1 | 0x80;
    if (bVar2 == 0) {
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
  }
  else {
    pbVar1 = (byte *)(obj + 0x49);
    bVar2 = *pbVar1;
    *pbVar1 = *pbVar1 | 0x80;
    if (bVar2 == 0) {
                    /* WARNING: Subroutine does not return */
      toca_som();
    }
  }
  if ((*(char *)(obj + PASSO_DO_SCRIPT) == '\0') && (*(char *)(obj + DURACAO_DO_PASSO) == '\x01')) {
    *(undefined1 *)(obj + VEL_Y) = 0;
    return;
  }
  return;
}

/* $02490  Move o personagem na elipse do carrossel usando a tabela de seno. */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void carrossel_personagem(void)

{
  byte bVar2;
  short sVar1;
  undefined2 uVar3;
  short extraout_D1w;
  ushort uVar4;
  char cVar5;
  short *unaff_A4;
  int obj;
  bool bVar6;
  
  restaura_posicao();
  if (*(char *)(obj + 0x47) != '\0') {
    sub_02404();
  }
  if (*(byte *)(obj + VEL_Z) < 2) {
    if (((*(byte *)(obj + VEL_Z) != 1) && (-1 < *(char *)(obj + ACEL_Z))) &&
       (*(short *)(obj + ALVO_VEL_X) == 0)) {
      bVar2 = *(byte *)(*(short *)(obj + REGISTRO_DE_IA) + 0x1e);
      if (((bVar2 & 7) != 0) && (bVar2 = sub_0236A(), *(char *)(obj + ACEL_Z) < '\0')) {
        if ((-1 < *unaff_A4) || (*(char *)(unaff_A4 + 0x24) < '\0')) {
          bVar6 = contador_de_quadros._0_1_ == 0;
          contador_de_quadros._0_1_ = contador_de_quadros._0_1_ | 0x80;
          if (bVar6) {
            contador_de_quadros._1_1_ = ram_EC2C;
          }
          ram_EC2C = 0x100;
        }
        sub_02404();
        sub_02510();
        return;
      }
      if ((bVar2 & 0xc0) != 0) {
        uVar3 = 3;
        if ((bVar2 & 0x80) == 0) {
          uVar3 = 0xfffd;
        }
        *(undefined2 *)(obj + ALVO_VEL_X) = uVar3;
      }
    }
    uVar4 = *(short *)(obj + VEL_X) + *(short *)(*(short *)(obj + 0x3a) + 0x44);
    if (uVar4 == 0x202) {
      uVar4 = 0x201;
    }
    else if (uVar4 == 0xfffe) {
      uVar4 = 0xffff;
    }
    *(ushort *)(obj + VEL_X) = uVar4 & 0x1ff;
    sVar1 = seno_cosseno();
    uVar4 = extraout_D1w * *(short *)(obj + ACEL_X);
    *(ushort *)(obj + X) =
         *(short *)(obj + 0x4e) + ((short)uVar4 >> 8) + (ushort)((uVar4 >> 7 & 1) != 0);
    *(short *)(obj + Z) = *(short *)(obj + 0x50) + -sVar1 / 10;
    sVar1 = sVar1 + 0x100;
    if (sVar1 == 0x200) {
      sVar1 = 0x1ff;
    }
    *(char *)(obj + 0xe) = (char)(sVar1 >> 5);
    if (*(char *)(obj + VEL_Y) == '\0') {
      *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
    }
    script_simples_salvando();
    desenha_base_centro();
    return;
  }
  sub_02510();
  cVar5 = '\0';
  sVar1 = unaff_A4[0x20];
  if (((sVar1 != 0x100) && (cVar5 = '\x01', sVar1 != 0x1ab)) && (cVar5 = '\x02', sVar1 != 0x55)) {
    return;
  }
  if (*(char *)(unaff_A4 + 0x24) < '\0') {
    if (cVar5 == *(char *)(unaff_A4[0x1c] + 0x37)) {
LAB_000025da:
      *(char *)(unaff_A4 + 0x11) = cVar5;
      unaff_A4[0x22] = 0;
      return;
    }
  }
  else if ((-1 < *(char *)(unaff_A4[0x1e] + 0x48)) || (cVar5 != *(char *)(unaff_A4[0x1e] + 0x22)))
  goto LAB_000025da;
  if (unaff_A4[0x22] == 0) {
    unaff_A4[0x22] = 3;
  }
  return;
}

/* $02510 */
void sub_02510(void)

{
  short sVar1;
  short extraout_D1w;
  ushort uVar2;
  int obj;
  
  uVar2 = *(short *)(obj + VEL_X) + *(short *)(*(short *)(obj + 0x3a) + 0x44);
  if (uVar2 == 0x202) {
    uVar2 = 0x201;
  }
  else if (uVar2 == 0xfffe) {
    uVar2 = 0xffff;
  }
  *(ushort *)(obj + VEL_X) = uVar2 & 0x1ff;
  sVar1 = seno_cosseno();
  uVar2 = extraout_D1w * *(short *)(obj + ACEL_X);
  *(ushort *)(obj + X) =
       *(short *)(obj + 0x4e) + ((short)uVar2 >> 8) + (ushort)((uVar2 >> 7 & 1) != 0);
  *(short *)(obj + Z) = *(short *)(obj + 0x50) + -sVar1 / 10;
  sVar1 = sVar1 + 0x100;
  if (sVar1 == 0x200) {
    sVar1 = 0x1ff;
  }
  *(char *)(obj + 0xe) = (char)(sVar1 >> 5);
  if (*(char *)(obj + VEL_Y) == '\0') {
    *(char *)(obj + DURACAO_DO_PASSO) = *(char *)(obj + DURACAO_DO_PASSO) + '\x01';
  }
  script_simples_salvando();
  desenha_base_centro();
  return;
}

/* $025E4 */
void sub_025E4(void)

{
  ushort uVar1;
  byte bVar2;
  ushort *puVar3;
  byte *pbVar4;
  
  bVar2 = ram_E037;
  ram_C33A = 0xce0;
  puVar3 = (ushort *)&DAT_00110ce0;
  pbVar4 = (byte *)s_SELECT_PLAYER_00002a20;
  while( true ) {
    if (*pbVar4 == 0) break;
    *puVar3 = (ushort)*pbVar4;
    puVar3 = puVar3 + 1;
    pbVar4 = pbVar4 + 1;
  }
  uVar1 = bVar2 & 3;
  ram_C30D = 0x81;
  ram_C38D = 1;
  ram_C324 = 0;
  ram_C3A4 = 0x20;
  ram_C338 = 0xe080;
  ram_C300 = 0x8000;
  pcRamffffc302 = sub_02722;
  ram_C309 = 2;
  ram_C323 = 0;
  ram_C30E = 0;
  ram_C342 = 0;
  ram_C340 = 0xb8;
  ram_C34C = 0x478;
  ram_C314 = 0x1800;
  ram_C330 = 0x1800;
  ram_C31E = 0x1800;
  ram_C318 = (ram_ED28 - ram_ECFA) + 0xae0;
  ram_C320 = 0x600;
  ram_C322 = (undefined1)uVar1;
  ram_C30B = *(undefined1 *)((short)(uVar1 * 2) + 0x29d8);
  ram_C345 = *(undefined1 *)((short)(uVar1 * 2) + 0x29d9);
  ram_C328 = *(undefined4 *)((int)&PTR_DAT_000029e0 + (int)(short)(uVar1 * 4));
  ram_C334 = ram_C318;
  ram_C344 = ram_C30B;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $025FC */
void sub_025FC(void)

{
  ushort uVar1;
  byte bVar2;
  ushort *puVar3;
  byte *pbVar4;
  
  bVar2 = ram_E0B7;
  ram_C13A = 0xcb2;
  puVar3 = (ushort *)0x110cb2;
  pbVar4 = (byte *)s_SELECT_PLAYER_00002a20;
  while( true ) {
    if (*pbVar4 == 0) break;
    *puVar3 = (ushort)*pbVar4;
    puVar3 = puVar3 + 1;
    pbVar4 = pbVar4 + 1;
  }
  uVar1 = bVar2 & 3;
  ram_C10D = 0x81;
  ram_C18D = 1;
  ram_C124 = 0;
  ram_C1A4 = 0x20;
  ram_C138 = 0xe000;
  ram_C100 = 0x8000;
  pcRamffffc102 = sub_02722;
  ram_C109 = 2;
  ram_C123 = 0;
  ram_C10E = 0;
  ram_C142 = 0;
  ram_C140 = 0x88;
  ram_C14C = 0x478;
  ram_C114 = 0x1800;
  ram_C130 = 0x1800;
  ram_C11E = 0x1800;
  ram_C118 = (ram_ED28 - ram_ECFA) + 0xae0;
  ram_C120 = 0x600;
  ram_C122 = (undefined1)uVar1;
  ram_C10B = *(undefined1 *)((short)(uVar1 * 2) + 0x29d8);
  ram_C145 = *(undefined1 *)((short)(uVar1 * 2) + 0x29d9);
  ram_C128 = *(undefined4 *)((int)&PTR_DAT_000029e0 + (int)(short)(uVar1 * 4));
  ram_C134 = ram_C118;
  ram_C144 = ram_C10B;
                    /* WARNING: Subroutine does not return */
  aloca_paleta();
}

/* $026FE */
void sub_026FE(void)

{
  if ((ram_EC20 & 1) != 0) {
    sub_03EB0();
    return;
  }
  sub_03EBA();
  return;
}

/* $02722 */
void sub_02722(void)

{
  char cVar1;
  ushort uVar2;
  undefined1 uVar3;
  byte bVar4;
  int iVar5;
  undefined2 *obj;
  
  sub_026FE();
  iVar5 = (int)(short)obj[0x1c];
  if (*(char *)(obj + 0x21) != '\0') {
    if ((*(byte *)(obj + 0x12) & 0x1f) != 0) goto LAB_00002894;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    goto LAB_000027b0;
  }
  cVar1 = *(char *)((int)obj + 0x4d);
  *(char *)((int)obj + 0x4d) = cVar1 + -1;
  if (cVar1 == '\0') {
    *(undefined1 *)((int)obj + 0x4d) = 0x78;
    cVar1 = *(char *)(obj + TEMPORIZADOR);
    *(char *)(obj + TEMPORIZADOR) = cVar1 + -1;
    if (cVar1 != '\0') goto LAB_00002756;
  }
  else {
LAB_00002756:
    *(ushort *)((int)&DAT_00110000 + (int)(short)(obj[0x1d] + 0x8c)) =
         (ushort)(*(byte *)(obj + TEMPORIZADOR) | 0x30);
    if ((*(byte *)(obj + 0x12) & 0x1f) != 0) goto LAB_00002894;
    *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = 0;
    bVar4 = *(byte *)(iVar5 + 0x1e);
    if (ram_ECCC != '\0') {
      bVar4 = 2;
    }
    if ((bVar4 & 199) == 0) goto LAB_00002894;
    if ((bVar4 & 7) == 0) {
      if ((bVar4 & 0xc0) != 0) {
        uVar3 = 1;
        if ((bVar4 & 0x80) != 0) {
          uVar3 = 0xff;
        }
        *(undefined1 *)((int)obj + PASSO_DO_SCRIPT) = uVar3;
        if (*(char *)(obj + 0x12) == ' ') {
          bVar4 = *(char *)(obj + 0x11) + 1;
          if (2 < bVar4) {
            bVar4 = *(char *)(obj + 0x11) - 2;
          }
          *(byte *)(iVar5 + 0x37) = bVar4;
        }
      }
      goto LAB_00002894;
    }
  }
  *(undefined1 *)(obj + 0x21) = 0xff;
  if (*(char *)((int)obj + PASSO_DO_SCRIPT) == '\0') {
LAB_000027b0:
    if (((*(byte *)((int)obj + 0xd) & 0x80) != 0) &&
       (*(char *)((int)obj + 0x43) = *(char *)((int)obj + 0x43) + '\x01',
       *(byte *)((int)obj + 0x43) < 0x18)) {
      *(undefined1 *)((int)obj + PALETA) = *(undefined1 *)(obj + ESTADO);
      if (((byte)contador_de_quadros & 2) != 0) {
        *(undefined1 *)((int)obj + PALETA) = *(undefined1 *)((int)obj + 0x45);
      }
                    /* WARNING: Subroutine does not return */
      aloca_paleta();
    }
    *obj = 0;
    libera_paleta();
    oculta_sprite();
    if ((*(byte *)((int)obj + 0xd) & 0x80) == 0) {
      return;
    }
    if (iVar5 == -0x2000) {
      ram_EC28 = 1;
      cria_jogador_1();
    }
    else {
      ram_EC29 = 1;
      cria_jogador_2();
    }
    return;
  }
LAB_00002894:
  uVar2 = 0;
  bVar4 = *(char *)(obj + 0x12) + *(char *)((int)obj + PASSO_DO_SCRIPT);
  *(byte *)(obj + 0x12) = bVar4 & 0x3f;
  *(undefined1 *)((int)obj + 0xd) = 1;
  if ((bVar4 & 0x20) == 0) {
    uVar2 = (bVar4 & 0x3f) >> 1 & 0xe;
    *(byte *)((int)obj + 0xd) = *(byte *)((int)obj + 0xd) | 0x80;
  }
  obj[3] = *(undefined2 *)(*(int *)(obj + Z) + (int)(short)uVar2);
  sub_02830();
  desenha_base_centro();
  return;
}

/* $02830 */
void sub_02830(void)

{
  short sVar1;
  short in_D0w;
  int obj;
  
  sVar1 = camera_x + *(short *)(obj + VEL_X) + in_D0w;
  *(short *)(obj + X) = sVar1;
  *(short *)(obj + X_BASE) = sVar1;
  *(short *)(obj + 0x1c) = sVar1;
  *(short *)(obj + Y) = (ram_ED28 - ram_ECFA) + 0xae0;
  return;
}
