#!/bin/bash
source "$(dirname "$(readlink -f "$0")")/../env.sh"
# netgen_lvs.sh layout.spice schematic.spice top report
export PDK_ROOT=${PDK_ROOT:-$HOME/IHP-Open-PDK}
$NETGEN -batch lvs "$1 $3" "$2 $3" $PDK_ROOT/ihp-sg13g2/libs.tech/netgen/ihp-sg13g2_setup.tcl $4 -json > $4.log 2>&1; tail -25 $4.log
