#!/bin/bash
# final_d.sh <runtime name>: release d checks after the gates (2 private Mesen at a time):
# endings (heroes 0..18 + Shin Akuma), idle attract 16,000 fields, select routes, menus, quotes, Akuma HUD, Cammy/DJ gate,
# then the 17-stage Arcade check (checks/arcade/tools/arcade_release_check.sh). Results under big/runs/${TAG:-fe}-*.
B=@@ROOT@@/inputs/mnt/data/sfc-usf2-front; R=$B/rt/$1; T=@@ROOT@@/inputs/home/oldman/sfc/build/continue-20261206-claude-usf2-front/tools
run() {  # out mesen script [ENV=...]
  local O=$B/runs/$1 M=$2 S=$3; shift 3; rm -rf $O; mkdir -p $O
  ( cd /tmp; env -u DISPLAY SFC_ROM=$R/ssf2t_snes_port.sfc SFC_SYM=$R/ssf2t_snes_port.sym SFC_OUT=$O SFC_TIMEOUT=1500 \
      SFC_AUDIT=1 SFC_AUDIT_OUT=$O/ppu.txt MESEN_COPY=$M "$@" bash $T/run.sh $S > $O/run.log 2>&1 )
}
EN="0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 16:1 17 18"
set -- $EN
while [ $# -gt 0 ]; do
  a=$1; b=$2; shift; [ $# -gt 0 ] && shift
  run ${TAG:-fe}-end-${a/:/s} mesen-f1 $B/text/tools/tx_route.lua SFC_ENDING=$a SFC_ESHOTS=100,1300,2500 &
  [ -n "$b" ] && run ${TAG:-fe}-end-${b/:/s} mesen-f2 $B/text/tools/tx_route.lua SFC_ENDING=$b SFC_ESHOTS=100,1300,2500 &
  wait
done
run ${TAG:-fe}-idle mesen-f1 $B/title/tools/ti_idle.lua SFC_END=16000 SFC_EVERY=1000 &
run ${TAG:-fe}-quotes mesen-f2 $B/text/tools/tx_route.lua SFC_PAIRS=17:0:0,18:4:1,0:17:2,17:18:3,18:17:4,4:18:5 SFC_QSHOTS=150 &
wait
for r in arcade versus training challenger; do run ${TAG:-fe}-route-$r mesen-f1 $T/c_routes.lua SFC_ROUTE=$r; done &
( run ${TAG:-fe}-menus mesen-f2 $T/c_menus.lua; run ${TAG:-fe}-akhud mesen-f2 $T/c_pairshot.lua SFC_PAIR=16,0 SFC_SHOTS=700 ) &
wait
bash $B/checks/arcade/tools/arcade_release_check.sh $R fd > $B/runs/${TAG:-fe}-arcade.txt 2>&1
echo FINAL_E_DONE
