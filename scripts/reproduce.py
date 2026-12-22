"""Rebuilds and re-checks the chip in a scratch copy (build/<mode>) and compares every result with the
claim in the README.  Your checkout is not modified.
  reproduce   RTL + sizing -> GDS, XOR with the shipped GDS, DRC, LVS, extraction, post-layout simulation
  check       DRC, LVS and simulation of the shipped GDS and netlists only (no rebuild)
  quick       tool and PDK versions, RTL simulation, one post-layout simulation"""
import sys, os, re, subprocess, shutil, time, pathlib, json, datetime
R = pathlib.Path(__file__).resolve().parent.parent; mode = sys.argv[1] if len(sys.argv) > 1 else "reproduce"
B = R/"build"/mode; W = B/"work"; PDKC = "e73adb4045731ddec21634146d536380057f6a26"
env = dict(os.environ, LC_ALL="C.UTF-8", CAPSIM_TMP=str(B/"sim")); PY = env.get("PY", "python3"); rows = []; t00 = time.time()
def sh(cmd, log=None, cwd=None):
    r = subprocess.run(["bash", "-c", cmd], cwd=cwd or W, env=env, capture_output=True, text=True, errors="replace"); o = r.stdout+r.stderr
    if log: (B/"log").mkdir(parents=True, exist_ok=True); (B/"log"/f"{log}.txt").write_text(f"$ {cmd}\n{o}\n[exit {r.returncode}]\n")
    return o
def row(name, claim, got, ok, t=0):
    rows.append((name, claim, got, "PASS" if ok else "FAIL")); print(f"{'PASS' if ok else 'FAIL'}  {name:58s} claim {claim:22s} got {got}   ({t:.0f} s)", flush=True); report()
def text(name, claim, cmd, rx, want, log):
    """run cmd; every match of rx must equal want, and there must be at least one"""
    t = time.time(); o = sh(cmd, log); m = re.findall(rx, o, re.M); row(name, claim, ", ".join(dict.fromkeys(m)) or f"no result, see build/{mode}/log/{log}.txt", bool(m) and all(x == want for x in m), time.time()-t); return o
def num(name, claim, got, tol, unit): row(name, f"{claim:g} ± {tol:g} {unit}", f"{got:.4g} {unit}", abs(got-claim) <= tol)
def report():
    n = sum(r[3] == "PASS" for r in rows)
    (B/"report.md").write_text(f"# make {mode}: {n} of {len(rows)} checks passed\n\n{datetime.datetime.now():%Y-%m-%d %H:%M}, {(time.time()-t00)/60:.0f} min so far\n\n| Check | Claim | Result | |\n|---|---|---|---|\n"
                               + "\n".join("| "+" | ".join(x.replace("|", "/") for x in r)+" |" for r in rows)+"\n")

def setup():
    shutil.rmtree(B, ignore_errors=True); B.mkdir(parents=True)
    shutil.copytree(R, W, ignore=lambda d, n: [x for x in n if x in (".git", "__pycache__") or (pathlib.Path(d) == R and x == "build")])
    miss = [n for n, d in dict(OPENROAD="openroad", MAGIC="magic", NETGEN="netgen", YOSYS="yosys", NGSPICE="ngspice", KLAYOUT_GUI="klayout").items()
            if (mode == "reproduce" or n not in ("OPENROAD", "YOSYS")) and not shutil.which(env.get(n, d))] + [t for t in ("klayout", "iverilog") if not shutil.which(t)]
    row("Tools found", "all", "missing: "+" ".join(miss) if miss else "all", not miss)
    p = env.get("PDK_ROOT", os.path.expanduser("~/IHP-Open-PDK")); c = sh(f"git -C '{p}' rev-parse HEAD").strip()[-40:]
    row("PDK commit", PDKC[:12], c[:12] if re.fullmatch("[0-9a-f]{40}", c) else "unknown", c == PDKC)
    if miss: sys.exit("install the tools first: tools/setup.sh, then source <folder>/env.sh")

def signoff(gds, cdl):
    text("Chip LVS on the final GDS (KLayout, IHP deck)", "match", f"MODE=flat scripts/lvs.sh {gds} {cdl} capsense_chip {B}/chip_lvs", r"Comparison mode: (PASS)|(?:netlists? (?:do not|don't) match)", "PASS", "chip_lvs")
    text("Chip DRC, density + antenna (KLayout, IHP deck)", "0", f"scripts/drc.sh {gds} capsense_chip {B}/chip_drc --antenna", r"^TOTAL DRC (\d+)", "0", "chip_drc")

