#!/bin/bash
# RTL -> GDS of the phase generator: simulate, synthesise, place & route, prove equivalence, simulate gates
source "$(dirname "$(readlink -f "$0")")/../env.sh"; set -e; cd "$(dirname "$0")"; mkdir -p out reports
P=$PDK_ROOT/ihp-sg13g2; for f in synth equiv; do sed "s#@PDK_ROOT@#$PDK_ROOT#g" $f.ys.in > out/$f.ys; done
iverilog -g2012 -o out/rtl.vvp ../rtl/*.v && vvp out/rtl.vvp | grep RESULT | tee reports/rtl_sim.txt
$YOSYS -q -l reports/synth.log out/synth.ys
PDK=$P $OPENROAD -exit pnr.tcl > reports/pnr.log 2>&1; grep -E 'Number of violations' reports/pnr.log | tail -1; grep 'worst slack' reports/pnr.log
$PY wrap_gate.py; V=$P/libs.ref/sg13g2_stdcell/verilog
iverilog -g2012 -gno-specify -o out/gl.vvp out/gate_wrapped.v ../rtl/tb_capsense_digital.v $V/sg13g2_stdcell.v $V/sg13g2_udp.v 2>/dev/null && vvp out/gl.vvp | grep RESULT | tee reports/gate_level_sim.txt
cd .. && $YOSYS -q -l digital/reports/equiv.log digital/out/equiv.ys >/dev/null && echo "equivalence: PROVEN" | tee digital/reports/equiv.txt
$PY layout/assemble.py digital 2>/dev/null
