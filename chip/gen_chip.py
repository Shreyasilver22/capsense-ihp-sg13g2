"""Chip top: IHP IO ring + bond pads + seal ring + capsense_core.
usage: gen_chip.py prep   -> LEF/Verilog/router script in chip/build
       gen_chip.py merge  -> chip/build/capsense_chip_nofill.gds and LVS netlist"""
import sys, os, re, pathlib, subprocess
ROOT = pathlib.Path(__file__).resolve().parent.parent; sys.path[:0] = [str(ROOT/"layout"), str(ROOT/"analog")]
import klayout.db as k
import cells, make_cdl
P = os.environ.get("PDK_ROOT",os.path.expanduser("~/IHP-Open-PDK"))+"/ihp-sg13g2"; IO = P+"/libs.ref/sg13g2_io"; SC = P+"/libs.ref/sg13g2_stdcell"
B = ROOT/"chip"/"build"; B.mkdir(exist_ok=True); CB = ROOT/"layout"/"build"
f = lambda v: f"{v:.3f}"
CW, CH = (float(v) for v in re.search(r"MACRO core_devices.*?SIZE ([\d.]+) BY ([\d.]+)", (CB/"core.lef").read_text(), re.S).groups())
GAPP = 10.0; OFF = 140.0; WI, HI = 640.0, float(int(CH+63.5))        # ring offset from die edge, ring opening
RX0, RY0 = OFF, OFF; RX1, RY1 = OFF+360+WI, OFF+360+HI; DW, DH = RX1+OFF, RY1+OFF
CX, CY = RX0+180+32.0, RY0+180+32.0
A, I, O = "sg13g2_IOPadAnalog", "sg13g2_IOPadIn", "sg13g2_IOPadOut4mA"
SUPC = {"VDD12": "sg13g2_IOPadVdd", "VSS": "sg13g2_IOPadVss", "IOVDD": "sg13g2_IOPadIOVdd", "IOVSS": "sg13g2_IOPadIOVss"}
SIDES = dict(   # listed left->right or bottom->top: (net at the bond pad, cell)
 top    = [("SENSP",A),("OUTP",A),("VDDA",A),("VREF",A),("OUTN",A),("SENSN",A)],
 right  = [("TRIM2",I),("TRIM1",I),("TRIM0",I),("RST_N",I),("CLK_1MHZ",I),("SAMPLE_VALID",O)],
 bottom = [("TRIM7",I),("TRIM6",I),("VDDA",A),("TRIM5",I),("TRIM4",I),("TRIM3",I)],
 left   = [(n,SUPC[n]) for n in ("IOVDD","IOVSS","VDD12","VSS","IOVSS","IOVDD")])
