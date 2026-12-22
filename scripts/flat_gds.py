"""flat_gds.py in.gds top out.gds : flatten, keeping only the labels drawn in the top cell itself."""
import sys, klayout.db as k
ly = k.Layout(); ly.read(sys.argv[1]); t = ly.cell(sys.argv[2])
for c in ly.each_cell():
    if c.cell_index() == t.cell_index(): continue
    for li in ly.layer_indexes():
        for s in [s for s in c.shapes(li).each(k.Shapes.STexts)]: c.shapes(li).erase(s)
for i in [q.cell_index() for q in ly.top_cells() if q.cell_index() != t.cell_index()]: ly.prune_cell(i, -1)
t.flatten(True)
for li in ly.layer_indexes():
    r = k.Region(t.shapes(li)); r.merge(); tx = [s.text for s in t.shapes(li).each(k.Shapes.STexts) if s.text.string not in ('QA','QB')]
    t.shapes(li).clear(); t.shapes(li).insert(r); [t.shapes(li).insert(x) for x in tx]
ly.write(sys.argv[3])
