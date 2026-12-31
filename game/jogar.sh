#!/bin/bash
# Executa Golden Axe no MAME (janela por padrao; -fullscreen para tela cheia)
# Vidas infinitas via vidas_infinitas.lua (carregado sempre).
cd "$(dirname "$0")"
mode="-window"
args=()
for a in "$@"; do
    if [ "$a" = "-fullscreen" ]; then
        mode="-nowindow"
    else
        args+=("$a")
    fi
done
mame -rompath . $mode -autoboot_script vidas_infinitas.lua goldnaxe "${args[@]}"