CORE_NET = {"RST_N":"rst_n","CLK_1MHZ":"clk_1mhz","SAMPLE_VALID":"sample_valid", **{f"TRIM{i}":f"trim_in{i}" for i in range(8)}}
insts = []; fill = []
def frange(L):
    n = 6; gap = L-n*80; g0 = [gap//(n+1)]*(n+1); 
    for i in range(int(gap-sum(g0))): g0[i] += 1
    return [int(q) for q in g0]
def fillers(a, L):
    out = []
    for w, nm in ((50,10000),(20,4000),(10,2000),(5,1000),(2,400),(1,200)):
        while L >= w: out.append((a, f"sg13g2_Filler{nm}", w)); a += w; L -= w
    return out
def tr(side, s, w):   # lower-left based placement of a w x 180 cell at ring coordinate s
    return dict(bottom=("R0", RX0+180+s, RY0, k.DTrans(0,False,RX0+180+s, RY0)),
                top=("R180", RX0+180+s, RY1-180, k.DTrans(2,False,RX0+180+s+w, RY1)),
                left=("R270", RX0, RY0+180+s, k.DTrans(3,False,RX0, RY0+180+s+w)),
                right=("R90", RX1-180, RY0+180+s, k.DTrans(1,False,RX1, RY0+180+s)))[side]
for side, pads in SIDES.items():
    L = WI if side in ("top","bottom") else HI; gaps = frange(L); s = 0
    for i, (net, cell) in enumerate(pads):
        for a, nm, w in fillers(s, gaps[i]): insts.append((f"fill_{side}_{int(a)}", nm, None, side, a, w))
        s += gaps[i]; insts.append((f"pad_{side}{i}_{net}", cell, net, side, s, 80)); s += 80
    for a, nm, w in fillers(s, gaps[-1]): insts.append((f"fill_{side}_{int(a)}", nm, None, side, a, w))
    assert s+gaps[-1] == L
corners = [("corner_ll","R0",RX0,RY0,k.DTrans(0,False,RX0,RY0)),("corner_lr","R90",RX1-180,RY0,k.DTrans(1,False,RX1,RY0)),
           ("corner_ur","R180",RX1-180,RY1-180,k.DTrans(2,False,RX1,RY1)),("corner_ul","R270",RX0,RY1-180,k.DTrans(3,False,RX0,RY1))]

# ------------------------------------------------------------------ hand-drawn supplies in the halo
S = cells.Sheet()
import pickle
d = pickle.load(open(CB/"core.pkl","rb")); s12 = pickle.load(open(CB/"supply12.pkl","rb")); X0,Y0,_,_ = d["box"]
Ytop, Ybot = CY+CH, CY; IT, IB = RY1-180, RY0+180
bars = dict(top=((Ytop+4, Ytop+12),(Ytop+15, Ytop+23)), bottom=((Ybot-12, Ybot-4),(Ybot-23, Ybot-15)))   # (VDDA, VSS)
for side,(bd,bs) in bars.items():
    S.rect("m5", CX-10, bd[0], CX+CW+4, bd[1]); S.rect("m5", CX-10, bs[0], CX+CW+4, bs[1])
    for net,a,b in d["straps"]:
        xa, xb = CX+a-X0, CX+b-X0; bar = bd if net == "VDD" else bs
        S.rect("m4", xa, min(bar[0], Ytop-0.5), xb, bar[1]) if side == "top" else S.rect("m4", xa, bar[0], xb, Ybot+0.5)
        S.array("v4", xa, bar[0], xb, bar[1], 0.19, 0.31, 0.15)
vdda_pads = [q for q in insts if q[2] == "VDDA"]
for q in vdda_pads:
    side = q[3]; bd = bars[side][0]; o, x, y, t = tr(side, q[4], 80)
    c = t*k.DBox(27, 179.75, 50, 180)                                   # pad pin on Metal3 at the core edge
    lo, hi = (bd[0], c.top) if side == "top" else (c.bottom, bd[1])
    S.rect("m3", c.left, lo, c.right, hi)
    S.rect("m4", c.left, bd[0], c.right, bd[1])
    S.array("v3", c.left, bd[0], c.right, bd[1], 0.19, 0.31, 0.15); S.array("v4", c.left, bd[0], c.right, bd[1], 0.19, 0.31, 0.15)
# VSS bars into the vss ring (Metal5, ring at 160..178 um of the pad cells), over two filler gaps per side
for side in ("top","bottom"):
    bs = bars[side][1]; gaps = frange(WI)
    for i in (1, 4, 5):
        s = sum(gaps[:i])+80*i; x = RX0+180+s
        S.rect("m5", x+2, *( (bs[0], IT+3) if side == "top" else (IB-3, bs[1]) )[:1], x+gaps[i]-2, ( (bs[0], IT+3) if side == "top" else (IB-3, bs[1]) )[1])
# VDD12: core Metal5 pins on the right edge -> Metal3 vdd ring
IR = RX1-180
for n,l,a,b,c,e in s12["extra"]:
    if n != "VDD12": continue
    ya, yb = CY+b-Y0, CY+e-Y0; xs = CX+CW
    S.rect("m5", xs-0.5, ya, xs+12, yb); S.rect("m4", xs+4, ya, xs+12, yb); S.rect("m3", xs+4, ya, IR+3, yb)
    S.array("v3", xs+4, ya, xs+12, yb, 0.19, 0.31, 0.15); S.array("v4", xs+4, ya, xs+12, yb, 0.19, 0.31, 0.15)

def prep():
    LN = dict(m1="Metal1", m2="Metal2", m3="Metal3", m4="Metal4", m5="Metal5")
    out = ["VERSION 5.8 ;","BUSBITCHARS \"[]\" ;","DIVIDERCHAR \"/\" ;"]
    # supply geometry as an obstruction-only macro
    out += ["MACRO chip_power","  CLASS BLOCK ;","  ORIGIN 0 0 ;",f"  SIZE {f(DW)} BY {f(DH)} ;","  PIN NC","    DIRECTION INOUT ;","    USE SIGNAL ;","    PORT","      LAYER TopMetal2 ;","        RECT 1 1 5 5 ;","    END","  END NC","  OBS"]
    for l in LN:
        rr = [(l0,a-.03,b-.03,c+.03,e+.03) for l0,a,b,c,e in S.r if l0 == l]
        if rr: out += [f"    LAYER {LN[l]} ;"]+[f"      RECT {f(a)} {f(b)} {f(c)} {f(e)} ;" for _,a,b,c,e in rr]
    out += ["  END","END chip_power"]
    # core abstract from the routed DEF pins
    txt = open(CB/"core_routed.def").read(); sec = txt[txt.index("\nPINS"):txt.index("END PINS")]; u = float(re.search(r"MICRONS (\d+)", txt)[1])
    out += ["MACRO capsense_core","  CLASS BLOCK ;","  ORIGIN 0 0 ;",f"  SIZE {f(CW)} BY {f(CH)} ;"]
    for m in re.finditer(r"- (\S+) \+ NET.*?LAYER (Metal\d) \( (-?\d+) (-?\d+) \) \( (-?\d+) (-?\d+) \)\s*\+ (?:PLACED|FIXED) \( (-?\d+) (-?\d+) \)", sec, re.S):
        a,b,c,e,x,y = (int(v)/u for v in m.groups()[2:])
        out += [f"  PIN {m[1]}","    DIRECTION INOUT ;","    USE SIGNAL ;","    PORT",f"      LAYER {m[2]} ;",f"        RECT {f(x+a)} {f(y+b)} {f(x+c)} {f(y+e)} ;","    END",f"  END {m[1]}"]
    out += ["  OBS"]
    for l in LN.values(): out += [f"    LAYER {l} ;",f"      RECT 0.000 0.000 {f(CW-1.3)} {f(CH-1.3)} ;"]
    out += ["  END","END capsense_core","END LIBRARY"]; (B/"chip.lef").write_text("\n".join(out)+"\n")
    v = ["module capsense_chip ();"]; core = []
    tcl = []
    for nm, cell, net, side, s, w in insts:
        o,_,_,t = tr(side, s, w); x, y = t.disp.x, t.disp.y; tcl.append(f"place_cell -cell {cell} -inst_name {nm} -origin {{{f(x)} {f(y)}}} -orient {o} -status FIRM")
        if net is None or cell not in (A,I,O) or net == "VDDA": v.append(f"  {cell} {nm} ();"); continue
        pin = {A:"pad", I:"p2c", O:"c2p"}[cell]; v.append(f"  wire n_{net};\n  {cell} {nm} (.{pin}(n_{net}));"); core.append(f".{CORE_NET.get(net,net)}(n_{net})")
    for nm,o,_,_,t in corners: x, y = t.disp.x, t.disp.y; v.append(f"  sg13g2_Corner {nm} ();"); tcl.append(f"place_cell -cell sg13g2_Corner -inst_name {nm} -origin {{{f(x)} {f(y)}}} -orient {o} -status FIRM")
    v += ["  chip_power u_pwr ();","  capsense_core u_core ("+", ".join(core)+");","endmodule"]; (B/"chip.v").write_text("\n".join(v)+"\n")
    tcl += [f"place_cell -cell chip_power -inst_name u_pwr -origin {{0 0}} -orient R0 -status FIRM", f"place_cell -cell capsense_core -inst_name u_core -origin {{{f(CX)} {f(CY)}}} -orient R0 -status FIRM"]
    # router view of the IO cells: only the core-side signal pin, everything else blocked
    q = ["VERSION 5.8 ;","BUSBITCHARS \"[]\" ;","DIVIDERCHAR \"/\" ;"]
    pins = {A: ("pad", (27.0,179.0,50.0,180.0)), I: ("p2c", (39.83,179.0,40.12,180.0)), O: ("c2p", (38.145,179.0,41.855,180.0))}
    names = {c: (w,180) for _,c,_,_,_,w in insts}; names["sg13g2_Corner"] = (180,180)
    for c,(w,h) in names.items():
        q += [f"MACRO {c}","  CLASS BLOCK ;","  ORIGIN 0 0 ;",f"  SIZE {f(w)} BY {f(h)} ;"]
        if c in pins: q += [f"  PIN {pins[c][0]}","    DIRECTION INOUT ;","    USE SIGNAL ;","    PORT","      LAYER Metal2 ;","        RECT "+" ".join(map(f,pins[c][1]))+" ;","    END",f"  END {pins[c][0]}"]
        q += ["  OBS"]+[y for l in LN.values() for y in (f"    LAYER {l} ;", f"      RECT 0.000 0.000 {f(w)} {f(h-1.3)} ;")]+["  END",f"END {c}"]
    (B/"io_abs.lef").write_text("\n".join(q+["END LIBRARY"])+"\n")
    (B/"route.tcl").write_text(f"""set P $::env(PDK)
read_lef $P/libs.ref/sg13g2_stdcell/lef/sg13g2_tech.lef
read_lef $P/libs.ref/sg13g2_stdcell/lef/sg13g2_stdcell.lef
read_lef {B}/io_abs.lef
read_lef {B}/chip.lef
read_verilog {B}/chip.v
link_design capsense_chip
initialize_floorplan -die_area {{0 0 {f(DW)} {f(DH)}}} -core_area {{{f(RX0+180)} {f(RY0+180)} {f(RX1-180)} {f(RY1-180)}}} -site CoreSite
foreach l {{Metal1 Metal2 Metal3 Metal4 Metal5}} {{ make_tracks $l -x_offset 0 -x_pitch 0.48 -y_offset 0 -y_pitch 0.42 }}
make_tracks TopMetal1 -x_offset 1.64 -x_pitch 3.28 -y_offset 1.64 -y_pitch 3.28
make_tracks TopMetal2 -x_offset 2 -x_pitch 4 -y_offset 2 -y_pitch 4
"""+"\n".join(tcl)+f"""
set_routing_layers -signal Metal2-Metal4
global_route -allow_congestion -verbose
detailed_route -output_drc {B}/route_drc.rpt -bottom_routing_layer Metal2 -top_routing_layer Metal4 -verbose 1 -droute_end_iter 30
write_def {B}/chip_routed.def
exit
""")
    (B/"die.txt").write_text(f"{DW:.1f} {DH:.1f}\n"); print("die %.0f x %.0f um = %.3f mm2" % (DW, DH, DW*DH/1e6))

def merge():
    import assemble as asm
    ly = asm.read_def(str(B/"chip_routed.def"), [SC+"/lef/sg13g2_tech.lef", SC+"/lef/sg13g2_stdcell.lef", str(B/"io_abs.lef"), str(B/"chip.lef")],
                      [IO+"/gds/sg13g2_io.gds", str(CB/"capsense_core.gds")])
    top = ly.top_cell(); asm.clean(ly)
    for i in [i for i in top.each_inst() if i.cell.name == "chip_power"]: i.delete()
    for l,a,b,c,e in S.r: top.shapes(ly.layer(*cells.LAY[l])).insert(k.DBox(a,b,c,e))
    for name, trs in (("bondpad", None), ("seal", [k.DTrans(0,0)])):
        src = k.Layout(); src.read(str(B/f"{name}.gds")); c = ly.create_cell("capsense_"+name); c.copy_tree(src.top_cell())
        if trs is None:
            trs = []
            for nm, cell, net, side, s, w in insts:
                if net is None: continue
                t = tr(side, s, w)[3]; trs.append(k.DTrans(t*k.DPoint(40,-35-GAPP)-k.DPoint())); p = t*k.DPoint(40,-35-GAPP)
                for l in ("m3","m4","m5","tm1","tm2"): top.shapes(ly.layer(*cells.LAY[l])).insert(t*k.DBox(5,-GAPP,75,1))   # pad exit: keeps bond stress off the ESD cells
                top.shapes(ly.layer(*cells.LAY["tm2l"])).insert(k.DText("VSS" if net == "IOVSS" else net, p.x, p.y))
        for t in trs: top.insert(k.DCellInstArray(c.cell_index(), t))
    # text of lower levels is dropped from the chip view except inside IO cells
    cc = ly.cell("capsense_core")
    for ci in [cc.cell_index()]+list(cc.called_cells()):
        for li in ly.layer_indexes():
            sh = ly.cell(ci).shapes(li); [sh.erase(q) for q in list(sh.each(k.Shapes.STexts))]
    for c in ly.each_cell():             # generic pin names inside the IO cells would hide the pad names
        if c.name.startswith("sg13g2_"):
            for li in ly.layer_indexes():
                if ly.get_info(li).datatype == 25: sh = c.shapes(li); [sh.erase(q) for q in list(sh.each(k.Shapes.STexts))]
    for nm in ("QA", "QB"):              # comparison hints for two symmetric nets, see assemble.py
        q = next(q for q in d["pins"] if q[0] == nm and q[1] == "m2"); top.shapes(ly.layer(*cells.LAY["m2l"])).insert(k.DText(nm, CX+(q[2]+q[4])/2-X0, CY+(q[3]+q[5])/2-Y0))
    [ly.prune_cell(c.cell_index(), -1) for c in list(ly.top_cells()) if c.name != "capsense_chip"]
    asm.fill_notches(ly, top); print(top.name, top.dbbox()); ly.write(str(B/"capsense_chip_nofill.gds"))
    # ---- LVS netlist
    # The PDK's IO netlist keeps the substrate as a separate net "sub!" behind tap resistors.
    # With tap extraction off (Magic/Netgen convention) vss, iovss and substrate are one net.
    io = open(IO+"/cdl/sg13g2_io.cdl").read(); io = re.sub(r"\n\+", " ", io); lines = []
    for l in io.splitlines():
        # the substrate becomes an explicit last port of every cell
        if l.upper().startswith(".SUBCKT"): l += " subx"
        if l.startswith("X"): l = l.replace(" / ", " subx / ") if " / " in l else re.sub(r" (\S+)$", r" subx \1", l)
        if " ptap1 " in l or l.startswith("*"): continue
        lines.append(re.sub(r"\bsub!", "subx", l))
    io = "\n".join(lines)+"\n"; txt = [io, make_cdl.core()]
    ports = []; x = []
    for nm, cell, net, side, s, w in insts:
        if net is None: x.append(f"X{nm} VDD12 VSS IOVDD VSS VSS {cell}"); continue
        if net not in ports and net != "IOVSS": ports.append(net)
        if cell == A: x.append(f"X{nm} {net} nc_{nm} VDD12 VSS IOVDD VSS VSS {cell}")
        elif cell in (I,O): x.append(f"X{nm} {net} c_{net} VDD12 VSS IOVDD VSS VSS {cell}")
        else: x.append(f"X{nm} VDD12 VSS IOVDD VSS VSS {cell}")
    for nm,*_ in corners: x.append(f"X{nm} VDD12 VSS IOVDD VSS VSS sg13g2_Corner")
    # core devices are listed directly in the chip so that net names stay unprefixed
    c = make_cdl.core_flat(); h = c.index(".SUBCKT capsense_core"); txt[1] = c[:h]
    ren = {"VDD": "VDDA", **{f"TRIM{i}": f"HV_TRIM{i}" for i in range(8)}, **{v: "c_"+n for n, v in CORE_NET.items()}}
    x += [" ".join(ren.get(t, t) for t in l.split()) for l in c[h:].splitlines()[1:] if not l.startswith(".")]
    txt.append(".SUBCKT capsense_chip "+" ".join(ports)+"\n"+"\n".join(x)+"\n.ENDS capsense_chip\n")
    (B/"capsense_chip.cdl").write_text("\n".join(txt))
if __name__ == "__main__": {"prep": prep, "merge": merge}[sys.argv[1]]()
