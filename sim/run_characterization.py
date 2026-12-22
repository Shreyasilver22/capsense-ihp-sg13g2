"""python3 sim/run_characterization.py range|pvt|mismatch|noise|sens [--pex] [-j N]
Prints one JSON line per run. Needs NGSPICE and PDK_ROOT (see env.sh).
range     0-120 kPa pressure staircase, TT 27 C 3.3 V
pvt       tt/ss/ff/sf/fs x -40/27/125 C x 2.97/3.3/3.63 V at 0/30/95/105/120 kPa (45 runs)
mismatch  30 seeds with the PDK mismatch models, 95/105 kPa
noise     ngspice .noise of both clock phases, slow (f < 1/6 tau) noise cancelled by the reset
sens      design options for more gain"""
import sys, json, itertools, re, numpy as np
from concurrent.futures import ThreadPoolExecutor
import capsim, design

def stair(name, levels, settle=10, hold=3, P=None, netlist=None, **kw):
    n = settle + hold*len(levels)
    log, d = capsim.run(capsim.core_bench(stairs=[capsim.sensor_pf(p) for p in levels], frames=n, settle=settle,
                        hold=hold, P=P, netlist=netlist, **kw), name)
    w = capsim.load(d/"wave.txt"); T = capsim.stairs_table(w, len(levels), settle, hold)
    return dict(name=name, kPa=levels, diff_mV=[round(r["diff_mV"], 3) for r in T], drift_mV=[round(r["drift_mV"], 3) for r in T],
                icm_err_mV=[round(1e3*(r["icm"]-r["vref"]), 2) for r in T], txp_peak_V=round(float(w["txp"].max()), 3),
                txp_settled_V=round(float(w["txp"][w["time"] > settle*1e-4].max()), 3))

def noise(corner="tt", temp=27, vdd=3.3, P=None, tau=40e-6, csens=10.21, cref=10.0):
    p = {**design.P, **(P or {})}; kT = 1.380649e-23*(temp+273.15); f1 = 1/(6*tau); out = {}
    for ph in ("transfer", "reset"):
        log, d = capsim.run(capsim.noise_bench(ph, corner, temp, vdd, P, csens, cref), f"nz_{ph}_{corner}{temp}_{p['cfb']}_{p['cs']}")
        f, s = np.loadtxt(d/"noise.txt").T[:2]
        w = np.where(f < f1, 4*np.sin(np.pi*f*tau)**2 if ph == "transfer" else 0, 1.0); g = s**2*w
        out[ph] = float(np.sqrt(np.sum((g[1:]+g[:-1])/2*np.diff(f))))
    ser = lambda c: p["cs"]*c/(p["cs"]+c)                       # kT/C of the sensor and sampling capacitors
    out["sampling"] = float(np.sqrt(kT*(ser(csens)+ser(cref))*1e-12)/(p["cfb"]*1e-12))
    out["total"] = float(np.sqrt(sum(v*v for v in out.values())))
    return {"corner": corner, "temp": temp, "vdd": vdd, **{k+"_uVrms": round(v*1e6, 1) for k, v in out.items()}}

OPT = {"A": ({}, 10.0), "B": (dict(cfb=2.5), 10.0), "C": (dict(cs=15.0, ccm=16.0), 10.0), "D": (dict(cs=15.0, ccm=16.0, cfb=2.5), 10.0),
       "E": (dict(cfb=1.0), 10.5), "F": (dict(cs=15.0, ccm=16.0, cfb=1.0), 10.5)}
if __name__ == "__main__":
    what = sys.argv[1]; J = int(sys.argv[sys.argv.index("-j")+1]) if "-j" in sys.argv else 2
    net = capsim.pex_netlist() if "--pex" in sys.argv else None; L = [0, 30, 95, 105, 120]
    if what == "range": jobs = [lambda: stair("range", [0,15,30,45,60,75,90,95,100,105,110,120], netlist=net)]
    elif what == "pvt": jobs = [lambda c=c, t=t, v=v: stair(f"pvt_{c}_{t}_{v}", L, 18 if (c, t) == ("ss", 125) else 10, netlist=net, corner=c, temp=t, vdd=v)
                                for c, t, v in itertools.product(("tt","ss","ff","sf","fs"), (-40,27,125), (2.97,3.3,3.63))]
    elif what == "mismatch": jobs = [lambda s=s: stair(f"mc_{s}", [95, 105], mism=s) for s in range(1, 31)]
    elif what == "noise": jobs = [lambda a=a: noise(*a) for a in (("tt",27,3.3),("tt",125,3.3),("ss",-40,2.97),("ff",125,3.63))]
    elif what == "sens": jobs = [lambda k=k, P=P, cn=cn: {**stair("opt_"+k, [85,95,105,115] if P.get("cfb") == 1.0 else [30,95,105,120], P=P, cn=cn), "noise": noise(P=P, cref=cn)}
                                 for k, (P, cn) in OPT.items()]
    with ThreadPoolExecutor(J) as ex:
        for r in ex.map(lambda f: f(), jobs): print(json.dumps(r), flush=True)
