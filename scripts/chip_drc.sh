#!/bin/bash
source "$(dirname "$(readlink -f "$0")")/../env.sh"
# fill, then the complete official DRC (incl. density, antenna) on the final chip GDS
cd "$(dirname "$0")/.."
$PY scripts/fill.py chip/build/capsense_chip_nofill.gds capsense_chip chip/build/capsense_chip.gds 1.5 1.5 2.0 2.0 4.0
rm -rf signoff/chip_drc; scripts/drc.sh chip/build/capsense_chip.gds capsense_chip signoff/chip_drc --antenna
echo finished
