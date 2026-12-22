"""Abstract LEF of the placed devices, structural Verilog and router script for the core."""
import pickle, pathlib, collections, sys
ROOT = pathlib.Path(__file__).resolve().parent.parent; OUT = ROOT/"layout"/"build"
sys.path.insert(0, str(ROOT/"analog")); import design
d = pickle.load(open(OUT/"core.pkl","rb")); X0,Y0,X1,Y1 = d["box"]
LN = dict(m1="Metal1", m2="Metal2", m3="Metal3", m4="Metal4", m5="Metal5", tm1="TopMetal1")
DX, DY = 172.0, 20.0                       # digital macro origin in core coordinates
f = lambda v: f"{v:.3f}"
# ---- supply strips for the 1.2 V macro (Metal5 over its Metal4 straps)
extra = []; w = 2.0
for y in (DY+6, DY+40): extra.append(("VSS", "m5", 154.0, y, DX+59.88, y+w))
for y in (DY+12, DY+34): extra.append(("VDD12", "m5", DX+13.88, y, X1, y+w))
vias = []
for net, l, a, b, c, e in extra:
    xs = [154.0+1] + [DX+k for k in (9.88, 33.88, 57.88)] if net == "VSS" else [DX+k for k in (13.88, 37.88)]
    for x in xs: vias.append((x, b, x+2.0, e))
pickle.dump(dict(extra=extra, vias=vias, dig=(DX, DY)), open(OUT/"supply12.pkl","wb"))
# ---- LEF
nets = collections.defaultdict(list); lef = [f"VERSION 5.8 ;\nBUSBITCHARS \"[]\" ;\nDIVIDERCHAR \"/\" ;\nMACRO core_devices\n  CLASS BLOCK ;\n  ORIGIN 0 0 ;\n  SIZE {f(X1-X0)} BY {f(Y1-Y0)} ;"]
pinrects = set()
for i, (n, l, a, b, c, e) in enumerate(d["pins"]):
    nets[n].append(f"P{i}"); pinrects.add((l,a,b,c,e))
    lef.append(f"  PIN P{i}\n    DIRECTION INOUT ;\n    USE SIGNAL ;\n    PORT\n      LAYER {LN[l]} ;\n        RECT {f(a-X0)} {f(b-Y0)} {f(c-X0)} {f(e-Y0)} ;\n    END\n  END P{i}")
obs = collections.defaultdict(list)
for l,a,b,c,e in d["rects"]:
    if (l,a,b,c,e) not in pinrects: obs[l].append((a,b,c,e))
for n,l,a,b,c,e in extra: obs[l].append((a,b,c,e))
# routers check obstructions with minimum-width spacing; wide metal needs 0.24 um, so grow it
for l in ("m2","m3","m4","m5"): obs[l] = [(a-.03,b-.03,c+.03,e+.03) if min(c-a,e-b) > 0.39 else (a,b,c,e) for a,b,c,e in obs[l]]
lef.append("  OBS")
for l in ("m1","m2","m3","m4","m5","tm1"):
    lef.append(f"    LAYER {LN[l]} ;")
    lef += [f"      RECT {f(a-X0)} {f(b-Y0)} {f(c-X0)} {f(e-Y0)} ;" for a,b,c,e in obs[l]]
lef.append("  END\nEND core_devices\nEND LIBRARY"); (OUT/"core.lef").write_text("\n".join(lef)+"\n")
# ---- netlist
io_a = ["SENSP","SENSN","OUTP","OUTN","VREF"]
io_d = ["clk_1mhz","rst_n","sample_valid"] + [f"trim_in[{i}]" for i in range(8)]
vn = lambda n: n if n in io_a else ("lv_"+n if n[0].islower() else n)
con = [f"    .{p}({vn(n)})" for n, ps in nets.items() for p in ps]
dig = [f"    .{p}(lv_{p})" for p in "phi1 phi1b phit phitb phi2 phi2b cm_sample cm_sampleb".split()]
dig += [f"    .\\trim[{i}] (lv_trim{i})" for i in range(8)] + [f"    .\\trimb[{i}] (lv_trimb{i})" for i in range(8)]
dig += [f"    .\\trim_in[{i}] (trim_in{i})" for i in range(8)] + ["    .clk_1mhz(clk_1mhz)","    .rst_n(rst_n)","    .sample_valid(sample_valid)"]
io = io_a + ["clk_1mhz","rst_n","sample_valid"] + [f"trim_in{i}" for i in range(8)]
wires = sorted({vn(n) for n in nets} - set(io)); 
v = "module capsense_core ("+", ".join(io)+");\n" + "".join(f"  inout {p};\n" for p in io) + "".join(f"  wire {w};\n" for w in wires)
v += "  core_devices u_a (\n"+",\n".join(con)+");\n  capsense_digital u_d (\n"+",\n".join(dig)+");\nendmodule\n"
(OUT/"core.v").write_text(v)
# ---- IO pin locations: analog on top, digital on the right edge
W, H = X1-X0, Y1-Y0
def snap(v, p): return round(v/p)*p
pl = []
for p, x in (("SENSP",-150),("OUTP",-60),("VREF",20),("OUTN",60),("SENSN",150)):
    pl.append(f"place_pin -pin_name {p} -layer Metal2 -location {{{snap(x-X0,0.48):.3f} {H-0.5:.3f}}} -pin_size {{0.4 1.0}}")
for i, p in enumerate(["clk_1mhz","rst_n","sample_valid"]+[f"trim_in{k}" for k in range(8)]):
    pl.append(f"place_pin -pin_name {p} -layer Metal3 -location {{{W-0.5:.3f} {snap(-20+(0 if i<3 else 0)-6*i-Y0,0.42):.3f}}} -pin_size {{1.0 0.4}}")
(OUT/"route.tcl").write_text(f"""
set P $::env(PDK)
read_lef $P/libs.ref/sg13g2_stdcell/lef/sg13g2_tech.lef
read_lef $P/libs.ref/sg13g2_stdcell/lef/sg13g2_stdcell.lef
read_lef {OUT}/core.lef
read_lef {ROOT}/digital/out/capsense_digital.lef
read_verilog {OUT}/core.v
link_design capsense_core
initialize_floorplan -die_area {{0 0 {W:.3f} {H:.3f}}} -core_area {{0 0 {W:.3f} {H:.3f}}} -site CoreSite
foreach l {{Metal1 Metal2 Metal3 Metal4 Metal5}} {{ make_tracks $l -x_offset 0 -x_pitch 0.48 -y_offset 0 -y_pitch 0.42 }}
make_tracks TopMetal1 -x_offset 1.64 -x_pitch 3.28 -y_offset 1.64 -y_pitch 3.28
make_tracks TopMetal2 -x_offset 2 -x_pitch 4 -y_offset 2 -y_pitch 4
place_cell -cell core_devices -inst_name u_a -origin {{0 0}} -orient R0 -status FIRM
place_cell -cell capsense_digital -inst_name u_d -origin {{{DX-X0:.3f} {DY-Y0:.3f}}} -orient R0 -status FIRM
""" + "\n".join(pl) + f"""
set_routing_layers -signal Metal2-Metal4
set_global_routing_layer_adjustment Metal2-Metal4 0.2
global_route -allow_congestion -verbose
detailed_route -output_drc {OUT}/core_route_drc.rpt -bottom_routing_layer Metal2 -top_routing_layer Metal4 -verbose 1 -droute_end_iter 50
write_def {OUT}/core_routed.def
exit
""")
print("nets", len(nets), "io", len(io))
