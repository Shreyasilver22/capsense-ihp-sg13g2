"""Editable Xschem hierarchy of the analog core, generated from analog/design.py.
One schematic per functional block; terminals carry net labels."""
import sys, pathlib
H = pathlib.Path(__file__).resolve().parent; sys.path.insert(0, str(H.parent/"analog")); import design
D = design.build(); blks = list(dict.fromkeys(d.blk for d in D)); f = lambda x: "lv_"+x if x[0].islower() else x
def nets(d): return [d.d,d.g,d.s,d.b] if isinstance(d,design.Mos) else [d.p,d.n] if isinstance(d,design.Cap) else [d.a,d.k] if isinstance(d,design.Dio) else [d.a,d.b,"VSS"]
use = {b: {f(n) for d in D if d.blk == b for n in nets(d)} for b in blks}
ports = {b: sorted(n for n in use[b] if n in map(f, design.PORTS) or any(n in use[c] for c in blks if c != b)) for b in blks}
HD = "v {xschem version=3.4.4 file_version=1.2}\nG {}\nK {}\nV {}\nS {}\nE {}\n"
def lab(x, y, n, i, right=False): return f"C {{devices/lab_pin.sym}} {x} {y} {0} {1 if right else 0} {{name=l{i} sig_type=std_logic lab={n}}}\n"
def pins(P, x, y):
    return "".join(f"C {{devices/iopin.sym}} {x+220*(i//12)} {y+20*(i%12)} 0 0 {{name=p{i} lab={n}}}\n" for i, n in enumerate(P))
for b in blks:
    o = HD.replace("K {}", "K {}"); c = 0; L = [d for d in D if d.blk == b]
    o += f"T {{CapSense IHP SG13G2 - {b}}} 0 -360 0 0 0.8 0.8 {{}}\n" + pins(ports[b], 0, -300)
    for i, d in enumerate(L):
        x, y = 220*(i % 10), 160*(i//10)
        if isinstance(d, design.Mos):
            up, dn = (d.d, d.s) if d.kind == "n" else (d.s, d.d)
            o += f"C {{sg13g2_pr/sg13_hv_{'nmos' if d.kind=='n' else 'pmos'}.sym}} {x} {y} 0 0 {{name=M{d.name}\nl={d.l:g}u\nw={d.w:g}u\nng={d.ng}\nm=1\nmm_ok=0\nmodel=sg13_hv_{'nmos' if d.kind=='n' else 'pmos'}\nspiceprefix=X\n}}\n"
            for px,py,n,r in ((20,-30,up,1),(-20,0,d.g,0),(20,30,dn,1),(20,0,d.b,1)): o += lab(x+px, y+py, f(n), c, r); c += 1
        elif isinstance(d, design.Cap):
            o += f"C {{sg13g2_pr/cap_cmim.sym}} {x} {y} 0 0 {{name={d.name}\nmodel=cap_cmim\nw={d.w:g}e-6\nl={d.l:g}e-6\nm={d.m}\nmm_ok=0\nspiceprefix=X}}\n"
            for py,n in ((-30,d.p),(30,d.n)): o += lab(x, y+py, f(n), c, 1); c += 1
        elif isinstance(d, design.Dio):
            o += f"C {{sg13g2_pr/dantenna.sym}} {x} {y} 0 0 {{name={d.name}\nmodel=dantenna\nl={d.l*1000:g}n\nw={d.w*1000:g}n\nspiceprefix=X\n}}\n"
            for py,n in ((30,d.a),(-30,d.k)): o += lab(x, y+py, f(n), c, 1); c += 1
        else:
            o += f"C {{sg13g2_pr/rhigh.sym}} {x} {y} 0 0 {{name={d.name}\nw={d.w:g}e-6\nl={d.l:g}e-6\nmodel=rhigh\nbody=VSS\nspiceprefix=X\nb=0\nm=1\nmm_ok=0\n}}\n"
            for py,n in ((-30,d.a),(30,d.b)): o += lab(x, y+py, f(n), c, 1); c += 1
    (H/f"cs_{b}.sch").write_text(o)
    n = len(ports[b]); h = 20*((n+1)//2)+20
    s = "v {xschem version=3.4.4 file_version=1.2}\nG {}\nK {type=subcircuit\nformat=\"@name @pinlist @symname\"\ntemplate=\"name=x1\"\n}\nV {}\nS {}\nE {}\n"
    s += "".join(f"L 4 {a} {b2} {c2} {d2} {{}}\n" for a,b2,c2,d2 in ((-130,0,130,0),(-130,h,130,h),(-130,0,-130,h),(130,0,130,h)))
    s += f"T {{@symname}} -60 -30 0 0 0.35 0.35 {{}}\nT {{@name}} 135 -20 0 0 0.2 0.2 {{}}\n"
    for i, q in enumerate(ports[b]):
        left = i % 2 == 0; x, y = (-150 if left else 150), 20*(i//2)+20
        s += f"L 7 {x} {y} {-130 if left else 130} {y} {{}}\nB 5 {x-2.5} {y-2.5} {x+2.5} {y+2.5} {{name={q} dir=inout}}\nT {{{q}}} {-125 if left else 125} {y-4} 0 {0 if left else 1} 0.2 0.2 {{}}\n"
    (H/f"cs_{b}.sym").write_text(s)
o = HD + "T {CapSense IHP SG13G2 - analog core} 0 -360 0 0 0.8 0.8 {}\n" + pins([f(p) for p in design.PORTS], 0, -300); c = 0
for k, b in enumerate(blks):
    x, y = 560*(k % 4), 760*(k//4)
    o += f"C {{cs_{b}.sym}} {x} {y} 0 0 {{name=x_{b}}}\n"
    for i, q in enumerate(ports[b]): left = i % 2 == 0; o += lab(x+(-150 if left else 150), y+20*(i//2)+20, q, c, not left); c += 1
(H/"capsense_analog.sch").write_text(o)
