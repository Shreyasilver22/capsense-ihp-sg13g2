#!/bin/bash
source "$(dirname "$(readlink -f "$0")")/../env.sh"
# lvs.sh layout.gds schematic.cdl top rundir : official IHP KLayout LVS deck
export PDK_ROOT=${PDK_ROOT:-$HOME/IHP-Open-PDK} PDK=ihp-sg13g2 LC_ALL=C.UTF-8 
rm -rf $4; mkdir -p $4
$PY $PDK_ROOT/$PDK/libs.tech/klayout/tech/lvs/run_lvs.py --layout=$(realpath $1) --netlist=$(realpath $2) --topcell=$3 --run_dir=$(realpath $4) --run_mode=${MODE:-deep} --disable_tap_extraction ${@:5} > $4/console.log 2>&1
grep -iE 'congrat|match|error|mismatch' $4/console.log | cut -c1-220 | tail -${N:-8}
