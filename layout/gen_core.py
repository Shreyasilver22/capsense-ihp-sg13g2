"""Place every device of the analog core, draw supplies, and write
   build/core_placed.gds, build/core.lef, build/core.def (input of the router)."""
import sys, pathlib, pickle
ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path[:0] = [str(ROOT/"analog"), str(ROOT/"layout")]
import klayout.db as kdb
import design, cells
from cells import Sheet, LAY, HR, RAIL, g, mos, rhigh, mimbank, mos_width
OUT = ROOT/"layout"/"build"; OUT.mkdir(exist_ok=True)
D = design.build(); BY = {d.name: d for d in D}; used = set()
S = Sheet()
XL, XR = -288.0, 288.0
GAPY = 2.0; PITCH = HR+GAPY
STRAPS = [("VDD",-166,-162),("VSS",-158,-154),("VSS",-7,-3),("VDD",3,7),("VSS",154,158),("VDD",162,166)]

def phases(kind, side):  # clock block devices, ordered
    r = []
    for ph in ("PHI1","PHIT","PHI2"):
        r += [f"L_{ph}{kind}1", f"L_{ph}{kind}2"]
        for o in (ph, ph+"B"): r += [f"D1_{o}{kind}", f"D2_{o}{kind}"]
    r += [f"L_CMS{kind}1", f"L_CMS{kind}2", f"D1_CMS{kind}", f"D1_CMSB{kind}", f"DCK1{kind}", f"DCK2{kind}"]
    for i in range(8): r += [f"L_T{i}{kind}1", f"L_T{i}{kind}2"]
    return r
ROWS = [
 ("p", "MMRa MMFa MMRb TM7a".split()),
 ("p", "TM7b MMRc MMFb MMRd".split()),
 ("p", ["TM6","TM5","TM4","TM3","TM2","TM1","TM0"]+[x for i in range(7,-1,-1) for x in (f"TS{i}p",f"TO{i}")]+["QA1p","QA2p","QB1p","QB2p","RV1p","RV2p","RV3p","RV4p"]),
 ("n", ["MIV"]+[f"TS{i}n" for i in range(7,-1,-1)]+"MRW QA1n QA2n QB1n QB2n RV1n RV2n RV3n RV4n RCBn RDLn RD1n RD2n RNAn RNBn RHAn RHBn RLOn RHIn MVN2 MVL MVR MVT MVS".split()),
 ("p", "RCBp RDLp RD1p RD2p RNAp RNBp RHAp RHBp RLOp RHIp MVN1 MVP1 MVP2 MVO BUP1 BUP2 BUO BWP1 BWP2 BWO MP1 MP2 MEMP MEOP MEON MEMN SACp SDPp MCLP SHDp MBP1 MBP2 MBO ITBp ITAp ST1p ST0p".split()),
 ("n", "MBN BUT BUL BUR BUS BWT BWL BWR BWS MSET MN1 MN2 MNB MEAP MEBP MEBN MEAN MESP MESN MEIP MEIN SACn SDPn MCLN SHDn MBL MBR MBT MBS ITBn ITAn ST1n ST0n".split()),
 ("p", "S2Pp S4Pp S1Pp S3Pp S5Pp S6Pp MB2 MET MPCPa MPCNa MPLPa MPLNa MPLNb MPLPb MPCNb MPCPb ME1 ME2 MD5 MD6 S6Np S5Np S3Np S1Np S4Np S2Np".split()),
 ("n", "S2Pn S4Pn S1Pn S3Pn S5Pn S6Pn MSSP MSFP MBIAS MNCPa MNCNa MINPa MINNa MINNb MINPb MNCNb MNCPb MTAIL MB1 MD1 MD2 MD3 MD4 MSSR MSFR MSFN MSSN S6Nn S5Nn S3Nn S1Nn S4Nn S2Nn".split()),
 ("p", phases("p", 0)),
 ("n", phases("n", 0)),
]
stubs = []
ytop = {}
for r, (kind, names) in enumerate(ROWS):
    y = r*PITCH; net = cells.SUP[kind]; tap = "psd" if kind == "n" else None
    dw = lambda n: BY[n].w if isinstance(BY[n], design.Dio) else mos_width(BY[n])
    tot = sum(dw(n)+0.7 for n in names)-0.7
    x = g(-tot/2); assert tot < 306, (r, tot)
    print(f"row {r} {kind} {len(names)} devices {tot:.1f} um")
    # rails with continuous well/substrate taps
    for yr, yt in ((0, 0.15), (HR-RAIL, HR-0.45)):
        S.rect("m1", -167, y+yr, 167, y+yr+RAIL)
        S.rect("act", -160, y+yt, 160, y+yt+0.30)
        S.array("cnt", -160, y+yt, 160, y+yt+0.30, 0.16, 0.20, 0.07)
        if kind == "n": S.rect("psd", -160.1, y+yt-0.1, 160.1, y+yt+0.4)
    if kind == "p": S.rect("nw", -160.8, y-0.5, 160.8, y+HR+0.5)
    for n in names:
        d = BY[n]; assert n not in used, n; used.add(n)
        if isinstance(d, design.Dio):
            c, w = cells.diode(d); S.merge(c, x, y); x = g(x+w+0.7); continue
        assert d.kind == kind, n
        c, w = mos(d)
        for q in [q for q in c.r if q[0] == "STUB"]: stubs.append((r, x+q[1], y+q[2])); c.r.remove(q)
        S.merge(c, x, y); x = g(x+w+0.7)
