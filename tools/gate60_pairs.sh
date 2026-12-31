#!/bin/bash
# gate60.sh <rom.sfc> <outdir> [frames] [ENV=value ...]  (consolidated 2026-10-31; e.g. SFC_SEED=11, SFC_GATE_TURBO=3)
# The 60 Hz gate of the brief: stress_gate.lua (both pads mash, meters kept full so supers happen, messages on) with
# the PPU audit (SFC_AUDIT=1) and the sound-starvation monitor (SFC_SND=1), on the five pairs Ryu/Ken, Akuma/Ryu,
# Zangief/Guile, T.Hawk/Guile, Honda/Blanka, run in parallel. Each line of <outdir>/gate60.txt is one pair's
# "stress_gate PASS|FAIL" line (+ audit / sound monitor summary lines). Exit 0 only if every pair printed PASS.
set -u
ROM=$1; OUT=$2; N=${3:-3600}; shift 3 2>/dev/null || shift $#
SYM=${ROM%.sfc}.sym
T=@@ROOT@@/inputs/home/oldman/sfc/src/snesport/tests
mkdir -p "$OUT"
PAIRS="${GATE_PAIRS:-0,4 16,0 6,3 13,3 1,2}"
for P in $PAIRS; do
  tag=g${P/,/_}
  ( SFC_ROM=$ROM SFC_OUT=$OUT SFC_TIMEOUT=$(( N / 10 + 240 )) "$T/run.sh" stress_gate.lua SFC_SYM=$SYM SFC_PAIR=$P \
      SFC_FRAMES=$N SFC_TAG=$tag SFC_AUDIT=1 SFC_SND=1 \
      SFC_AUDIT_OUT=$OUT/audit_$tag.txt SFC_SND_OUT=$OUT/snd_$tag.txt "$@" > "$OUT/$tag.log" 2>&1 ) &
done
wait
: > "$OUT/gate60.txt"
ok=1
for P in $PAIRS; do
  tag=g${P/,/_}
  line=$(grep -a "stress_gate \(PASS\|FAIL\)" "$OUT/$tag.log" | tail -1)
  [ -n "$line" ] || line="stress_gate NOLINE $tag (timeout / crash: see $OUT/$tag.log)"
  echo "$line" >> "$OUT/gate60.txt"
  au=$(head -1 "$OUT/audit_$tag.txt" 2>/dev/null); sd=$(head -1 "$OUT/snd_$tag.txt" 2>/dev/null | grep -o 'starved=[0-9]*')
  echo "    audit: ${au:-MISSING}  sound: ${sd:-MISSING}" >> "$OUT/gate60.txt"
  case $line in "stress_gate PASS"*) ;; *) ok=0 ;; esac
  case $au in *" hits 0 "*) ;; *) ok=0 ;; esac
  [ "$sd" = "starved=0" ] || ok=0
done
cat "$OUT/gate60.txt"
[ $ok = 1 ]
