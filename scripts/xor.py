"""xor.py a.gds[.gz] top b.gds[.gz] top : layer-by-layer XOR of two layouts, exit 0 if identical"""
import sys, klayout.db as k
a, b = k.Layout(), k.Layout(); a.read(sys.argv[1]); b.read(sys.argv[3]); ta, tb = a.cell(sys.argv[2]), b.cell(sys.argv[4]); assert a.dbu == b.dbu
L = {(i.layer, i.datatype) for l in (a, b) for i in l.layer_infos()}; bad = {}
for l in sorted(L):
    r = lambda ly, t: k.Region(t.begin_shapes_rec(ly.layer(*l)))
    n = (r(a, ta) ^ r(b, tb)).count()
    if n: bad[l] = n
print("XOR", sum(bad.values()), "differences on", len(L), "layers", bad or ""); sys.exit(bool(bad))
