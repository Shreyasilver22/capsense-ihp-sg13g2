#!/bin/bash
source "$(dirname "$(readlink -f "$0")")/../env.sh"
# rebuilds the core and chip and runs the Magic + Netgen checks on the core
cd "$(dirname "$0")/.."
set -o pipefail; layout/build_core.sh | tail -5 || exit 1; scripts/pex.sh layout/build/capsense_core_flat.gds capsense_core pex/core_lvs.spice infinite | tail -1
scripts/netgen_lvs.sh $PWD/pex/core_lvs.spice $PWD/layout/build/capsense_core.spice capsense_core layout/build/netgen_lvs.out | grep -E 'match'; scripts/magic_drc.sh layout/build/capsense_core_flat.gds capsense_core
$PY pex/make_pex_gds.py; scripts/pex.sh layout/build/analog_pex.gds capsense_analog_pex pex/analog_c.spice 0.05 | tail -1
chip/build_chip.sh
