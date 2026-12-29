# Run on the PC that has the font: python check_font.py "C:\Windows\Fonts\<file>.ttf"
# Prints whether HarfBuzz will substitute Hebrew presentation forms (no GPOS 'mark'
# feature) and, per letter, how far the presentation-form glyph differs from the base.
import sys
from fontTools.ttLib import TTFont
f = TTFont(sys.argv[1], fontNumber=0)
feats = set()
if 'GPOS' in f and f['GPOS'].table.FeatureList:
    feats = {r.FeatureTag for r in f['GPOS'].table.FeatureList.FeatureRecord}
print('GPOS features:', sorted(feats) or 'none')
print('HarfBuzz composes to presentation forms:', 'mark' not in feats)
cmap = f.getBestCmap(); gs = f.getGlyphSet()
glyf = f['glyf'] if 'glyf' in f else None
pairs = {0xFB31:0x05D1,0xFB32:0x05D2,0xFB33:0x05D3,0xFB34:0x05D4,0xFB35:0x05D5,0xFB3B:0x05DB,0xFB3C:0x05DC,
         0xFB3E:0x05DE,0xFB40:0x05E0,0xFB44:0x05E4,0xFB46:0x05E6,0xFB47:0x05E7,0xFB49:0x05E9,0xFB4A:0x05EA,
         0xFB2A:0x05E9,0xFB2B:0x05E9,0xFB4B:0x05D5,0xFB2E:0x05D0,0xFB2F:0x05D0,0xFB1D:0x05D9}
for pf, base in sorted(pairs.items()):
    if pf not in cmap: continue
    g1, g2 = cmap[base], cmap[pf]
    line = f'U+{pf:04X} {g2} vs U+{base:04X} {g1}: adv {f["hmtx"][g2][0]} / {f["hmtx"][g1][0]}'
    if glyf:
        a, b = glyf[g1], glyf[g2]
        a.recalcBounds(glyf); b.recalcBounds(glyf)
        if hasattr(a,'yMin') and hasattr(b,'yMin'):
            line += f'  yMin {b.yMin}/{a.yMin} yMax {b.yMax}/{a.yMax}'
    print(line)
