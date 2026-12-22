"""ngspice benches for the IHP SG13G2 CapSense core."""
import os, re, subprocess, sys, pathlib, tempfile
ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "analog"))
import design
PDK_ROOT = os.environ.get("PDK_ROOT", os.path.expanduser("~/IHP-Open-PDK"))
NGSPICE = os.environ.get("NGSPICE", "ngspice")
M = f"{PDK_ROOT}/ihp-sg13g2/libs.tech/ngspice"
OSDI = "\n".join(f"pre_osdi {M}/osdi/{x}.osdi" for x in ("psp103", "r3_cmc", "mosvar"))
CORN = {"tt": ("mos_tt", "res_typ", "cap_typ"), "ss": ("mos_ss", "res_wcs", "cap_wcs"),
        "ff": ("mos_ff", "res_bcs", "cap_bcs"), "sf": ("mos_sf", "res_typ", "cap_typ"),
        "fs": ("mos_fs", "res_typ", "cap_typ")}
KLU = False
NOMTRIM = 115                      # same code as the SCL design (1,1,0,0,1,1,1,0)

def libs(c="tt"):
    m, r, k = CORN[c]
    return "\n".join([f".lib {M}/models/cornerMOShv.lib {m}", f".lib {M}/models/cornerMOSlv.lib {m}",
                      f".lib {M}/models/cornerDIO.lib dio_{dict(ss='ss',ff='ff').get(c,'tt')}", f".lib {M}/models/cornerRES.lib {r}", f".lib {M}/models/cornerCAP.lib {k}"])

def mmnet(net):
    """switch the PDK mismatch parameters on for every device"""
    return "\n".join(l+" mm_ok=1" if l.startswith("X") and re.search(r"sg13_hv_|rhigh|cap_cmim", l) else l for l in net.splitlines())+"\n"

def mmlibs(seed):
    return "\n".join([f".option seed={seed}", f".lib {M}/models/cornerMOShv.lib mos_tt_mismatch", f".lib {M}/models/cornerDIO.lib dio_tt",
                      f".lib {M}/models/cornerRES.lib res_typ_mismatch", f".lib {M}/models/cornerCAP.lib cap_typ_mismatch"])

def sensor_pf(p):
    """Murata SCB10H-B012FB C(P) in pF, p in kPa abs (model from the SCL repo)."""
    c00, c0, k, ra, rb = 0.9, 2.24, 509.0, 1.759, 1.485
    return c00 + c0/(1-c0*p/k) + ra*c0/(1-c0*p/(rb*k))

def run(deck, name, d=None, timeout=3000, keep=False):
    d = pathlib.Path(d or os.environ.get("CAPSIM_TMP", "/tmp/capsim")) / name
    d.mkdir(parents=True, exist_ok=True)
    (d / ".spiceinit").write_text("set ngbehavior=hsa\nset num_threads=1\n")
    (d / "bench.cir").write_text(deck)
    r = subprocess.run([NGSPICE, "-b", "bench.cir"], cwd=d, capture_output=True, text=True, timeout=timeout)
    log = r.stdout + r.stderr
    (d / "run.log").write_text(log)
    return log, d

