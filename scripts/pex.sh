#!/bin/bash
source "$(dirname "$(readlink -f "$0")")/../env.sh"
# pex.sh file.gds top out.spice cthresh_fF
export PDK_ROOT=${PDK_ROOT:-$HOME/IHP-Open-PDK} PDK=ihp-sg13g2 GDSF=$(realpath $1) TOP=$2 OUTF=$(realpath -m $3) CTH=${4:-infinite}
rm -rf /tmp/pexext; mkdir -p /tmp/pexext; cd /tmp/pexext
$MAGIC -dnull -noconsole -rcfile $PDK_ROOT/$PDK/libs.tech/magic/ihp-sg13g2.magicrc $OLDPWD/pex/extract.tcl </dev/null > $OUTF.log 2>&1
tail -3 $OUTF.log
