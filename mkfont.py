import sys
from fontTools.fontBuilder import FontBuilder
from fontTools.pens.ttGlyphPen import TTGlyphPen
from fontTools.feaLib.builder import addOpenTypeFeaturesFromString

def box(x0,y0,x1,y1):
    p=TTGlyphPen(None); p.moveTo((x0,y0)); p.lineTo((x0,y1)); p.lineTo((x1,y1)); p.lineTo((x1,y0)); p.closePath(); return p.glyph()

def build(path, gpos_mark=False, presform=True, mark_advance=0):
    names=['.notdef','space','bet','dagesh','patah','betdagesh']
    fb=FontBuilder(1000, isTTF=True); fb.setupGlyphOrder(names)
    cmap={0x20:'space',0x05D1:'bet',0x05BC:'dagesh',0x05B7:'patah'}
    if presform: cmap[0xFB31]='betdagesh'
    fb.setupCharacterMap(cmap)
    g={'.notdef':box(0,0,500,700),'space':TTGlyphPen(None).glyph(),
       'bet':box(50,0,550,500),                 # base letter: ink y 0..500
       'dagesh':box(-350,200,-250,300),         # zero-width mark drawn left (RTL over base)
       'patah':box(-500,-200,-100,-120),
       'betdagesh':box(50,250,550,750)}         # presentation form drawn RAISED by 250
    fb.setupGlyf(g)
    adv={'.notdef':(500,0),'space':(300,0),'bet':(600,50),'dagesh':(mark_advance,0),'patah':(mark_advance,0),'betdagesh':(600,50)}
    fb.setupHorizontalMetrics(adv)
    fb.setupHorizontalHeader(ascent=900, descent=-300)
    fam=sys.argv[2]
    fb.setupNameTable({'familyName':fam,'styleName':'Regular'})
    fb.setupOS2(sTypoAscender=900, sTypoDescender=-300, usWinAscent=900, usWinDescent=300)
    fb.setupPost()
    if gpos_mark:
        addOpenTypeFeaturesFromString(fb.font, '''
languagesystem DFLT dflt; languagesystem hebr dflt;
@BASE=[bet]; @MARKS=[dagesh patah];
table GDEF { GlyphClassDef @BASE,,@MARKS,; } GDEF;
markClass [dagesh] <anchor -300 250> @CENTER;
feature mark { pos base bet <anchor 300 250> mark @CENTER; } mark;
''')
    fb.save(path)

kind=sys.argv[1]
out=sys.argv[3]
if kind=='a': build(out, gpos_mark=False, presform=True)       # no GPOS mark, has presentation form
elif kind=='b': build(out, gpos_mark=True, presform=True)      # GPOS mark, has presentation form
elif kind=='c': build(out, gpos_mark=False, presform=False)    # no GPOS, no presentation form
elif kind=='d': build(out, gpos_mark=False, presform=False, mark_advance=300)  # marks with advance width
