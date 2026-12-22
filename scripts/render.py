"""render.py in.gds out.png w h [x0 y0 x1 y1] : layout picture without the fill shapes"""
import sys, os
os.environ.setdefault("QT_QPA_PLATFORM","offscreen")
import klayout.db as k, klayout.lay as lay
src, out, w, h = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
v = lay.LayoutView(); v.load_layout(src, False); v.max_hier()
for o,val in (("background-color","#0d1117"),("grid-visible","false"),("text-visible","false")): v.set_config(o,val)
v.clear_layers()
st = [(31,0,0x5a4a1f,1),(1,0,0x2f7d4f,0),(5,0,0xd0443e,0),(128,0,0xc77dff,0),(8,0,0x3f6fd8,0),(10,0,0x9a6cd6,0),(30,0,0x35b5a2,0),(50,0,0xe0a63a,0),
      (67,0,0x4a8f9e,0),(36,0,0x7fd1e0,0),(126,0,0xb98a5a,1),(134,0,0xd9b36c,0),(9,0,0xfff2cc,0),(39,0,0x777777,1)]
for l,d,c,dp in st:
    p = lay.LayerProperties(); p.source_layer=l; p.source_datatype=d; p.fill_color=c; p.frame_color=c; p.dither_pattern=dp if dp else 0; p.transparent=False; p.width=1; v.insert_layer(v.end_layers(), p)
b = k.DBox(*map(float, sys.argv[5:9])) if len(sys.argv) > 8 else v.active_cellview().cell.dbbox()
v.zoom_box(b); v.save_image_with_options(out, w, h, 0, 2, 0, b, False)