# stubs run up to the opposite supply rail of the next row
for r, x, y0 in stubs:
    assert r+1 < len(ROWS) and ROWS[r+1][0] != ROWS[r][0], ("stub without rail", r)
    yr = (r+1)*PITCH
    S.rect("m2", x-0.15, y0, x+0.15, yr+0.55); S.rect("v1", x-0.095, yr+0.05, x+0.095, yr+0.24)
    S.rect("m1", x-0.15, yr, x+0.15, yr+0.3)
YT = (len(ROWS)-1)*PITCH+HR
S.rect("tgo", -161.5, -1.4, 161.5, YT+1.4)

# ---------------------------------------------------------------- resistor block (left)
chains = {}
for d in D:
    if isinstance(d, design.Res):
        used.add(d.name); chains.setdefault(d.name.rsplit("_",1)[0] if "_" in d.name else d.name, []).append(d)
rx, ry = -283.0, 2.0
rx0 = rx
for nm, segs in chains.items():
    w, l = segs[0].w, segs[0].l; step = g(w+1.0)
    y0 = ry+1.0
    for i, d in enumerate(segs):
        S.merge(rhigh(w, l), rx+i*step, y0)
    for i in range(len(segs)-1):
        yy = y0+l+0.15 if i % 2 == 0 else y0-0.41
        S.rect("m1", rx+i*step+0.02, yy, rx+(i+1)*step+w-0.02, yy+0.26)
    n = len(segs)
    for (k, net, top) in ((0, segs[0].a, False), (n-1, segs[-1].b, n % 2 == 1)):
        xx = g(rx+k*step+w/2); yy = g(y0+l+0.28 if top else y0-0.28)
        S.rect("v1", xx-0.095, yy-0.095, xx+0.095, yy+0.095)
        S.rect("m1", xx-0.15, yy-0.15, xx+0.15, yy+0.15)
        if net in ("VDD", "VSS"):            # M2 down to a M3 supply bus below the block
            yb = -3.8 if net == "VDD" else -2.6
            S.rect("m2", xx-0.15, yb, xx+0.15, yy+0.30); S.rect("v2", xx-0.095, yb+0.2, xx+0.095, yb+0.39)
        else: S.pin(net, "m2", xx-0.15, yy-0.30, xx+0.15, yy+0.30)
    rx = g(rx+n*step+0.4)
S.rect("m3", rx0, -3.8, -162, -3.2); S.array("v3", -166, -3.8, -162, -3.2, 0.19, 0.29, 0.1)
S.rect("m3", rx0, -2.6, -154, -2.0); S.array("v3", -158, -2.6, -154, -2.0, 0.19, 0.29, 0.1)
print("resistor block ends at x=", rx); assert rx < -172
# substrate ring around the resistors, tied to the row VSS rail
RY1 = ry+1.0+48+3
for (a,b,c,e) in ((rx0-2.5,ry-1.8,rx+1.5,ry-1.2),(rx0-2.5,RY1,rx+1.5,RY1+0.6),(rx0-2.5,ry-1.8,rx0-1.9,RY1+0.6),(rx+0.9,ry-1.8,rx+1.5,RY1+0.6)):
    S.rect("m1", a,b,c,e); S.rect("act", a+0.15,b+0.15,c-0.15,e-0.15); S.rect("psd", a+0.05,b+0.05,c-0.05,e-0.05)
    if c-a > e-b: S.array("cnt", a+0.15,b+0.15,c-0.15,e-0.15, 0.16,0.20,0.07)
    else: S.array("cnt", a+0.15,b+0.8,c-0.15,e-0.8, 0.16,0.20,0.07)      # corners belong to the horizontals
