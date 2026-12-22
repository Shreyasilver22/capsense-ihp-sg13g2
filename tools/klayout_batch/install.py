"""install.py klayout-source tools-folder : makes <tools>/bin/klayout, a batch command line
(klayout -b -r script -rd name=value) for the Qt-less, Ruby-only KLayout build.  The DRC and
LVS languages are taken unchanged from the KLayout source tree."""
import re, sys, pathlib, shutil, xml.etree.ElementTree as ET
S, T = pathlib.Path(sys.argv[1])/"src", pathlib.Path(sys.argv[2]); D = T/"bin/klayout_dsl"; D.mkdir(parents=True, exist_ok=True)
for k in ("drc", "lvs"):
    m = S/k/k/"built-in-macros"
    for f in m.glob("_*.rb"): shutil.copy(f, D)
    t = ET.parse(m/f"{k}_interpreters.lym").getroot().findtext("text")
    # without Qt only the plain-text (.drc/.lvs) interpreter is registered, not the one for .lydrc/.lylvs macros
    (D/f"{k}_interp.rb").write_text(re.sub(r"(?m)^  (DRC|LVS)Interpreter::new$", "", t))
shutil.copy(pathlib.Path(__file__).parent/"boot.rb", D)
w = T/"bin/klayout"; w.write_text(f"""#!/bin/bash
B={T}/klayout-ruby; export LD_LIBRARY_PATH=$B; unset KLAYOUT_PATH
a=(); s=""
while [ $# -gt 0 ]; do case "$1" in
 -v) echo "KLayout 0.30.9"; exit 0;;
 -b|-zz|-z|-nc|-rx) ;;
 -r) shift; s="$1";;
 -rd) shift; a+=(-v "$1");;
 *) echo "unsupported option $1" >&2; exit 2;;
esac; shift; done
case "$s" in *.drc|*.lvs) exec $B/strmrun "${{a[@]}}" -v kl_script="$s" {D}/boot.rb;; *) exec $B/strmrun "${{a[@]}}" "$s";; esac
"""); w.chmod(0o755)
