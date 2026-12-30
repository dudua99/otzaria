# usage: python3 glyphs.py <font files...>  -> per file: U+05F3/U+05F4 drawn / EMPTY / not-in-cmap
import sys,os
from fontTools.ttLib import TTFont
from fontTools.pens.boundsPen import BoundsPen
for f in sys.argv[1:]:
  t=TTFont(f);cm=t.getBestCmap();gs=t.getGlyphSet();r=[]
  for cp in (0x5F3,0x5F4):
    g=cm.get(cp)
    if g is None: r.append(f'{cp:04X}:not-in-cmap'); continue
    bp=BoundsPen(gs);gs[g].draw(bp);r.append(f'{cp:04X}:{"EMPTY" if bp.bounds is None else "drawn"}')
  print(os.path.basename(f),' '.join(r))
