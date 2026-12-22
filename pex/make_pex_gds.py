"""Analog-only copy of the routed core for parasitic extraction: the digital macro is
removed (it is replaced by its RTL timing in the bench) and every internal net is
labelled, so that the extracted subcircuit exposes it for probing."""
import sys, pickle, pathlib, klayout.db as k
ROOT = pathlib.Path(__file__).resolve().parent.parent; sys.path.insert(0, str(ROOT/"layout")); import cells
B = ROOT/"layout/build"; d = pickle.load(open(B/"core.pkl","rb")); X0,Y0,_,_ = d["box"]
ly = k.Layout(); ly.read(str(B/"capsense_core.gds")); t = ly.cell("capsense_core")
for i in [i for i in t.each_inst() if i.cell.name.startswith("capsense_digital")]: i.delete()
t.flatten(True)
have = {s.text.string for li in ly.layer_indexes() for s in t.shapes(li).each(k.Shapes.STexts)}
for n,l,a,b,c,e in d["pins"]:
    nm = "lv_"+n if n[0].islower() else n
    if nm in have: continue
    have.add(nm); t.shapes(ly.layer(*cells.LAY[l+"l"])).insert(k.DText(nm, (a+c)/2-X0, (b+e)/2-Y0))
for li in ly.layer_indexes():
    r = k.Region(t.shapes(li)); r.merge(); tx = [s.text for s in t.shapes(li).each(k.Shapes.STexts)]
    t.shapes(li).clear(); t.shapes(li).insert(r); [t.shapes(li).insert(x) for x in tx]
[ly.prune_cell(c.cell_index(), -1) for c in list(ly.top_cells()) if c.name != "capsense_core"]
t.name = "capsense_analog_pex"; ly.write(str(B/"analog_pex.gds"))
