"""Schematic-side netlists for LVS: digital from the placed Verilog, analog from design.py."""
import re, os, pathlib, sys
ROOT = pathlib.Path(__file__).resolve().parent.parent; sys.path.insert(0, str(ROOT/"analog")); import design
P = os.environ.get("PDK_ROOT",os.path.expanduser("~/IHP-Open-PDK"))+"/ihp-sg13g2/libs.ref"
cdl = open(P+"/sg13g2_stdcell/cdl/sg13g2_stdcell.cdl").read()
order = {m[1]: m[2].split() for m in re.finditer(r"^\.SUBCKT (\S+) (.*)$", cdl, re.M|re.I)}
def digital():
    v = open(ROOT/"digital/out/capsense_digital.pnl.v").read()
    ports = [p.strip().lstrip("\\") for p in re.search(r"module \w+ \((.*?)\);", v, re.S)[1].split(",")]
    out = [".SUBCKT capsense_digital "+" ".join(ports+[p for p in ("VDD","VSS") if p not in ports])]
    for m in re.finditer(r"^ (sg13g2_\w+) (\S+)\s*\((.*?)\);", v, re.S|re.M):
        pins = {a.strip("\\ "): b.strip().lstrip("\\") for a, b in re.findall(r"\.(\S+?)\s*\(\s*(.*?)\s*\)(?=,|\s*$)", m[3], re.S)}
        nets = []
        for p in order[m[1]]:
            nets.append(pins.get(p) or f"nc_{m[2]}_{p}")
        out.append(f"X{m[2]} "+" ".join(nets)+f" {m[1]}")
    alias = dict(re.findall(r"assign (\S+)\s*= (\S+);", v)); assert not alias, alias
    out.append(".ENDS capsense_digital"); return "\n".join(out)+"\n", out[0].split()[2:]
def used_cells(txt):
    need = set(re.findall(r" (sg13g2_\w+)$", txt, re.M)); blocks = re.findall(r"^\.SUBCKT (\S+).*?^\.ENDS.*?$", cdl, re.S|re.M|re.I)
    return "\n".join(m[0] for m in re.finditer(r"^\.SUBCKT (\S+).*?^\.ENDS[^\n]*$", cdl, re.S|re.M|re.I) if m[1] in need)+"\n"
def core_flat(name="capsense_core"):
    """Core with the analog devices directly in the top subcircuit (net names stay unprefixed)."""
    c = core(); i = c.index(".SUBCKT capsense_analog"); j = c.index(".SUBCKT capsense_core")
    dev = [l for l in c[i:j].splitlines() if l and not l.startswith(".")]
    top = c[j:].replace("capsense_core", name).splitlines(); return c[:i]+"\n".join([top[0]]+dev+[l for l in top[1:] if not l.startswith("Xana")])+"\n"
def core():
    D = design.build(); f = lambda x: "lv_"+x if x[0].islower() else x
    dtx, dp = digital()
    ana = design.spice(D, sim=False).replace(".subckt", ".SUBCKT").replace(".ends", ".ENDS")
    ports = ["SENSP","SENSN","OUTP","OUTN","VREF","clk_1mhz","rst_n","sample_valid"]+[f"trim_in{i}" for i in range(8)]+["VDD","VDD12","VSS"]
    dn = []
    for p in dp:
        if p == "VDD": dn.append("VDD12")
        elif p == "VSS": dn.append("VSS")
        elif p in ("clk_1mhz","rst_n","sample_valid"): dn.append(p)
        elif p.startswith("trim_in"): dn.append("trim_in"+p[8])
        else: dn.append("lv_"+p.replace("[","").replace("]",""))
    top = ".SUBCKT capsense_core "+" ".join(ports)+"\n"
    top += "Xana "+" ".join(f(p) for p in design.PORTS)+" capsense_analog\nXdig "+" ".join(dn)+" capsense_digital\n.ENDS capsense_core\n"
    return used_cells(dtx)+dtx+ana+top
if __name__ == "__main__":
    d, _ = digital(); (ROOT/"digital/out/capsense_digital.cdl").write_text(used_cells(d)+d)
    (ROOT/"layout/build/capsense_core.cdl").write_text(core_flat())
    print(len(re.findall(r"^X", d, re.M)), "digital cells")
    # same netlist in SPICE subcircuit form for netgen / ngspice
    sp = open(P+"/sg13g2_stdcell/spice/sg13g2_stdcell.spice").read()
    c = core(); i = c.index(".SUBCKT capsense_digital"); j = c.index(".SUBCKT capsense_analog"); k = c.index(".SUBCKT capsense_core")
    need = set(re.findall(r" (sg13g2_\w+)$", c[i:j], re.M)); order2 = {}
    std = ""
    for m in re.finditer(r"^\.subckt (\S+) ?(.*?)$.*?^\.ends[^\n]*$", sp, re.S|re.M|re.I):
        if m[1] in need:
            std += m[0]+"\n"; order2[m[1]] = m[2].split()
            assert [q.upper() for q in m[2].split()] == [q.upper() for q in order[m[1]]], (m[1], m[2], order[m[1]])
    (ROOT/"layout/build/capsense_core.spice").write_text(std+c[i:j].replace("[","_").replace("]","_")+design.spice(design.build(), sim=True)+c[k:].replace("[","_").replace("]","_"))