def core_bench(cp=10.5, cn=10.0, frames=12, vdd=3.3, temp=27, corner="tt", trim=NOMTRIM, P=None,
               netlist=None, dvdd=1.2, save=(), cl=7.0, ramp=False, extra="", maxstep=0.5, t0=2.0,
               outfile="wave.txt", ic="", phit_on=45, stairs=None, settle=10, hold=4, allnodes=False, mism=None):
    p = dict(design.P); p.update(P or {})
    net = netlist or design.spice(design.build(p))
    f = lambda x: "lv_"+x if x[0].islower() else x
    ports = " ".join("0" if q == "VSS" else f(q) for q in design.PORTS)
    def ph(n, on, w):
        return (f"V{n} lv_{n} 0 PULSE(0 {dvdd} {t0+on}u 1n 1n {w}u 100u)\n"
                f"V{n}b lv_{n}b 0 PULSE({dvdd} 0 {t0+on}u 1n 1n {w}u 100u)")
    tr = "\n".join(f"VT{i} lv_trim{i} 0 {dvdd if trim>>i&1 else 0}\nVTB{i} lv_trimb{i} 0 {0 if trim>>i&1 else dvdd}" for i in range(8))
    vec = ["OUTP", "OUTN", "XC.SUMP", "XC.SUMN", "VREF", "XC.HOLD", "XC.ACC", "XC.IDRV", "XC.VBN", "XC.VBP",
           "XC.BIAS", "XC.MID", "XC.CTL", "XC.MG", "XC.PC", "XC.TXP", "XC.TXN", "XC.RXP", "XC.TAIL"] + list(save)
    sens = f"CSP SENSP 0 {cp}p"
    if stairs:                       # list of sensor pF: settle frames, then `hold` frames per level
        frames = settle + hold*len(stairs)
        ex = f"{stairs[0]}" + "".join(f"+{b-a:.6g}*u(time-{t0*1e-6+(settle+hold*(i+1))*1e-4-2e-5+4e-5:.9g})" for i, (a, b) in enumerate(zip(stairs, stairs[1:])))
        # charge-defined capacitor; it only changes 20 us into PHI1, when SENSP sits at 0 V
        sens = f"CSP SENSP 0 Q='({ex})*1e-12*V(SENSP)'"
    save_cmd = "save all" if allnodes else f"save {' '.join('v('+v.lower()+')' for v in vec)} i(vdd)"
    sup = f"PWL(0 0 20u {vdd})" if ramp else f"DC {vdd}"
    extra_meas = "write all.raw" if allnodes else ""
    return f"""* CapSense IHP core
{libs(corner) if mism is None else mmlibs(mism)}
{net if mism is None else mmnet(net)}
.temp {temp}
VDD VDD 0 {sup}
{ph('phi1',0,41)}
{ph('phit',phit_on,90-phit_on)}
{ph('phi2',46,44)}
{ph('cm_sample',81,3)}
{tr}
XC {ports} capsense_analog
{sens}
CSN SENSN 0 {cn}p
RSP SENSP 0 1e12
RSN SENSN 0 1e12
CLP OUTP 0 {cl}p
CLN OUTN 0 {cl}p
CVR VREF 0 5p
{extra}
.options {'klu ' if KLU else ''}method=gear reltol=1e-3 vntol=5u abstol=1e-11 itl4=60 {ic}
.control
{OSDI}
{save_cmd}
tran 0.1u {t0+100*frames}u 0 {maxstep}u
set wr_singlescale
{extra_meas}
set wr_vecnames
option numdgt=7
wrdata {outfile} {' '.join('v('+v.lower()+')' for v in vec)} i(vdd)
quit
.endc
.end
"""

def load(path):
    import numpy as np
    with open(path) as fh: hdr = fh.readline().split()
    a = np.loadtxt(path, skiprows=1, ndmin=2)
    return {h.replace("v(", "").replace("xc.", "").replace(")", "").replace("i(", "i_"): a[:, i] for i, h in enumerate(hdr)}

def frames_table(w, n, t0=2.0, at=79.5):
    import numpy as np
    out = []
    t = w["time"]*1e6
    for k in range(n):
        x = t0 + 100*k + at
        g = lambda q: float(np.interp(x, t, w[q]))
        out.append(dict(frame=k, diff_mV=1e3*(g("outp")-g("outn")), ocm=(g("outp")+g("outn"))/2,
                        icm=(g("sump")+g("sumn"))/2, vref=g("vref"), hold=g("hold"), idrv=g("idrv"), ctl=g("ctl"),
                        bias=g("bias"), vbn=g("vbn"), vbp=g("vbp"), pc=g("pc"), tail=g("tail")))
    return out

def stairs_table(w, n, settle=10, hold=4, t0=2.0, at=79.5):
    """settled differential output (last frame) of every staircase level + residual drift"""
    T = frames_table(w, settle+hold*n, t0, at); out = []
    for i in range(n):
        a, b = T[settle+hold*(i+1)-2], T[settle+hold*(i+1)-1]
        out.append(dict(b, drift_mV=b["diff_mV"]-a["diff_mV"]))
    return out

def pex_netlist(path=None):
    """Extracted analog netlist wrapped so that it has the schematic's port list."""
    import design
    txt = open(path or ROOT/"pex/analog_c.spice").read()
    m = re.search(r"^\.subckt capsense_analog_pex (.*?)\n(?!\+)", txt, re.S|re.M)
    ports = m[1].replace("\n+", " ").split()
    f = lambda x: "lv_"+x if x[0].islower() else x
    return txt + "\n.subckt capsense_analog " + " ".join(map(f, design.PORTS)) + \
        "\nXpex " + " ".join(ports) + " capsense_analog_pex\n.ends capsense_analog\n"