yv = 3*PITCH; S.rect("m1", rx+0.9, yv, -167, yv+RAIL)              # row 3 bottom VSS rail

# antenna diode: thin-oxide device, so it sits between the resistors and the thick-oxide rows
S.merge(cells.diode(BY["DCTL"])[0], -170.6, 12.0); used.add("DCTL")

# ---------------------------------------------------------------- MIM banks
banks = []
def bank(name, cols, x, y, mx=False, my=False):
    """x = left edge, y = edge facing the device rows"""
    d = BY[name]; used.add(name)
    for tx in [cells.g(k*(d.w+2.6)+o) for k in range(min(cols, d.m)) for o in (3, 5, 1.5, 7, 9)]:      # keep the M4 pads off the straps
        c, w, h = mimbank(d, cols, tx)
        xs = [((x+w-p[4], x+w-p[2]) if mx else (x+p[2], x+p[4])) for p in c.pins]
        if tx % (d.w+2.6)+12.5 < d.w and all(b < u-0.5 or a > v+0.5 for a, b in xs for _, u, v in STRAPS): break
    else: raise ValueError(name)
    t = Sheet(); t.bridges = [(g(x+(w-u if mx else u)), g(y+(-v if my else v))) for u, v in c.bridges]
    t.tab = [(g(x+(w-u if mx else u)), g(y+(-v if my else v))) for u, v in c.tab]
    t.vgaps = [(g(x+(w-q if mx else u)), g(x+(w-u if mx else q)), g(y+(-v if my else v))) for u, q, v in c.vgaps]
    for l,a,b,p,q in c.r:
        if mx: a,p = w-p, w-a
        if my: b,q = -q,-b
        t.rect(l, x+a, y+b, x+p, y+q)
    for n,l,a,b,p,q in c.pins:
        if mx: a,p = w-p, w-a
        if my: b,q = -q,-b
        t.pins.append((n,l,g(x+a),g(y+b),g(x+p),g(y+q)))
    banks.append((d, t, x, x+w)); return w, h
yT1 = YT+4
def pair(nameP, nameN, cols, xin, y):
    """symmetric P/N banks, xin = distance of the inner edge from x=0"""
    w, h = mimbank(BY[nameP], cols)[1:]
    bank(nameP, cols, -xin-w, y, mx=False); bank(nameN, cols, xin, y, mx=True)
    return xin+w, h
x, h = pair("CFBP","CFBN",2,3,yT1); x,_ = pair("CSP","CSN",4,x+3,yT1); x,_ = pair("CCP","CCN",2,x+3,yT1)
yT2 = yT1+h+4
x, _ = pair("CLDP","CLDN",2,3,yT2); x,h2 = pair("CMP","CMN",3,x+3,yT2); x,_ = pair("CBU","CBW",1,x+3,yT2)
YTOP = yT2+h2+4
yB = -4.0
def shelf(items, y):
    items = [(*i, False)[:3] for i in items]; ws = [mimbank(BY[n], c)[1] for n, c, _ in items]; tot = sum(ws)+3*(len(ws)-1); x = -tot/2; hh = 0
    for (n, c, mx), w in zip(items, ws):
        _, h = bank(n, c, g(x), y, mx=mx, my=True); hh = max(hh, h); x += w+3
    return y-hh-3
yB = shelf([("CQA",4),("CDL",1,True),("CDV",5),("CVR",2),("CVF",1),("CBF",1),("CQB",4)], yB)
yB = shelf([("CRW",5),("CMD",4),("CACC",7),("CHLD",1)], yB)
yB = shelf([("CPL",6),("CCT",11)], yB)
YBOT = g(yB-1)
print("core box", XL, YBOT, XR, YTOP)
missing = set(BY)-used; assert not missing, missing

