"""python3 sim/run_pressure.py [--pex] 95 105   -> settled differential output per pressure"""
import sys, capsim
net = capsim.pex_netlist() if "--pex" in sys.argv else None
for p in (float(a) for a in sys.argv[1:] if a[0] != "-"):
    log, d = capsim.run(capsim.core_bench(cp=capsim.sensor_pf(p), frames=12, netlist=net), f"p{p:g}")
    r = capsim.frames_table(capsim.load(d/"wave.txt"), 12)[-1]
    print(f"{p:g} kPa  OUTP-OUTN = {r['diff_mV']:.2f} mV  outCM = {r['ocm']:.3f} V  inCM = {r['icm']:.3f} V", flush=True)
