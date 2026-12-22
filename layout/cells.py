"""Device drawing for the CapSense analog core (IHP SG13G2, HV devices).

Geometry follows the PDK PCells (nmosHV / pmosHV / rhigh / cmim); gate straps,
rail ties and M2 terminals are added so that a router only ever sees M2 or M5.
All numbers in um.
"""
import klayout.db as kdb
LAY = dict(act=(1,0), gat=(5,0), cnt=(6,0), nsd=(7,0), m1=(8,0), m1l=(8,25), m2=(10,0), m2l=(10,25), psd=(14,0),
           v1=(19,0), salb=(28,0), v2=(29,0), m3=(30,0), m3l=(30,25), nw=(31,0), mim=(36,0), tgo=(44,0),
           v3=(49,0), m4=(50,0), m4l=(50,25), v4=(66,0), m5=(67,0), m5l=(67,25), ext=(111,0), tv1=(125,0), tm1=(126,0),
           tm1l=(126,25), pres=(128,0), vmim=(129,0), sub=(40,0), tv2=(133,0), tm2=(134,0), tm2l=(134,25), heat=(51,0), hrs=(52,0), text=(63,0),
           rdio=(99,31), m1p=(8,2), m2p=(10,2), m3p=(30,2), m4p=(50,2), m5p=(67,2), tm1p=(126,2), tm2p=(134,2))
YA0, HR, WFMAX = 1.10, 7.50, 5.0        # active bottom, row height, max finger width
RAIL = 0.60

def g(x): return round(round(x/0.005)*0.005, 3)