# ---------------------------------------------------------------- supply straps (M4) and ties
for net, a, b in STRAPS: S.rect("m4", a, YBOT, b, YTOP)
m2 = [q for q in S.r if q[0] == "m2"] + [("m2",)+p[2:] for p in S.pins if p[1] == "m2"]
nst = 0
for r, (kind, _) in enumerate(ROWS):
    y = r*PITCH
    for ya, yb in ((y+0.05, y+0.45), (y+HR-0.40, y+HR)):
        for net, a, b in STRAPS:
            if net != cells.SUP[kind]: continue
            for i in range(4):
                xa, xb = a+i, a+i+1
                if any(q[1] < xb+0.25 and q[3] > xa-0.25 and q[2] < yb+0.25 and q[4] > ya-0.25 for q in m2): continue
                S.stack(xa, ya, xb, yb, 1, 4); nst += 1
print("rail-to-strap stacks", nst)
for d, t, xa, xb in banks:
    if d.n not in ("VDD", "VSS"): S.merge(t, 0, 0); continue
    t.pins = [p for p in t.pins if p[0] != d.n]
    S.merge(t, 0, 0)
    # tie the bottom plate to the nearest strap of its net through Via4 placed in a
    # Metal5 bridge BETWEEN two MIM units (Via4 below a MIM is not allowed)
    direct = [(a, b, cy, (u+q)/2) for net, a, b in STRAPS if net == d.n for u, q, cy in t.vgaps if u+0.3 <= a and b <= q-0.3]
    if direct:                                             # strap runs right below a row gap
        for a, b, cy, mid in direct:
            S.rect("m5", min(a, mid), cy-1.4, max(b, mid), cy+1.4); S.array("v4", a, cy-0.6, b, cy+0.6, 0.19, 0.31, 0.1)
        continue
    best = None
    for net, a, b in STRAPS:
        if net != d.n: continue
        for cx, cy, hx, hy in [(u, v, 0.6, 2.7) for u, v in t.bridges]+[((u+q)/2, v, 2.7, 0.6) for u, q, v in t.vgaps]+[(u, v, 1.8, 0.9) for u, v in t.tab]:
            x0, x1 = min(a, cx-hx), max(b, cx+hx)
            if any(n2 != net and a2 < x1+0.5 and b2 > x0-0.5 for n2, a2, b2 in STRAPS): continue
            c = max(a-cx, cx-b, 0)
            if best is None or c < best[0]-1e-6: best = (c, x0, x1, cx, cy, hx, hy)
    assert best, d.name
    c, x0, x1, cx, cy, hx, hy = best
    S.rect("m4", x0, cy-hy, x1, cy+hy); S.array("v4", cx-hx, cy-hy, cx+hx, cy+hy, 0.19, 0.31, 0.1)

# ---------------------------------------------------------------- output
ly = kdb.Layout(); ly.dbu = 0.001; top = ly.create_cell("capsense_core_placed")
for l,a,b,c,e in S.r: top.shapes(ly.layer(*LAY[l])).insert(kdb.DBox(a,b,c,e))
for n,l,a,b,c,e in S.pins: assert l in ("m2","m4")
# merge everything per layer: overlapping tiles become clean polygons
flat = ly.create_cell("core_devices")
for l in LAY:
    li = ly.layer(*LAY[l]); reg = kdb.Region(top.begin_shapes_rec(li)); reg.merge()
    # close sub-spacing slits between well/implant tiles
    if l in ("psd","nsd","ext"): reg = reg.sized(155).sized(-155)
    flat.shapes(li).insert(reg)
top.delete(); ly.write(str(OUT/"core_placed.gds"))
pickle.dump(dict(pins=S.pins, box=(XL,YBOT,XR,YTOP), straps=STRAPS, yt=YT, rects=[q for q in S.r if q[0] in ("m1","m2","m3","m4","m5","tm1")]), open(OUT/"core.pkl","wb"))
print("MIM area um2", round(kdb.Region(flat.begin_shapes_rec(ly.layer(36,0))).area()/1e6), "(limit 174800)")
print("pins", len(S.pins), "nets", len({p[0] for p in S.pins}))
