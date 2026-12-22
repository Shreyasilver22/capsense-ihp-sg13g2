#!/bin/bash
source "$(dirname "$(readlink -f "$0")")/../env.sh"
export PDK_ROOT=$PDK_ROOT PDK=ihp-sg13g2 GDSF=$(realpath $1) TOP=$2; T=$(realpath $(dirname $0)/magic_drc.tcl); cd /tmp
timeout 900 $MAGIC -dnull -noconsole -rcfile $PDK_ROOT/$PDK/libs.tech/magic/ihp-sg13g2.magicrc $T </dev/null 2>&1 | grep -E 'DRCM'
