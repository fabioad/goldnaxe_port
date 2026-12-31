/* qsplay.c (USF2 d, FRONT): render usf2 sound ids through the game's own Z80 program + QSound HLE (cpsed-off runtime,
 * read only, compiled into this dir). The 68000 side is replaced by the mailbox writes of usf2 0x79D2 / 0x7A8C:
 * C000 = id hi, C001 = id lo, C003/C004 = d1 high word, C006..C008 = d2 bytes 1..3 (0x03, 0x00, 0x20 as 0x7BBC),
 * C00F = 0 (new command; the Z80 sets 0xFF when it took it).
 * usage: qsplay <regions dir> <out.wav> <seconds> <id>[:at_frame] ...   (48 kHz stereo, 60 frames / s) */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include "audio.h"
static void wr32(FILE *f, uint32_t v) { fwrite(&v, 4, 1, f); }
static void wr16(FILE *f, uint16_t v) { fwrite(&v, 2, 1, f); }
int main(int argc, char **argv) {
    if (argc < 5) { fprintf(stderr, "usage\n"); return 2; }
    const int SR = 48000, FPS = 60;
    if (audio_init(argv[1], "cps2", SR)) { fprintf(stderr, "audio_init failed\n"); return 1; }
    audio_write(0, 0x08);
    double secs = atof(argv[3]); int nfr = (int)(secs * FPS);
    int nid = argc - 4; int ids[256], at[256], done[256];
    for (int i = 0; i < nid; i++) { char *c = strchr(argv[4 + i], ':'); ids[i] = (int)strtol(argv[4 + i], 0, 0); at[i] = c ? atoi(c + 1) : 120; done[i] = 0; }
    uint8_t *sh = audio_shared_ram(); sh[0x0F] = 0xFF; sh[0xFFD] = 0x88;   /* 68000 boot: mailbox "taken", CFFD = 0x88 (the Z80 IRQ reads the mailbox only then) */
    FILE *f = fopen(argv[2], "wb");
    uint32_t nsamp = (uint32_t)nfr * (SR / FPS);
    fwrite("RIFF", 1, 4, f); wr32(f, 36 + nsamp * 4); fwrite("WAVEfmt ", 1, 8, f); wr32(f, 16); wr16(f, 1); wr16(f, 2);
    wr32(f, SR); wr32(f, SR * 4); wr16(f, 4); wr16(f, 16); fwrite("data", 1, 4, f); wr32(f, nsamp * 4);
    int16_t buf[2 * 800];
    int booted = 0;
    for (int fr = 0; fr < nfr; fr++) {
        if (!booted && sh[0xFFF] == 0x77) { sh[0xFFD] = 0x88; sh[0xFFE] = 0; sh[0xFFF] = 0xFF; sh[0x0F] = 0xFF; booted = 1; }   /* as the 68000 boot (MAME log of ssf2t) */   /* after the Z80's boot */
        for (int i = 0; i < nid; i++) if (!done[i] && fr >= at[i] && (sh[0x0F] == 0xFF || getenv("QS_NOWAIT"))) {
            sh[0x00] = ids[i] >> 8; sh[0x01] = ids[i] & 255; sh[0x03] = 0; sh[0x04] = 0;
            sh[0x06] = 0x03; sh[0x07] = 0x00; sh[0x08] = 0x20; sh[0x09] = sh[0x0A] = sh[0x0B] = sh[0x0C] = 0; sh[0x0D] = sh[0x0E] = 0;
            sh[0x0F] = 0; done[i] = 1; fprintf(stderr, "frame %d id 0x%X\n", fr, ids[i]); break;
        }
        if (getenv("QS_DBG") && fr % 30 == 0) fprintf(stderr, "fr %d C00F=%02X C000=%02X%02X CFFE=%02X CFFF=%02X C010..=%02X %02X %02X\n", fr, sh[0x0F], sh[0], sh[1], sh[0xFFE], sh[0xFFF], sh[0x10], sh[0x11], sh[0x1F]);
        audio_run_frame(buf, SR / FPS);
        fwrite(buf, 2, 2 * (SR / FPS), f);
    }
    fclose(f);
    return 0;
}
