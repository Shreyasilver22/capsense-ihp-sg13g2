"""assemble.py digital|core : routed DEF + device GDS -> GDS, with net labels."""
import sys, os, pickle, pathlib
import klayout.db as kdb
ROOT = pathlib.Path(__file__).resolve().parent.parent; sys.path.insert(0, str(ROOT/"layout"))
import cells
P = os.environ.get("PDK_ROOT",os.path.expanduser("~/IHP-Open-PDK"))+"/ihp-sg13g2"
SC = P+"/libs.ref/sg13g2_stdcell"
def read_def(path, lefs, gds):
    o = kdb.LoadLayoutOptions(); c = o.lefdef_config
    c.read_lef_with_def = False; c.lef_files = lefs; c.macro_resolution_mode = 2
    keep = []
    for f in gds:
        q = kdb.Layout(); q.read(f); keep.append(q)
    c.macro_layouts = keep
    c.map_file = P+"/libs.tech/klayout/tech/sg13g2.map"; c.dbu = 0.001
    c.produce_pin_names = False; c.produce_net_names = False; c.produce_inst_names = False
    ly = kdb.Layout(); ly.read(path, o); return ly
def label(ly, top, net, lay, x, y): top.shapes(ly.layer(*cells.LAY[lay+"l"])).insert(kdb.DText(net, x, y))
def clean(ly):
    for li in ly.layer_infos():
        if li.datatype in (4,) or (li.layer, li.datatype) in ((235,4),(235,0)): ly.delete_layer(ly.layer(li))
def fill_notches(ly, top):
    """close sub-minimum notches inside one metal polygon (route meeting pin at an odd angle)"""
    for l in ("m2", "m3", "m4"):
        li = ly.layer(*cells.LAY[l]); r = kdb.Region(top.begin_shapes_rec(li)).merged()
        n = r.notch_check(210, False, kdb.Region.Projection); p = n.polygons(0); p.merge()
        if not p.is_empty(): top.shapes(li).insert(p); print("closed", p.count(), "notches on", l)
which = sys.argv[1] if __name__ == "__main__" else None
if which == "digital":
    B = ROOT/"digital"/"out"
    ly = read_def(str(B/"capsense_digital.def"), [SC+"/lef/sg13g2_tech.lef", SC+"/lef/sg13g2_stdcell.lef"], [SC+"/gds/sg13g2_stdcell.gds"])
    top = ly.top_cell(); clean(ly); print(top.name, top.dbbox())
    ly.write(str(B/"capsense_digital.gds"))
elif which == "core":
    B = ROOT/"layout"/"build"
    d = pickle.load(open(B/"core.pkl","rb")); s = pickle.load(open(B/"supply12.pkl","rb")); X0,Y0,X1,Y1 = d["box"]
    # device cell shifted to origin 0,0
    pl = kdb.Layout(); pl.read(str(B/"core_placed.gds")); c = pl.top_cell(); c.transform(kdb.DTrans(-X0,-Y0)); 
    pl.rename_cell(c.cell_index(), "core_devices"); pl.write(str(B/"core_devices0.gds"))
    ly = read_def(str(B/"core_routed.def"), [SC+"/lef/sg13g2_tech.lef", SC+"/lef/sg13g2_stdcell.lef", str(B/"core.lef"), str(ROOT/"digital/out/capsense_digital.lef")],
                  [str(B/"core_devices0.gds"), str(ROOT/"digital/out/capsense_digital.gds")])
    top = ly.top_cell(); clean(ly)
    for n,l,a,b,e,f in s["extra"]:
        top.shapes(ly.layer(*cells.LAY[l])).insert(kdb.DBox(a-X0,b-Y0,e-X0,f-Y0))
        label(ly, top, "VSS" if n=="VSS" else "VDD12", "m5", (a+e)/2-X0, (b+f)/2-Y0)
    t = cells.Sheet()
    for a,b,e,f in s["vias"]: t.array("v4", a-X0,b-Y0,e-X0,f-Y0, 0.19,0.31,0.1)
    for l,a,b,e,f in t.r: top.shapes(ly.layer(*cells.LAY[l])).insert(kdb.DBox(a,b,e,f))
    for n,a,b in d["straps"]:
        for y in (3, Y1-Y0-3): label(ly, top, n, "m4", (a+b)/2-X0, y)
    # two internal labels: the comparer needs them to tell the symmetric IREF sampling nets apart
    for nm in ("QA", "QB"):
        q = next(q for q in d["pins"] if q[0] == nm and q[1] == "m2"); label(ly, top, nm, "m2", (q[2]+q[4])/2-X0, (q[3]+q[5])/2-Y0)
    # IO labels from the DEF pin section
    import re
    txt = open(B/"core_routed.def").read(); sec = txt[txt.index("\nPINS"):txt.index("END PINS")]
    dbu = float(re.search(r"UNITS DISTANCE MICRONS (\d+)", txt)[1])
    for m in re.finditer(r"- (\S+) \+ NET.*?LAYER (Metal\d).*?(?:PLACED|FIXED) \( (-?\d+) (-?\d+) \)", sec, re.S):
        label(ly, top, m[1], "m"+m[2][-1], int(m[3])/dbu, int(m[4])/dbu)
    fill_notches(ly, top); print(top.name, top.dbbox()); ly.write(str(B/"capsense_core.gds"))
