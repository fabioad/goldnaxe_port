#!/bin/bash
# shin_gates.sh <runtime dir> <outdir>: Shin Akuma stress gates (FIGHTERS' shinwrap.lua = stress_gate.lua with g_u2shin
# held): 16,0 Shin P1 and 4,16 Shin P2, normal + Turbo 2 seeds 3 / 5 / 11, PPU audit + sound monitor + the rebuilt probe.
R=$(readlink -f $1); O=$2; mkdir -p $O; T=@@ROOT@@/inputs/home/oldman/sfc/build/continue-20261206-claude-usf2-front/tools
P=$T/fifo_probe_local.lua; TS=@@ROOT@@/inputs/home/oldman/sfc/src/snesport/tests
one() {  # tag pair shin env...
  local tag=$1 pair=$2 sh=$3; shift 3
  ( SFC_ROM=$R/ssf2t_snes_port.sfc SFC_OUT=$O SFC_TIMEOUT=600 SFC_SHIN=$sh "$TS/run.sh" $T/shinwrap.lua SFC_SYM=$R/ssf2t_snes_port.sym \
      SFC_PAIR=$pair SFC_FRAMES=3600 SFC_TAG=$tag SFC_AUDIT=1 SFC_SND=1 SFC_AUDIT_OUT=$O/audit_$tag.txt SFC_SND_OUT=$O/snd_$tag.txt \
      SFC_PROBE=$P "$@" > $O/$tag.log 2>&1 )
}
cd @@ROOT@@/inputs/home/oldman/sfc/build/continue-20261107-claude-combined
for v in "n" "s3 SFC_GATE_TURBO=2 SFC_SEED=3 SFC_GATE_SKIP_OPEN=1" "s5 SFC_GATE_TURBO=2 SFC_SEED=5 SFC_GATE_SKIP_OPEN=1" "s11 SFC_GATE_TURBO=2 SFC_SEED=11 SFC_GATE_SKIP_OPEN=1"; do
  set -- $v; k=$1; shift
  one shin16_0_$k 16,0 1 "$@" & one shin4_16_$k 4,16 2 "$@" & wait
done
for f in $O/*.log; do t=$(basename $f .log); echo "$(grep -a 'stress_gate \(PASS\|FAIL\)' $f | tail -1 | cut -c1-40) | $(head -1 $O/audit_$t.txt | cut -c1-30) | $(grep -o 'starved=[0-9]*' $O/snd_$t.txt | head -1)"; done