def simulate(levels):
    """post-layout netlist in the pressure staircase; claims are the README numbers"""
    claim = {30: -578.0, 95: 55.5, 105: 178.7, 120: 382.0}; t = time.time(); L = levels
    o = sh(f"""cd sim && {PY} -c "
import json, capsim, run_characterization as r
print('J', json.dumps(r.stair('post_layout', {L}, netlist=capsim.pex_netlist())))" """, "sim_post_layout"); m = re.search(r"^J (.*)$", o, re.M)
    if not m: return row("Post-layout simulation", "runs", f"no result, see build/{mode}/log/sim_post_layout.txt", False, time.time()-t)
    d = json.loads(m[1]); v = dict(zip(L, d["diff_mV"]))
    for p in L: num(f"Post-layout output at {p} kPa", claim[p], v[p], 1.0, "mV")
    num("Post-layout slope, 95 to 105 kPa", 12.32, (v[105]-v[95])/10, 0.06, "mV/kPa"); num("Peak on the drive plate TXP, settled", 3.36, d["txp_settled_V"], 0.05, "V")
    num("Peak on TXP in the first frames (open item 1)", 4.31, d["txp_peak_V"], 0.1, "V")
    print(f"      simulation took {time.time()-t:.0f} s", flush=True)

setup()
text("RTL simulation", "0 errors", "iverilog -g2012 -o /dev/stdout rtl/*.v > rtl.vvp && vvp rtl.vvp", r"RESULT.*?errors=(\d+)", "0", "rtl_sim")
if mode == "quick": simulate([95, 105])
elif mode == "check":
    sh("gunzip -k gds/capsense_chip.gds.gz"); signoff("gds/capsense_chip.gds", "netlist/capsense_chip.cdl"); simulate([30, 95, 105, 120])
else:
    o = text("Digital place and route, violations", "0", "digital/build_digital.sh", r"Number of violations = (\d+)", "0", "digital")
    row("Routed gates against RTL (Yosys, induction)", "proven", "proven" if "equivalence: PROVEN" in o else "not proven", "equivalence: PROVEN" in o)
    e = re.findall(r"RESULT.*?errors=(\d+)", o); row("Gate-level simulation", "0 errors", f"{e[-1]} errors" if len(e) > 1 else "no result", len(e) > 1 and e[-1] == "0")
    t = time.time(); o = sh("scripts/build_all.sh", "build"); n = re.findall(r"Number of violations = (\d+)", o)
    row("Core and chip routing, violations", "0 and 0", " and ".join(n) or "no result", n == ["0", "0"], time.time()-t)
    row("Core LVS (Netgen on the Magic extraction)", "match", "match" if "match uniquely" in o else "no match", "match uniquely" in o)
    m = re.findall(r"DRCM\D*(\d+)", o); row("Core DRC (Magic)", "0", m[-1] if m else "no result", bool(m) and m[-1] == "0")
    text("Core LVS (KLayout, IHP deck)", "match", f"scripts/lvs.sh layout/build/capsense_core.gds layout/build/capsense_core.cdl capsense_core {B}/core_lvs", r"Comparison mode: (PASS)|(?:netlists? (?:do not|don't) match)", "PASS", "core_lvs")
    text("Core DRC (KLayout, IHP deck)", "0", f"scripts/drc.sh layout/build/capsense_core.gds capsense_core {B}/core_drc --no_density", r"^TOTAL DRC (\d+)", "0", "core_drc")
    sh(f"{PY} scripts/fill.py chip/build/capsense_chip_nofill.gds capsense_chip chip/build/capsense_chip.gds 1.5 1.5 2.0 2.0 4.0", "fill")
    text("Rebuilt chip GDS against the shipped GDS", "0 differences", f"{PY} scripts/xor.py chip/build/capsense_chip.gds capsense_chip gds/capsense_chip.gds.gz capsense_chip", r"^XOR (\d+)", "0", "xor")
    signoff("chip/build/capsense_chip.gds", "chip/build/capsense_chip.cdl"); simulate([30, 95, 105, 120])
bad = [r[0] for r in rows if r[3] != "PASS"]
print(f"\n{len(rows)-len(bad)} of {len(rows)} checks passed in {(time.time()-t00)/60:.0f} min.  Report: build/{mode}/report.md"); sys.exit(bool(bad))
