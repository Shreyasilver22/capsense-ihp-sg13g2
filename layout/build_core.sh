#!/bin/bash
source "$(dirname "$(readlink -f "$0")")/../env.sh"
# one-command analog core: devices -> placement -> routing -> GDS -> netlists
set -e; cd "$(dirname "$0")/.."
export PDK=$PDK_ROOT/ihp-sg13g2 LC_ALL=C.UTF-8; mkdir -p layout/build
$PY layout/gen_core.py; $PY layout/make_route_inputs.py
$OPENROAD -exit layout/build/route.tcl > layout/build/route.log 2>&1 || true
grep -E 'Number of violations|ERROR' layout/build/route.log | tail -1
$PY layout/assemble.py digital 2>/dev/null; $PY layout/assemble.py core 2>/dev/null
$PY scripts/flat_gds.py layout/build/capsense_core.gds capsense_core layout/build/capsense_core_flat.gds
$PY layout/make_cdl.py
