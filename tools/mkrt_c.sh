#!/bin/bash
# mkrt_c.sh <tree> <name> <msu>: test runtime big/rt/<name> = the tree's ROM + sym, the given MSU (symlink), v44 .pcm links
set -e
T=$(readlink -f $1); N=$2; M=$(readlink -f $3); B=@@ROOT@@/inputs/mnt/data/sfc-usf2-front; V=@@ROOT@@/inputs/home/oldman/sfc/build/continue-20261107-claude-combined/runtime-combined-v44
R=$B/rt/$N; rm -rf $R; mkdir -p $R
cp $T/rom/ssf2t_snes_port.sfc $T/rom/ssf2t_snes_port.sym $R/
ln -s $M $R/ssf2t_snes_port.msu
for p in $V/ssf2t_snes_port-*.pcm; do ln -s $p $R/; done
sha256sum $R/ssf2t_snes_port.sfc | cut -c1-16
