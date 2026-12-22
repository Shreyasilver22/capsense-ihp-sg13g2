#!/bin/bash
source "$(dirname "$(readlink -f "$0")")/../env.sh"
# usage: drc.sh file.gds topcell rundir [extra run_drc.py options]
export PDK_ROOT=${PDK_ROOT:-$HOME/IHP-Open-PDK} PDK=ihp-sg13g2 LC_ALL=C.UTF-8 QT_QPA_PLATFORM=offscreen

g=$(realpath $1); mkdir -p $3; r=$(realpath $3); shift 1; t=$1; shift 2
$PY $PDK_ROOT/$PDK/libs.tech/klayout/tech/drc/run_drc.py --path=$g --topcell=$t --run_dir=$r --mp=2 "$@" > $r/drc_console.log 2>&1
$PY - $r <<'P'
import sys,glob,collections
import klayout.rdb as rdb
db=glob.glob(sys.argv[1]+"/*full.lyrdb") or glob.glob(sys.argv[1]+"/*.lyrdb")
if not db: sys.exit("DRC DID NOT RUN - see "+sys.argv[1]+"/drc_console.log")
tot=collections.Counter(); ex={}
for f in db:
    d=rdb.ReportDatabase(""); d.load(f)
    for it in d.each_item():
        c=d.category_by_id(it.category_id()); n=c.name(); tot[n]+=1
        for v in it.each_value():
            ex.setdefault(n,(c.description[:110],str(v)[:120])); break
print("TOTAL DRC", sum(tot.values()))
for k,v in tot.most_common(): print(v,k,ex.get(k))
P
