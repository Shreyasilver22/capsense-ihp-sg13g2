"""Density fill, same recipe as the PDK macros sg13g2_filler_{ActGatP,Metal,TopMetal}.lym,
re-expressed with the KLayout Python API so that it runs headless.
fill.py in.gds top out.gds [m1 m2 m3 m4 m5 distances]"""
import sys, klayout.db as k
src, topn, dst = sys.argv[1:4]
dist = dict(zip((8,10,30,50,67), map(float, sys.argv[4:9]))) if len(sys.argv) > 8 else {8:1.0,10:1.0,30:1.2,50:1.2,67:1.2}
ly = k.Layout(); ly.read(src); top = ly.cell(topn); U = lambda v: int(round(v/ly.dbu))
R = lambda l, d=0: k.Region(top.begin_shapes_rec(ly.layer(l, d))).merged()
sz = lambda r, v: r.sized(U(v), U(v), 2)
frame = R(39).holes() if not R(39).is_empty() else k.Region(top.bbox())
def patt(name, l, w, h, dx=0, dy=0):
    c = ly.create_cell(name); c.shapes(ly.layer(l, 22)).insert(k.Box(U(dx), U(dy), U(dx+w), U(dy+h))); return c
def fill(region, cell, box, row, col, left=None):
    region.fill(top, cell.cell_index(), box, k.Vector(*map(U, row)), k.Vector(*map(U, col)), k.Point(0,0), left, k.Vector(), left)
ring = lambda r, v: sz(r, v) - r.sized(-U(v))
# --- Activ / GatPoly
act, gat, cnt, nw, psd, nsdb, salb = R(1), R(5), R(6), R(31), R(14), R(7,21), R(28)
pwb, tr = R(46,21), R(26)
xa = sz(gat,1.1)+sz(cnt,1.1)+sz(act,0.42)+ring(nw,1.0)+ring(pwb,1.5)+sz(tr,1.0)+R(1,23)
xg = sz(act,1.1)+sz(gat,1.1)+sz(cnt,1.1)+sz(psd,1.1)+sz(nsdb,1.1)+sz(salb,1.1)+ring(nw,1.1)+sz(tr,1.1)+sz(R(5,22),0.8)+R(5,23)
free = (frame - xa.merged() - xg.merged()).merged()
a = patt("Act_FILL_CELL", 1, 3.4, 3.4); gp = patt("GatP_FILL_CELL", 5, 5, 1.4)
fill(free, a, k.Box(U(-0.8),0,U(4.2),U(3.4)), (5.0,2.5), (0,5.0)); fill(free, gp, k.Box(0,U(-1),U(5),U(2.4)), (10.0,0), (5.0,2.5))
# --- Metal1..5: 2x2+gap tiles first, then 1x1 tiles in what is left
for i, (l, d) in enumerate(dist.items(), 1):
    fr = (frame - (sz(R(l),0.42)+sz(tr,1.0)+R(l,23)+R(l,24)+R(160)).merged()).merged(); left = k.Region()
    w = min(2+d, 5.0); c = patt(f"Met{i}_M_FILL_CELL", l, w, w); fill(fr, c, k.Box(0,0,U(w),U(w)), (w+d,0), (0,w+d), left)
    c = patt(f"Met{i}_S_FILL_CELL", l, 1, 1); fill(left - sz(R(l,22),max(d,0.42)), c, k.Box(0,0,U(1),U(1)), (1+d,0), (0,1+d))
# --- TopMetal1/2
for i, l in ((1,126),(2,134)):
    fr = (frame - (sz(R(l),3.0)+sz(tr,4.9)+R(l,23)+R(l,24)+R(160)).merged()).merged()
    c = patt(f"TM{i}_FILL_CELL", l, 5, 10); fill(fr, c, k.Box(0,0,U(5),U(10)), (8.05,0), (0,13.05))
box = (k.Region(top.bbox())).area()
for l, n in ((1,"Activ"),(5,"GatPoly"),(8,"M1"),(10,"M2"),(30,"M3"),(50,"M4"),(67,"M5"),(126,"TM1"),(134,"TM2")):
    print(f"{n:8s} density {100*(R(l)+R(l,22)).merged().area()/box:5.1f} %")
ly.write(dst)