class Sheet:
    """Flat collector of rectangles in um, with named pins."""
    def __init__(s): s.r = []; s.pins = []; s.obs = []
    def rect(s, lay, x0, y0, x1, y1):
        s.r.append((lay, g(min(x0,x1)), g(min(y0,y1)), g(max(x0,x1)), g(max(y0,y1))))
    def pin(s, net, lay, x0, y0, x1, y1, draw=True):
        if draw: s.rect(lay, x0, y0, x1, y1)
        s.pins.append((net, lay, g(x0), g(y0), g(x1), g(y1)))
    def merge(s, o, dx, dy, mx=False):
        for l,a,b,c,d in o.r:
            if mx: a, c = -c, -a
            s.rect(l, a+dx, b+dy, c+dx, d+dy)
        for n,l,a,b,c,d in o.pins:
            if mx: a, c = -c, -a
            s.pins.append((n, l, g(a+dx), g(b+dy), g(c+dx), g(d+dy)))
    def array(s, lay, x0, y0, x1, y1, size, space, enc):
        """centred contact/via array inside a box"""
        w, h = x1-x0-2*enc, y1-y0-2*enc
        nx = max(1, int((w+space+1e-6)//(size+space))); ny = max(1, int((h+space+1e-6)//(size+space)))
        ox = x0+(x1-x0-(nx*(size+space)-space))/2; oy = y0+(y1-y0-(ny*(size+space)-space))/2
        for i in range(nx):
            for j in range(ny):
                a, b = g(ox+i*(size+space)), g(oy+j*(size+space))
                s.r.append((lay, a, b, g(a+size), g(b+size)))
    def stack(s, x0, y0, x1, y1, lo, hi):
        """metal/via stack between layer indices lo..hi (1=M1 .. 5=M5)"""
        for i in range(lo, hi+1): s.rect(f"m{i}", x0, y0, x1, y1)
        for i in range(lo, hi):
            s.array(f"v{i}", x0, y0, x1, y1, 0.19, 0.29, 0.06)

SUP = {"n": "VSS", "p": "VDD"}

def mos_width(d): return 0.34*2 + d.ng*d.l + (d.ng-1)*0.38

def mos(d):
    """One MOS (Mos tuple); origin = left edge of active, y=0 = bottom rail."""
    s = Sheet(); wf = d.w/d.ng; L = d.l; W = mos_width(d); y0, y1 = YA0, g(YA0+wf)
    assert wf <= WFMAX+1e-9, d
    s.rect("act", 0, y0, W, y1)
    if d.kind == "p": s.rect("psd", -0.40, y0-0.40, W+0.40, y1+0.40)
    gx = [g(0.34+k*(L+0.38)) for k in range(d.ng)]
    for x in gx: s.rect("gat", x, y0-0.18, x+L, y1+0.26)
    s.rect("gat", gx[0], y1+0.26, gx[-1]+L, y1+0.56)          # poly strap
    s.array("cnt", gx[0], y1+0.26, gx[-1]+L, y1+0.56, 0.16, 0.20, 0.07)
    s.rect("m1", gx[0], y1+0.26, gx[-1]+L, y1+0.56)
    cx = [0.15] + [g(gx[k]+L+0.19) for k in range(d.ng-1)] + [g(W-0.15)]
    own, opp = SUP[d.kind], SUP["p" if d.kind == "n" else "n"]
    termS, termD = (d.s, cx[0::2]), (d.d, cx[1::2])
    up, lo = (termS, termD) if termS[0] == opp and termD[0] != opp else (termD, termS)
    assert lo[0] != opp, d
    gpx = g(gx[0]+L/2)                                         # gate M2 pad centre
    for (net, xs), bar in ((lo, (y0, y0+0.28)), (up, (y1-0.28, y1))):
        for x in xs:
            # contact stripe
            s.rect("m1", x-0.15, y0-0.05 if net != own else 0.3, x+0.15, y1+0.05)
            n = max(1, int((wf-0.14+0.20+1e-6)//0.36)); oy = y0+(wf-(n*0.36-0.20))/2
            for j in range(n): s.rect("cnt", x-0.08, g(oy+j*0.36), x+0.08, g(oy+j*0.36)+0.16)
        if net == own: continue                                # tied to its rail in M1
        a, b = xs[0]-0.30, xs[-1]+0.30
        if len(xs) == 1: a, b = xs[0]-0.30, xs[0]+0.30
        for x in xs: s.rect("v1", x-0.095, bar[0]+0.045, x+0.095, bar[0]+0.235)
        if net == opp:                                         # stub to the opposite rail above
            cand = [x for x in xs if abs(x-gpx) >= 0.51]
            if cand: sx = min(cand, key=lambda x: -x) if False else cand[-1]
            else: sx = g(gpx+0.55) if xs[-1] >= gpx else g(gpx-0.55)
            a, b = min(a, sx-0.15), max(b, sx+0.15)
            s.rect("m2", a, bar[0], b, bar[1])
            s.stub = sx
            s.rect("m2", sx-0.15, bar[0], sx+0.15, y1)        # completed in place()
            s.r.append(("STUB", sx, y1, sx, y1))
        else:
            s.pin(net, "m2", a, bar[0], b, bar[1])
    if d.g in (own, opp): raise ValueError(d)
    s.rect("v1", gpx-0.095, y1+0.315, gpx+0.095, y1+0.505)
    s.pin(d.g, "m2", gpx-0.15, y1+0.26, gpx+0.15, y1+0.76)
    return s, W

def diode(d):
    """n+/substrate antenna diode, PDK dantenna geometry"""
    s = Sheet(); y = YA0; w = d.w
    s.rect("act", 0, y, w, y+d.l); s.rect("rdio", -0.02, y-0.02, w+0.02, y+d.l+0.02)
    s.array("cnt", 0, y, w, y+d.l, 0.16, 0.18, 0.14); s.rect("m1", 0.09, y+0.09, w-0.09, y+d.l-0.09)
    s.rect("v1", w/2-0.095, y+d.l/2-0.095, w/2+0.095, y+d.l/2+0.095); s.pin(d.k, "m2", w/2-0.15, y+d.l/2-0.25, w/2+0.15, y+d.l/2+0.25)
    return s, w

def rhigh(w, l):
    s = Sheet()
    s.rect("gat", 0, -0.43, w, 0); s.rect("gat", 0, l, w, l+0.43)
    for lay in ("pres", "hrs"): s.rect(lay, 0, 0, w, l)
    s.rect("salb", -0.2, 0, w+0.2, l)
    for lay in ("psd", "nsd"): s.rect(lay, -0.18, -0.61, w+0.18, l+0.61)
    s.rect("ext", -0.2, -0.61, w+0.2, l+0.61)
    if w >= 0.8:
        for y in (-0.36, l+0.20): s.rect("cnt", 0.07, y, w-0.07, y+0.16)
    else:
        for y in (-0.36, l+0.20): s.array("cnt", 0.0, y-0.07, w, y+0.23, 0.16, 0.18, 0.07)
    for y in (-0.41, l+0.15): s.rect("m1", 0.02, y, w-0.02, y+0.26)
    return s

def mimbank(c, cols, tx=3.0):
    """Bank of c.m units. top plate = pin c.p (TM1->M5 tab), bottom = c.n (M5 tab)."""
    s = Sheet(); a = c.w; P = g(a+2.6); rows = -(-c.m//cols)
    pos = [(i % cols, i//cols) for i in range(c.m)]
    Y0 = 6.0
    for (i, j) in pos:
        x, y = g(i*P), g(Y0+j*P)
        s.rect("mim", x, y, x+a, y+a); s.rect("m5", x-0.6, y-0.6, x+a+0.6, y+a+0.6)
        s.rect("tm1", x-0.04, y-0.04, x+a+0.04, y+a+0.04)
        s.array("vmim", x, y, x+a, y+a, 0.42, 0.84, 0.36)
        m = g(a/2)
        if (i+1, j) in pos:
            s.rect("m5", x+a, y+m-3, x+P, y+m+3); s.rect("tm1", x+a, y+m-2, x+P, y+m+2)
        if (i, j+1) in pos:
            s.rect("m5", x+m-3, y+a, x+m+3, y+P); s.rect("tm1", x+m-2, y+a, x+m+2, y+P)
    # tabs below the first unit row.  Both terminals come down to Metal4 pads outside
    # the plates (no Via4 under a MIM).  Supply-connected plates are tied elsewhere.
    s.rect("tm1", tx, 0.3, tx+4, Y0+0.5); s.array("tv1", tx, 0.3, tx+4, 2.5, 0.42, 0.42, 0.43)
    s.rect("m5", tx, 0.3, tx+4, 2.5); term = [(c.p, tx)]
    s.tab = []
    if c.n not in ("VDD", "VSS") or c.m == 1: s.rect("m5", tx+8, 0.3, tx+12, Y0+0.5)
    if c.n not in ("VDD", "VSS"): term.append((c.n, tx+8))
    elif c.m == 1: s.tab = [(tx+10, 1.4)]                  # single unit: tie the plate through its tab
    for net, x in term:
        s.array("v4", x, 0.3, x+4, 2.5, 0.19, 0.31, 0.15); s.pin(net, "m4", x, 0.3, x+4, 2.5)
    s.bridges = [(g(i*P+a+1.3), g(Y0+j*P+a/2)) for i, j in pos if (i+1, j) in pos]
    s.vgaps = [(g(i*P), g(i*P+a), g(Y0+j*P+a+1.3)) for i, j in pos if (i, j+1) in pos]
    return s, g(cols*P-2.6), g(Y0+rows*P-2.6)