def load_raw(path):
    """ngspice binary rawfile -> dict of numpy arrays"""
    import numpy as np
    b = open(path, "rb").read(); i = b.index(b"Binary:\n"); h = b[:i].decode()
    nv = int(re.search(r"No. Variables:\s*(\d+)", h)[1]); names = [l.split()[1] for l in h[h.index("Variables:\n", h.index("No. Points"))+11:].strip().splitlines()[:nv]]
    a = np.frombuffer(b[i+8:], dtype="<f8"); a = a[:len(a)//nv*nv].reshape(-1, nv)
    return {n.lower().replace("v(", "").replace(")", ""): a[:, k] for k, n in enumerate(names)}

def stress(raw, P=None, tstart=0.0):
    """Largest terminal voltages of every thick-oxide MOS: |VGS|, |VGD|, |VDS|, |VGB| and
    forward bias of the junctions.  Limit for sg13_hv: 3.3 V +10 % = 3.63 V."""
    import numpy as np, design
    D = design.build({**design.P, **(P or {})}); m = raw["time"] >= tstart; ports = set(design.PORTS)
    def v(n):
        if n == "VSS": return 0.0
        q = ("lv_"+n if n[0].islower() else n).lower()
        return raw[q][m] if n in ports else raw["xc."+q][m]
    out = []
    for d in D:
        if not isinstance(d, design.Mos): continue
        g, dr, s, b = v(d.g), v(d.d), v(d.s), v(d.b); mx = lambda x: float(np.max(np.abs(x)))
        sgn = 1 if d.kind == "n" else -1
        out.append(dict(dev=d.name, vgs=mx(g-s), vgd=mx(g-dr), vds=mx(dr-s), vgb=mx(g-b), fwd=float(max(np.max(sgn*(b-dr)), np.max(sgn*(b-s))))))
    return out

def noise_bench(phase="transfer", corner="tt", temp=27, vdd=3.3, P=None, csens=10.21, cref=10.0, cl=7.0, cwire=0.35, rdc=2e8):
    """Front end frozen in one clock phase: real OTA, bias and switches.  Noiseless rdc
    resistors set the DC point of nodes that float (low enough to swamp leakage at 125 C).
    transfer: OTA + PHIT/PHI2 switches, noise seen at the differential output.
    reset:    unity-gain OTA; the noise CHARGE left on the summing nodes when PHI1 opens,
              written as output volts (E source: charge / Cfb)."""
    import design
    p = {**design.P, **(P or {})}
    D = [d for d in design.build(p) if d.blk in {"ota", "bias", "frontend"}]
    ports = "VDD VSS SENSP SENSN OUTP OUTN VREF BIAS PHI1 PHI1B PHIT PHITB PHI2 PHI2B SUMP SUMN TXP TXN".split()
    cm, tr = vdd/2, phase == "transfer"
    clk = "0 VDD VDD 0 VDD 0" if tr else "VDD 0 0 VDD 0 VDD"
    k = (p["ccm"]+cwire)/p["cfb"]
    servo = f"RDP SUMP OUTP {rdc:g} noisy=0\nRDN SUMN OUTN {rdc:g} noisy=0\nRTP TXP cmt {rdc:g} noisy=0\nRTN TXN cmt {rdc:g} noisy=0" if tr else ""
    obs = "EOB obs 0 OUTP OUTN 1" if tr else f"EQ1 q1 0 SUMP SUMN {1+k:.6g}\nEOB obs q1 OUTN OUTP 1"
    return f"""* CapSense noise, {phase} phase
{libs(corner)}
{design.spice(D, name="amp", ports=ports)}
.temp {temp}
VDD VDD 0 {vdd}
VREF VREF 0 {cm} AC 1
IB VDD BIAS 3.0u
XA VDD 0 SP SN OUTP OUTN VREF BIAS {clk} SUMP SUMN TXP TXN amp
CP SP 0 {csens}p
CN SN 0 {cref}p
CMP SUMP 0 {p['ccm']+cwire}p
CMN SUMN 0 {p['ccm']+cwire}p
CLP OUTP 0 {cl}p
CLN OUTN 0 {cl}p
{servo}
VCMT cmt 0 {cm}
{obs}
ROB obs 0 1e6 noisy=0
.options gmin=1e-15 reltol=1e-4
.control
{OSDI}
op
print v(outp) v(outn) v(sump) v(sumn) v(txp)
noise v(obs) VREF dec 40 100 1e9
setplot noise1
set wr_singlescale
wrdata noise.txt onoise_spectrum
quit
.endc
.end
"""
