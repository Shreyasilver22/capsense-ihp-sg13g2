#!/bin/bash
source "$(dirname "$(readlink -f "$0")")/../env.sh"
# chip top: pad ring + core, routed, merged, sealed (fill is added by scripts/fill.sh)
set -e; cd "$(dirname "$0")/.."
export PDK_ROOT=$PDK_ROOT LC_ALL=C.UTF-8 QT_QPA_PLATFORM=offscreen; P=$PDK_ROOT/ihp-sg13g2; export KLAYOUT_PATH=$P/libs.tech/klayout
$PY chip/gen_chip.py prep
export PDK=ihp-sg13g2; S=$P/libs.tech/klayout/tech/scripts
$KLAYOUT_GUI -n sg13g2 -zz -r $S/bondpad.py -rd diameter=70.0 -rd shape=square -rd output=$PWD/chip/build/bondpad.gds >/dev/null 2>&1
read W H < chip/build/die.txt
$KLAYOUT_GUI -n sg13g2 -zz -r $S/sealring.py -rd width=$H -rd length=$W -rd output=$PWD/chip/build/seal.gds >/dev/null 2>&1
PDK=$P $OPENROAD -exit chip/build/route.tcl > chip/build/route.log 2>&1 || true
grep -E 'Number of violations|ERROR' chip/build/route.log | tail -1
$PY chip/gen_chip.py merge 2>/dev/null
