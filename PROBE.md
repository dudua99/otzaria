# probe #7261 — real Linux app (Xvfb, library v41-20261126162443, Flutter 3.50.1)

BEFORE = upstream/dev a1ec75174 (runs 2,3: all views; run 4/6: below ×4 with item positions + [MEASURE] instrumentation local only). AFTER = 1aa33d0208 (same code as 29622028f9).

## run 3 (BEFORE, all scenarios, settled lines)
```
opened "בראשית" split=true pageShape=false active=[רש"י על בראשית] lines=1584
--- scenario side slow
  after tap: sel=10 top=6 vis=6..21 stateVis=6..21 bars=[y304-346] split=true pageShape=false cont=false 
  Alt+Arrow Down settled: sel=11 top=11 vis=11..26 stateVis=11..26 bars=[y94-136] split=true pageShape=false cont=false 
  Alt+Arrow Down settled: sel=12 top=12 vis=12..27 stateVis=12..27 bars=[y94-136] split=true pageShape=false cont=false 
  Alt+Arrow Up settled: sel=11 top=11 vis=11..26 stateVis=11..26 bars=[y94-136] split=true pageShape=false cont=false 
--- scenario side fast-double
  after tap: sel=10 top=6 vis=6..21 stateVis=6..21 bars=[y304-346] split=true pageShape=false cont=false 
  fast x2 settled: sel=12 top=12 vis=12..27 stateVis=12..27 bars=[y94-136] split=true pageShape=false cont=false 
--- scenario side held
  after tap: sel=10 top=6 vis=6..21 stateVis=6..21 bars=[y304-346] split=true pageShape=false cont=false 
  Alt+Arrow Down (held) settled: sel=11 top=11 vis=11..26 stateVis=11..26 bars=[y94-136] split=true pageShape=false cont=false 
--- scenario side windows-keydata
  after tap: sel=10 top=6 vis=6..21 stateVis=6..21 bars=[y304-346] split=true pageShape=false cont=false 
  Alt+Arrow Down settled: sel=11 top=11 vis=11..26 stateVis=11..26 bars=[y94-136] split=true pageShape=false cont=false 
  Alt+Arrow Up settled: sel=10 top=10 vis=10..25 stateVis=10..25 bars=[y94-136] split=true pageShape=false cont=false 
--- scenario side cross-heading
  after tap: sel=31 top=30 vis=30..43 stateVis=30..43 bars=[y174-216] split=true pageShape=false cont=false 
  Alt+Arrow Down settled: sel=32 top=32 vis=32..46 stateVis=32..46 bars=[y94-136] split=true pageShape=false cont=false 
  Alt+Arrow Down settled: sel=33 top=33 vis=33..47 stateVis=33..47 bars=[y94-154] split=true pageShape=false cont=false 
  Alt+Arrow Down settled: sel=34 top=34 vis=34..48 stateVis=34..48 bars=[y94-136] split=true pageShape=false cont=false 
  Alt+Arrow Down settled: sel=35 top=35 vis=35..49 stateVis=35..49 bars=[y94-136] split=true pageShape=false cont=false 
  Alt+Arrow Up settled: sel=34 top=34 vis=34..48 stateVis=34..48 bars=[y94-136] split=true pageShape=false cont=false 
  Alt+Arrow Up settled: sel=33 top=33 vis=33..47 stateVis=33..47 bars=[y94-154] split=true pageShape=false cont=false 
--- scenario side continuous
  after tap: sel=12 top=6 vis=6..29 stateVis=6..29 bars=[] gutterSelLines=[12] attachedGutter=[12] split=true pageShape=false cont=true 
  Alt+Arrow Down settled: sel=13 top=13 vis=13..33 stateVis=13..33 bars=[] gutterSelLines=[13] attachedGutter=[13] split=true pageShape=false cont=true 
  Alt+Arrow Down settled: sel=14 top=14 vis=14..33 stateVis=14..33 bars=[] gutterSelLines=[14] attachedGutter=[14] split=true pageShape=false cont=true 
  Alt+Arrow Up settled: sel=13 top=13 vis=13..33 stateVis=13..33 bars=[] gutterSelLines=[13] attachedGutter=[13] split=true pageShape=false cont=true 
opened "בראשית" split=false pageShape=false active=[רש"י על בראשית] lines=1584
--- scenario below slow
  after tap: sel=10 top=6 vis=6..16 stateVis=6..16 bars=[y304-346] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=11 top=12 vis=12..19 stateVis=12..19 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=13 top=13 vis=13..23 stateVis=13..23 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=12 top=12 vis=12..18 stateVis=12..18 bars=[y94-136] split=false pageShape=false cont=false 
--- scenario below fast-double
  after tap: sel=10 top=6 vis=6..16 stateVis=6..16 bars=[y304-346] split=false pageShape=false cont=false 
  fast x2 settled: sel=12 top=12 vis=12..18 stateVis=12..18 bars=[y94-136] split=false pageShape=false cont=false 
--- scenario below held
  after tap: sel=10 top=6 vis=6..16 stateVis=6..16 bars=[y304-346] split=false pageShape=false cont=false 
  Alt+Arrow Down (held) settled: sel=11 top=11 vis=11..19 stateVis=11..19 bars=[y94-136] split=false pageShape=false cont=false 
--- scenario below windows-keydata
  after tap: sel=10 top=6 vis=6..16 stateVis=6..16 bars=[y304-346] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=11 top=11 vis=11..19 stateVis=11..19 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=10 top=10 vis=10..21 stateVis=10..21 bars=[y94-136] split=false pageShape=false cont=false 
--- scenario below cross-heading
  after tap: sel=31 top=30 vis=30..43 stateVis=30..43 bars=[y174-216] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=32 top=32 vis=32..41 stateVis=32..41 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=33 top=33 vis=33..47 stateVis=33..47 bars=[y94-154] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=34 top=34 vis=34..48 stateVis=34..48 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=35 top=35 vis=35..43 stateVis=35..43 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=34 top=34 vis=34..48 stateVis=34..48 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=33 top=33 vis=33..47 stateVis=33..47 bars=[y94-154] split=false pageShape=false cont=false 
--- scenario below continuous
  after tap: sel=12 top=9 vis=9..16 stateVis=9..16 bars=[] gutterSelLines=[12] attachedGutter=[12] split=false pageShape=false cont=true 
  Alt+Arrow Down settled: sel=13 top=13 vis=13..29 stateVis=13..29 bars=[] gutterSelLines=[13] attachedGutter=[13] split=false pageShape=false cont=true 
  Alt+Arrow Down settled: sel=14 top=14 vis=14..33 stateVis=14..33 bars=[] gutterSelLines=[14] attachedGutter=[14] split=false pageShape=false cont=true 
  Alt+Arrow Up settled: sel=13 top=13 vis=13..29 stateVis=13..29 bars=[] gutterSelLines=[13] attachedGutter=[13] split=false pageShape=false cont=true 
opened "בראשית" split=false pageShape=false active=[] lines=1584
--- scenario plain slow
  after tap: sel=10 top=6 vis=6..21 stateVis=6..21 bars=[y304-346] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=11 top=11 vis=11..26 stateVis=11..26 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=12 top=12 vis=12..27 stateVis=12..27 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=11 top=11 vis=11..26 stateVis=11..26 bars=[y94-136] split=false pageShape=false cont=false 
--- scenario plain fast-double
  after tap: sel=10 top=6 vis=6..21 stateVis=6..21 bars=[y304-346] split=false pageShape=false cont=false 
  fast x2 settled: sel=12 top=12 vis=12..27 stateVis=12..27 bars=[y94-136] split=false pageShape=false cont=false 
--- scenario plain held
  after tap: sel=10 top=6 vis=6..21 stateVis=6..21 bars=[y304-346] split=false pageShape=false cont=false 
  Alt+Arrow Down (held) settled: sel=11 top=11 vis=11..26 stateVis=11..26 bars=[y94-136] split=false pageShape=false cont=false 
--- scenario plain windows-keydata
  after tap: sel=10 top=6 vis=6..21 stateVis=6..21 bars=[y304-346] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=11 top=11 vis=11..26 stateVis=11..26 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=10 top=10 vis=10..25 stateVis=10..25 bars=[y94-136] split=false pageShape=false cont=false 
--- scenario plain cross-heading
  after tap: sel=31 top=30 vis=30..43 stateVis=30..43 bars=[y174-216] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=32 top=32 vis=32..46 stateVis=32..46 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=33 top=33 vis=33..47 stateVis=33..47 bars=[y94-154] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=34 top=34 vis=34..48 stateVis=34..48 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=35 top=35 vis=35..49 stateVis=35..49 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=34 top=34 vis=34..48 stateVis=34..48 bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=33 top=33 vis=33..47 stateVis=33..47 bars=[y94-154] split=false pageShape=false cont=false 
--- scenario plain continuous
  after tap: sel=12 top=6 vis=6..29 stateVis=6..29 bars=[] gutterSelLines=[12] attachedGutter=[12] split=false pageShape=false cont=true 
  Alt+Arrow Down settled: sel=13 top=13 vis=13..33 stateVis=13..33 bars=[] gutterSelLines=[13] attachedGutter=[13] split=false pageShape=false cont=true 
  Alt+Arrow Down settled: sel=14 top=14 vis=14..33 stateVis=14..33 bars=[] gutterSelLines=[14] attachedGutter=[14] split=false pageShape=false cont=true 
  Alt+Arrow Up settled: sel=13 top=13 vis=13..33 stateVis=13..33 bars=[] gutterSelLines=[13] attachedGutter=[13] split=false pageShape=false cont=true 
opened "בראשית" split=false pageShape=true active=[רש"י על בראשית] lines=1584
--- scenario pageShape slow
  after tap: sel=9 top=5 vis=5..13 stateVis=5..13 bars=[y300-342] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Down settled: sel=10 top=10 vis=10..18 stateVis=10..18 bars=[y94-136] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Down settled: sel=11 top=11 vis=11..19 stateVis=11..19 bars=[y94-136] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Up settled: sel=10 top=10 vis=10..18 stateVis=10..18 bars=[y94-136] split=false pageShape=true cont=false focus=PageShapeContentFocus
--- scenario pageShape fast-double
  after tap: sel=9 top=5 vis=5..13 stateVis=5..13 bars=[y300-342] split=false pageShape=true cont=false focus=PageShapeContentFocus
  fast x2 settled: sel=11 top=11 vis=11..19 stateVis=11..19 bars=[y94-136] split=false pageShape=true cont=false focus=PageShapeContentFocus
--- scenario pageShape held
  after tap: sel=9 top=5 vis=5..13 stateVis=5..13 bars=[y300-342] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Down (held) settled: sel=10 top=10 vis=10..18 stateVis=10..18 bars=[y94-136] split=false pageShape=true cont=false focus=PageShapeContentFocus
--- scenario pageShape windows-keydata
  after tap: sel=9 top=5 vis=5..13 stateVis=5..13 bars=[y300-342] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Down settled: sel=10 top=10 vis=10..18 stateVis=10..18 bars=[y94-136] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Up settled: sel=9 top=9 vis=9..17 stateVis=9..17 bars=[y94-136] split=false pageShape=true cont=false focus=PageShapeContentFocus
--- scenario pageShape cross-heading
  after tap: sel=31 top=30 vis=30..36 stateVis=30..36 bars=[y174-254] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Down settled: sel=32 top=32 vis=32..38 stateVis=32..38 bars=[y94-174] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Down settled: sel=33 top=33 vis=33..40 stateVis=33..40 bars=[y94-154] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Down settled: sel=34 top=34 vis=34..41 stateVis=34..41 bars=[y94-136] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Down settled: sel=35 top=35 vis=35..42 stateVis=35..42 bars=[y94-174] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Up settled: sel=34 top=34 vis=34..41 stateVis=34..41 bars=[y94-136] split=false pageShape=true cont=false focus=PageShapeContentFocus
  Alt+Arrow Up settled: sel=33 top=33 vis=33..40 stateVis=33..40 bars=[y94-154] split=false pageShape=true cont=false focus=PageShapeContentFocus
```
## run 2 (BEFORE, incl. pageShape + long paragraphs)
```
opened "בראשית" split=false pageShape=true active=[רש"י על בראשית] lines=1584
--- scenario pageShape slow
  Alt+Arrow Down settled: sel=10 top=10 vis=10..18 stateVis=10..18 split=false pageShape=true cont=false 
  Alt+Arrow Down settled: sel=11 top=11 vis=11..19 stateVis=11..19 split=false pageShape=true cont=false 
  Alt+Arrow Up settled: sel=10 top=10 vis=10..18 stateVis=10..18 split=false pageShape=true cont=false 
--- scenario pageShape fast-double
  fast x2 settled: sel=11 top=11 vis=11..19 stateVis=11..19 split=false pageShape=true cont=false 
--- scenario pageShape held
  Alt+Arrow Down (held) settled: sel=10 top=10 vis=10..18 stateVis=10..18 split=false pageShape=true cont=false 
--- scenario pageShape windows-keydata
  Alt+Arrow Down settled: sel=10 top=10 vis=10..18 stateVis=10..18 split=false pageShape=true cont=false 
  Alt+Arrow Up settled: sel=9 top=9 vis=9..17 stateVis=9..17 split=false pageShape=true cont=false 
--- scenario pageShape cross-heading
  Alt+Arrow Down settled: sel=32 top=32 vis=32..38 stateVis=32..38 split=false pageShape=true cont=false 
  Alt+Arrow Down settled: sel=33 top=33 vis=33..40 stateVis=33..40 split=false pageShape=true cont=false 
  Alt+Arrow Down settled: sel=34 top=34 vis=34..41 stateVis=34..41 split=false pageShape=true cont=false 
  Alt+Arrow Down settled: sel=35 top=35 vis=35..42 stateVis=35..42 split=false pageShape=true cont=false 
  Alt+Arrow Up settled: sel=34 top=34 vis=34..41 stateVis=34..41 split=false pageShape=true cont=false 
  Alt+Arrow Up settled: sel=33 top=33 vis=33..40 stateVis=33..40 split=false pageShape=true cont=false 
opened "מיקרופדיה תלמודית" split=true pageShape=false active=[] lines=88183
  longest line in first 400: 185 len=2587
--- scenario מיקרופדיה תלמודית split=true long
  Alt+Arrow Down settled: sel=186 top=186 vis=186..201 stateVis=186..201 split=true pageShape=false cont=false 
  Alt+Arrow Up settled: sel=185 top=185 vis=185..185 stateVis=185..185 split=true pageShape=false cont=false 
  Alt+Arrow Up settled: sel=184 top=184 vis=184..185 stateVis=184..185 split=true pageShape=false cont=false 
opened "מיקרופדיה תלמודית" split=false pageShape=false active=[] lines=88183
  longest line in first 400: 185 len=2587
--- scenario מיקרופדיה תלמודית split=false long
  Alt+Arrow Down settled: sel=186 top=186 vis=186..201 stateVis=186..201 split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=185 top=185 vis=185..185 stateVis=185..185 split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=184 top=184 vis=184..185 stateVis=184..185 split=false pageShape=false cont=false 
opened "משנה תורה, הלכות שבת" split=true pageShape=false active=[] lines=691
  longest line in first 400: 177 len=1138
--- scenario משנה תורה, הלכות שבת split=true long
  Alt+Arrow Down settled: sel=178 top=178 vis=178..185 stateVis=178..185 split=true pageShape=false cont=false 
  Alt+Arrow Up settled: sel=177 top=177 vis=177..182 stateVis=177..182 split=true pageShape=false cont=false 
  Alt+Arrow Up settled: sel=176 top=176 vis=176..182 stateVis=176..182 split=true pageShape=false cont=false 
opened "משנה תורה, הלכות שבת" split=false pageShape=false active=[] lines=691
  longest line in first 400: 177 len=1138
--- scenario משנה תורה, הלכות שבת split=false long
  Alt+Arrow Down settled: sel=178 top=178 vis=178..185 stateVis=178..185 split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=177 top=177 vis=177..182 stateVis=177..182 split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=176 top=176 vis=176..182 stateVis=176..182 split=false pageShape=false cont=false 
```
## run 6 (BEFORE, below r0, instrumented)
```
[PROBE] --- scenario below slow r0
[MEASURE] landed=5 items=5:-0.0029..0.0572,6:0.0572..0.1173,7:0.1173..0.1774,8:0.1774..0.2375,9:0.2375..0.2976,10:0.2976..0.3577 -> top=6 vis0=[6, 7, 8]
[PROBE]   after tap: sel=10 top=6 vis=6..16 stateVis=6..16 items=[5:-0.003..0.057,6:0.057..0.117,7:0.117..0.177,8:0.177..0.237] bars=[y304-346] split=false pageShape=false cont=false 
[RPOS] raw=[11:-0.0029..0.5866, 12:0.5866..0.6466, 13:0.6466..0.7067] filtered=[11, 12, 13] seg=[11] hdr=false vis=[12, 13, 14]
[MEASURE] landed=11 items=11:-0.0029..0.5866 -> top=12 vis0=[12, 13, 14]
[RPOS] raw=[11:-0.0029..0.5408, 12:0.5408..0.6009, 13:0.6009..0.6609] filtered=[11, 12, 13] seg=[11] hdr=false vis=[12, 13, 14]
[PROBE]   Alt+Arrow Down settled: sel=11 top=12 vis=12..19 stateVis=12..19 items=[11:-0.003..0.541] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[11:-0.0029..0.5408, 12:0.5408..0.6009, 13:0.6009..0.6609] filtered=[11, 12, 13] seg=[11] hdr=false vis=[12, 13, 14]
[RPOS] raw=[13:-0.0029..0.3834, 14:0.3834..0.4435, 15:0.4435..0.5036] filtered=[13, 14, 15] seg=[13] hdr=false vis=[14, 15, 16]
[MEASURE] landed=13 items=13:-0.0029..0.3834 -> top=14 vis0=[14, 15, 16]
[PROBE]   Alt+Arrow Down settled: sel=13 top=13 vis=13..23 stateVis=13..23 items=[13:-0.003..0.383,14:0.383..0.443,15:0.443..0.504] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[13:-0.0029..0.3834, 14:0.3834..0.4435, 15:0.4435..0.5036] filtered=[13, 14, 15] seg=[13] hdr=false vis=[14, 15, 16]
[RPOS] raw=[12:-0.0029..0.6652, 13:0.6652..0.7253, 14:0.7253..0.7854] filtered=[12, 13, 14] seg=[12] hdr=false vis=[13, 14, 15]
[MEASURE] landed=12 items=12:-0.0029..0.6652 -> top=13 vis0=[13, 14, 15]
[PROBE]   Alt+Arrow Up settled: sel=12 top=12 vis=12..18 stateVis=12..18 items=[12:-0.003..0.665] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[12:-0.0029..0.6652, 13:0.6652..0.7253, 14:0.7253..0.7854] filtered=[12, 13, 14] seg=[12] hdr=false vis=[13, 14, 15]
[RPOS] raw=[12:-0.0029..0.6652, 13:0.6652..0.7253, 14:0.7253..0.7854] filtered=[12, 13, 14] seg=[12] hdr=false vis=[13, 14, 15]
[MEASURE] landed=12 items=12:-0.0029..0.6652 -> top=13 vis0=[13, 14, 15]
[PROBE]   after tap: sel=12 top=12 vis=12..18 stateVis=12..18 items=[12:-0.003..0.665] bars=[y94-136] split=false pageShape=false cont=false focus=KeepSelectionOnWindowBlurFocusNode
[RPOS] raw=[12:-0.0029..0.6652, 13:0.6652..0.7253, 14:0.7253..0.7854] filtered=[12, 13, 14] seg=[12] hdr=false vis=[13, 14, 15]
[RPOS] raw=[13:-0.0029..0.3834, 14:0.3834..0.4435, 15:0.4435..0.5036] filtered=[13, 14, 15] seg=[13] hdr=false vis=[14, 15, 16]
[MEASURE] landed=13 items=13:-0.0029..0.3834 -> top=14 vis0=[14, 15, 16]
[PROBE]   Alt+Arrow Down settled: sel=13 top=13 vis=13..23 stateVis=13..23 items=[13:-0.003..0.383,14:0.383..0.443,15:0.443..0.504] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[13:-0.0029..0.3834, 14:0.3834..0.4435, 15:0.4435..0.5036] filtered=[13, 14, 15] seg=[13] hdr=false vis=[14, 15, 16]
[MEASURE] landed=14 items=14:-0.0029..0.0572,15:0.0572..0.1173,16:0.1173..0.1774,17:0.1774..0.2375,18:0.2375..0.2976,19:0.2976..0.3577 -> top=15 vis0=[15, 16, 17]
[PROBE]   Alt+Arrow Down settled: sel=14 top=14 vis=14..28 stateVis=14..28 items=[14:-0.003..0.057,15:0.057..0.117,16:0.117..0.177,17:0.177..0.237] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[13:-0.0029..0.3834, 14:0.3834..0.4435, 15:0.4435..0.5036] filtered=[13, 14, 15] seg=[13] hdr=false vis=[14, 15, 16]
[MEASURE] landed=13 items=13:-0.0029..0.3834 -> top=14 vis0=[14, 15, 16]
[PROBE]   Alt+Arrow Up settled: sel=13 top=13 vis=13..23 stateVis=13..23 items=[13:-0.003..0.383,14:0.383..0.443,15:0.443..0.504] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[13:-0.0029..0.3834, 14:0.3834..0.4435, 15:0.4435..0.5036] filtered=[13, 14, 15] seg=[13] hdr=false vis=[14, 15, 16]
[MEASURE] landed=19 items=19:-0.0029..0.0572,20:0.0572..0.1173,21:0.1173..0.1774,22:0.1774..0.2918,23:0.2918..0.3519 -> top=20 vis0=[20, 21, 22]
[PROBE]   after tap: sel=23 top=20 vis=20..27 stateVis=20..27 items=[19:-0.003..0.057,20:0.057..0.117,21:0.117..0.177,22:0.177..0.292] bars=[y300-342] split=false pageShape=false cont=false 
[MEASURE] landed=24 items=24:-0.0029..0.0572,25:0.0572..0.1173,26:0.1173..0.1774,27:0.1774..0.2918,28:0.2918..0.3519 -> top=25 vis0=[25, 26, 27]
[PROBE]   Alt+Arrow Down settled: sel=24 top=24 vis=24..36 stateVis=24..36 items=[24:-0.003..0.057,25:0.057..0.117,26:0.117..0.177,27:0.177..0.292] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[25:-0.0029..0.5007, 26:0.5007..0.5608, 27:0.5608..0.6753] filtered=[25, 26, 27] seg=[25] hdr=false vis=[26, 27, 28]
[MEASURE] landed=25 items=25:-0.0029..0.5007 -> top=26 vis0=[26, 27, 28]
[PROBE]   Alt+Arrow Down settled: sel=25 top=25 vis=25..31 stateVis=25..31 items=[25:-0.003..0.501] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[25:-0.0029..0.5007, 26:0.5007..0.5608, 27:0.5608..0.6753] filtered=[25, 26, 27] seg=[25] hdr=false vis=[26, 27, 28]
[MEASURE] landed=24 items=24:-0.0029..0.0572,25:0.0572..0.1173,26:0.1173..0.1774,27:0.1774..0.2918,28:0.2918..0.3519 -> top=25 vis0=[25, 26, 27]
[PROBE]   Alt+Arrow Up settled: sel=24 top=24 vis=24..36 stateVis=24..36 items=[24:-0.003..0.057,25:0.057..0.117,26:0.117..0.177,27:0.177..0.292] bars=[y94-136] split=false pageShape=false cont=false 
[MEASURE] landed=26 items=26:-0.0029..0.0572,27:0.0572..0.1717,28:0.1717..0.2318,29:0.2318..0.3462 -> top=27 vis0=[27, 28, 29]
[PROBE]   after tap: sel=29 top=27 vis=27..33 stateVis=27..33 items=[26:-0.003..0.057,27:0.057..0.172,28:0.172..0.232,29:0.232..0.672] bars=[y258-338] split=false pageShape=false cont=false 
[RPOS] raw=[30:-0.0029..0.4850, 31:0.4850..0.5451, 32:0.5451..0.6052] filtered=[30, 31, 32] seg=[30] hdr=false vis=[30, 31, 32]
[MEASURE] landed=30 items=30:-0.0029..0.4850 -> top=30 vis0=[30, 31, 32]
[PROBE]   Alt+Arrow Down settled: sel=30 top=30 vis=30..38 stateVis=30..38 items=[30:-0.003..0.485,31:0.485..0.545] bars=[y94-174] split=false pageShape=false cont=false 
[RPOS] raw=[30:-0.0029..0.4850, 31:0.4850..0.5451, 32:0.5451..0.6052] filtered=[30, 31, 32] seg=[30] hdr=false vis=[30, 31, 32]
[MEASURE] landed=31 items=31:-0.0029..0.0572,32:0.0572..0.1173,33:0.1173..0.2031,34:0.2031..0.2632,35:0.2632..0.3233 -> top=32 vis0=[32, 33, 34]
[PROBE]   Alt+Arrow Down settled: sel=31 top=31 vis=31..45 stateVis=31..45 items=[31:-0.003..0.057,32:0.057..0.117,33:0.117..0.203,34:0.203..0.263] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[30:-0.0029..0.4850, 31:0.4850..0.5451, 32:0.5451..0.6052] filtered=[30, 31, 32] seg=[30] hdr=false vis=[30, 31, 32]
[MEASURE] landed=30 items=30:-0.0029..0.4850 -> top=30 vis0=[30, 31, 32]
[PROBE]   Alt+Arrow Up settled: sel=30 top=30 vis=30..38 stateVis=30..38 items=[30:-0.003..0.485,31:0.485..0.545] bars=[y94-174] split=false pageShape=false cont=false 
[RPOS] raw=[30:-0.0029..0.4850, 31:0.4850..0.5451, 32:0.5451..0.6052] filtered=[30, 31, 32] seg=[30] hdr=false vis=[30, 31, 32]
[MEASURE] landed=5 items=5:-0.0029..0.0572,6:0.0572..0.1173,7:0.1173..0.1774,8:0.1774..0.2375,9:0.2375..0.2976,10:0.2976..0.3577 -> top=6 vis0=[6, 7, 8]
[PROBE]   after tap: sel=10 top=6 vis=6..16 stateVis=6..16 items=[5:-0.003..0.057,6:0.057..0.117,7:0.117..0.177,8:0.177..0.237] bars=[y304-346] split=false pageShape=false cont=false 
[RPOS] raw=[12:-0.0029..0.6652, 13:0.6652..0.7253, 14:0.7253..0.7854] filtered=[12, 13, 14] seg=[12] hdr=false vis=[13, 14, 15]
[MEASURE] landed=12 items=12:-0.0029..0.6652 -> top=13 vis0=[13, 14, 15]
[RPOS] raw=[12:-0.0029..0.6652, 13:0.6652..0.7253, 14:0.7253..0.7854] filtered=[12, 13, 14] seg=[12] hdr=false vis=[13, 14, 15]
[MEASURE] landed=5 items=5:-0.0029..0.0572,6:0.0572..0.1173,7:0.1173..0.1774,8:0.1774..0.2375,9:0.2375..0.2976,10:0.2976..0.3577 -> top=6 vis0=[6, 7, 8]
[PROBE]   after tap: sel=10 top=6 vis=6..16 stateVis=6..16 items=[5:-0.003..0.057,6:0.057..0.117,7:0.117..0.177,8:0.177..0.237] bars=[y304-346] split=false pageShape=false cont=false 
[RPOS] raw=[11:-0.0029..0.5408, 12:0.5408..0.6009, 13:0.6009..0.6609] filtered=[11, 12, 13] seg=[11] hdr=false vis=[12, 13, 14]
[MEASURE] landed=11 items=11:-0.0029..0.5408 -> top=12 vis0=[12, 13, 14]
[PROBE]   Alt+Arrow Down (held) settled: sel=11 top=11 vis=11..19 stateVis=11..19 items=[11:-0.003..0.541] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[11:-0.0029..0.5408, 12:0.5408..0.6009, 13:0.6009..0.6609] filtered=[11, 12, 13] seg=[11] hdr=false vis=[12, 13, 14]
[MEASURE] landed=5 items=5:-0.0029..0.0572,6:0.0572..0.1173,7:0.1173..0.1774,8:0.1774..0.2375,9:0.2375..0.2976,10:0.2976..0.3577 -> top=6 vis0=[6, 7, 8]
[PROBE]   after tap: sel=10 top=6 vis=6..16 stateVis=6..16 items=[5:-0.003..0.057,6:0.057..0.117,7:0.117..0.177,8:0.177..0.237] bars=[y304-346] split=false pageShape=false cont=false 
[RPOS] raw=[11:-0.0029..0.5408, 12:0.5408..0.6009, 13:0.6009..0.6609] filtered=[11, 12, 13] seg=[11] hdr=false vis=[12, 13, 14]
[MEASURE] landed=11 items=11:-0.0029..0.5408 -> top=12 vis0=[12, 13, 14]
[PROBE]   Alt+Arrow Down settled: sel=11 top=11 vis=11..19 stateVis=11..19 items=[11:-0.003..0.541] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[11:-0.0029..0.5408, 12:0.5408..0.6009, 13:0.6009..0.6609] filtered=[11, 12, 13] seg=[11] hdr=false vis=[12, 13, 14]
[RPOS] raw=[10:-0.0029..0.3362, 11:0.3362..0.3963, 12:0.3963..0.4564] filtered=[10, 11, 12] seg=[10] hdr=false vis=[11, 12, 13]
[MEASURE] landed=10 items=10:-0.0029..0.3362 -> top=11 vis0=[11, 12, 13]
[PROBE]   Alt+Arrow Up settled: sel=10 top=10 vis=10..21 stateVis=10..21 items=[10:-0.003..0.336,11:0.336..0.396,12:0.396..0.456,13:0.456..0.516] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[10:-0.0029..0.3362, 11:0.3362..0.3963, 12:0.3963..0.4564] filtered=[10, 11, 12] seg=[10] hdr=false vis=[11, 12, 13]
[MEASURE] landed=30 items=30:-0.0029..0.1116,31:0.1116..0.1717,32:0.1717..0.2318,33:0.2318..0.3176 -> top=30 vis0=[30, 31, 32]
[PROBE]   after tap: sel=31 top=30 vis=30..43 stateVis=30..43 items=[30:-0.003..0.112,31:0.112..0.172,32:0.172..0.232,33:0.232..0.318] bars=[y174-216] split=false pageShape=false cont=false 
[RPOS] raw=[32:-0.0029..0.3834, 33:0.3834..0.4692, 34:0.4692..0.5293] filtered=[32, 33, 34] seg=[32] hdr=false vis=[33, 34, 35]
[MEASURE] landed=32 items=32:-0.0029..0.3834 -> top=33 vis0=[33, 34, 35]
[PROBE]   Alt+Arrow Down settled: sel=32 top=32 vis=32..41 stateVis=32..41 items=[32:-0.003..0.383,33:0.383..0.469,34:0.469..0.529] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[32:-0.0029..0.3834, 33:0.3834..0.4692, 34:0.4692..0.5293] filtered=[32, 33, 34] seg=[32] hdr=false vis=[33, 34, 35]
[MEASURE] landed=33 items=33:-0.0029..0.0830,34:0.0830..0.1431,35:0.1431..0.2031,36:0.2031..0.2632,37:0.2632..0.3677 -> top=33 vis0=[33, 34, 35]
[PROBE]   Alt+Arrow Down settled: sel=33 top=33 vis=33..47 stateVis=33..47 items=[33:-0.003..0.083,34:0.083..0.143,35:0.143..0.203,36:0.203..0.263] bars=[y94-154] split=false pageShape=false cont=false 
[MEASURE] landed=34 items=34:-0.0029..0.0572,35:0.0572..0.1173,36:0.1173..0.1774,37:0.1774..0.2818,38:0.2818..0.3963 -> top=35 vis0=[35, 36, 37]
[PROBE]   Alt+Arrow Down settled: sel=34 top=34 vis=34..48 stateVis=34..48 items=[34:-0.003..0.057,35:0.057..0.117,36:0.117..0.177,37:0.177..0.282] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[35:-0.0029..0.4306, 36:0.4306..0.4907, 37:0.4907..0.5951] filtered=[35, 36, 37] seg=[35] hdr=false vis=[36, 37, 38]
[MEASURE] landed=35 items=35:-0.0029..0.4306 -> top=36 vis0=[36, 37, 38]
[PROBE]   Alt+Arrow Down settled: sel=35 top=35 vis=35..43 stateVis=35..43 items=[35:-0.003..0.431,36:0.431..0.491,37:0.491..0.595] bars=[y94-136] split=false pageShape=false cont=false 
[RPOS] raw=[35:-0.0029..0.4306, 36:0.4306..0.4907, 37:0.4907..0.5951] filtered=[35, 36, 37] seg=[35] hdr=false vis=[36, 37, 38]
[MEASURE] landed=34 items=34:-0.0029..0.0572,35:0.0572..0.1173,36:0.1173..0.1774,37:0.1774..0.2818,38:0.2818..0.3963 -> top=35 vis0=[35, 36, 37]
[PROBE]   Alt+Arrow Up settled: sel=34 top=34 vis=34..48 stateVis=34..48 items=[34:-0.003..0.057,35:0.057..0.117,36:0.117..0.177,37:0.177..0.282] bars=[y94-136] split=false pageShape=false cont=false 
[MEASURE] landed=33 items=33:-0.0029..0.0830,34:0.0830..0.1431,35:0.1431..0.2031,36:0.2031..0.2632,37:0.2632..0.3677 -> top=33 vis0=[33, 34, 35]
[PROBE]   Alt+Arrow Up settled: sel=33 top=33 vis=33..47 stateVis=33..47 items=[33:-0.003..0.083,34:0.083..0.143,35:0.143..0.203,36:0.203..0.263] bars=[y94-154] split=false pageShape=false cont=false 
[MEASURE] landed=33 items=3:-0.0029..0.0830,4:0.0830..1.0129 -> top=33 vis0=[33, 34, 35]
[RPOS] raw=[2:-0.0587..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[6, 7, 8]
[MEASURE] landed=5 items=2:-0.0587..1.3076 -> top=6 vis0=[6, 7, 8]
[RPOS] raw=[2:-0.0587..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[6, 7, 8]
[RPOS] raw=[2:-0.0587..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[6, 7, 8]
[RPOS] raw=[2:-0.0587..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[6, 7, 8]
[RPOS] raw=[2:-0.0587..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[6, 7, 8]
[RPOS] raw=[2:-0.0587..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[6, 7, 8]
[RPOS] raw=[2:-0.0587..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[6, 7, 8]
[RPOS] raw=[2:-0.0587..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[6, 7, 8]
[RPOS] raw=[2:-0.1874..1.9814] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[9, 10, 11]
[RPOS] raw=[2:-0.1874..1.8398] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[9, 10, 11]
[PROBE]   after tap: sel=12 top=9 vis=9..16 stateVis=9..12 items=[2:-0.187..1.840] bars=[] gutterSelLines=[12] attachedGutter=[12] split=false pageShape=false cont=true 
[RPOS] raw=[2:-0.1874..1.8398] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[9, 10, 11]
[RPOS] raw=[2:-0.3848..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[14, 15, 16]
[MEASURE] landed=13 items=2:-0.3848..1.3076 -> top=14 vis0=[14, 15, 16]
[PROBE]   Alt+Arrow Down settled: sel=13 top=13 vis=13..29 stateVis=13..29 items=[2:-0.385..1.308] bars=[] gutterSelLines=[13] attachedGutter=[13] split=false pageShape=false cont=true 
[RPOS] raw=[2:-0.3848..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[14, 15, 16]
[RPOS] raw=[2:-0.3848..0.9814, 3:0.9800..1.0658] filtered=[2, 3] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[14, 15, 16]
[MEASURE] landed=14 items=2:-0.3848..0.9814 -> top=14 vis0=[14, 15, 16]
[PROBE]   Alt+Arrow Down settled: sel=14 top=14 vis=14..33 stateVis=14..33 items=[2:-0.385..0.981] bars=[] gutterSelLines=[14] attachedGutter=[14] split=false pageShape=false cont=true 
[RPOS] raw=[2:-0.3848..0.9814, 3:0.9800..1.0658] filtered=[2, 3] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[14, 15, 16]
[RPOS] raw=[2:-0.3848..1.3076] filtered=[2] seg=[2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] hdr=false vis=[14, 15, 16]
[MEASURE] landed=13 items=2:-0.3848..1.3076 -> top=14 vis0=[14, 15, 16]
[PROBE]   Alt+Arrow Up settled: sel=13 top=13 vis=13..29 stateVis=13..29 items=[2:-0.385..1.308] bars=[] gutterSelLines=[13] attachedGutter=[13] split=false pageShape=false cont=true 
[RPOS] raw=[13:-0.0029..0.3834, 14:0.3834..0.4435, 15:0.4435..0.5036] filtered=[13, 14, 15] seg=[13] hdr=false vis=[14, 15, 16]
[MEASURE] landed=13 items=13:-0.0029..0.3834 -> top=14 vis0=[14, 15, 16]
```
## AFTER (below)
```
--- scenario below slow r0
  after tap: sel=10 top=5 vis=5..16 stateVis=5..16 items=[5:-0.003..0.057,6:0.057..0.117,7:0.117..0.177,8:0.177..0.237] bars=[y304-346] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=11 top=11 vis=11..19 stateVis=11..19 items=[11:-0.003..0.541] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=12 top=12 vis=12..18 stateVis=12..18 items=[12:-0.003..0.665] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=11 top=11 vis=11..19 stateVis=11..19 items=[11:-0.003..0.541] bars=[y94-136] split=false pageShape=false cont=false 
--- scenario below slow r1
  after tap: sel=17 top=12 vis=12..22 stateVis=12..22 items=[12:-0.003..0.057,13:0.057..0.117,14:0.117..0.177,15:0.177..0.237] bars=[y304-346] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=18 top=18 vis=18..30 stateVis=18..30 items=[18:-0.003..0.057,19:0.057..0.117,20:0.117..0.177,21:0.177..0.237] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=19 top=19 vis=19..28 stateVis=19..28 items=[19:-0.003..0.383,20:0.383..0.443,21:0.443..0.504] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=18 top=18 vis=18..30 stateVis=18..30 items=[18:-0.003..0.057,19:0.057..0.117,20:0.117..0.177,21:0.177..0.237] bars=[y94-136] split=false pageShape=false cont=false 
--- scenario below slow r2
  after tap: sel=23 top=19 vis=19..27 stateVis=19..27 items=[19:-0.003..0.057,20:0.057..0.117,21:0.117..0.177,22:0.177..0.292] bars=[y300-342] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=24 top=24 vis=24..36 stateVis=24..36 items=[24:-0.003..0.057,25:0.057..0.117,26:0.117..0.177,27:0.177..0.292] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=25 top=25 vis=25..31 stateVis=25..31 items=[25:-0.003..0.501] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=24 top=24 vis=24..36 stateVis=24..36 items=[24:-0.003..0.057,25:0.057..0.117,26:0.117..0.177,27:0.177..0.292] bars=[y94-136] split=false pageShape=false cont=false 
--- scenario below slow r3
  after tap: sel=29 top=26 vis=26..33 stateVis=26..33 items=[26:-0.003..0.057,27:0.057..0.172,28:0.172..0.232,29:0.232..0.672] bars=[y258-338] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=30 top=30 vis=30..38 stateVis=30..38 items=[30:-0.003..0.485,31:0.485..0.545] bars=[y94-174] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=31 top=31 vis=31..45 stateVis=31..45 items=[31:-0.003..0.057,32:0.057..0.117,33:0.117..0.203,34:0.203..0.263] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=30 top=30 vis=30..38 stateVis=30..38 items=[30:-0.003..0.485,31:0.485..0.545] bars=[y94-174] split=false pageShape=false cont=false 
--- scenario below fast-double
  after tap: sel=10 top=5 vis=5..16 stateVis=5..16 items=[5:-0.003..0.057,6:0.057..0.117,7:0.117..0.177,8:0.177..0.237] bars=[y304-346] split=false pageShape=false cont=false 
  fast x2 settled: sel=12 top=12 vis=12..18 stateVis=12..18 items=[12:-0.003..0.665] bars=[y94-136] split=false pageShape=false cont=false 
--- scenario below held
  after tap: sel=10 top=5 vis=5..16 stateVis=5..16 items=[5:-0.003..0.057,6:0.057..0.117,7:0.117..0.177,8:0.177..0.237] bars=[y304-346] split=false pageShape=false cont=false 
  Alt+Arrow Down (held) settled: sel=11 top=11 vis=11..19 stateVis=11..19 items=[11:-0.003..0.541] bars=[y94-136] split=false pageShape=false cont=false 
--- scenario below windows-keydata
  after tap: sel=10 top=5 vis=5..16 stateVis=5..16 items=[5:-0.003..0.057,6:0.057..0.117,7:0.117..0.177,8:0.177..0.237] bars=[y304-346] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=11 top=11 vis=11..19 stateVis=11..19 items=[11:-0.003..0.541] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=10 top=10 vis=10..21 stateVis=10..21 items=[10:-0.003..0.336,11:0.336..0.396,12:0.396..0.456,13:0.456..0.516] bars=[y94-136] split=false pageShape=false cont=false 
--- scenario below cross-heading
  after tap: sel=31 top=30 vis=30..43 stateVis=30..43 items=[30:-0.003..0.112,31:0.112..0.172,32:0.172..0.232,33:0.232..0.318] bars=[y174-216] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=32 top=32 vis=32..41 stateVis=32..41 items=[32:-0.003..0.383,33:0.383..0.469,34:0.469..0.529] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=33 top=33 vis=33..47 stateVis=33..47 items=[33:-0.003..0.083,34:0.083..0.143,35:0.143..0.203,36:0.203..0.263] bars=[y94-154] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=34 top=34 vis=34..48 stateVis=34..48 items=[34:-0.003..0.057,35:0.057..0.117,36:0.117..0.177,37:0.177..0.282] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Down settled: sel=35 top=35 vis=35..43 stateVis=35..43 items=[35:-0.003..0.431,36:0.431..0.491,37:0.491..0.595] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=34 top=34 vis=34..48 stateVis=34..48 items=[34:-0.003..0.057,35:0.057..0.117,36:0.117..0.177,37:0.177..0.282] bars=[y94-136] split=false pageShape=false cont=false 
  Alt+Arrow Up settled: sel=33 top=33 vis=33..47 stateVis=33..47 items=[33:-0.003..0.083,34:0.083..0.143,35:0.143..0.203,36:0.203..0.263] bars=[y94-154] split=false pageShape=false cont=false 
--- scenario below continuous
  after tap: sel=12 top=9 vis=9..16 stateVis=9..16 items=[2:-0.187..1.840] bars=[] gutterSelLines=[12] attachedGutter=[12] split=false pageShape=false cont=true 
```
## probe test (local only, never committed)
```dart
// Local-only probe for #7261 (never committed): real app, real library,
// real key events (Alt+ArrowDown/Up) through the binding.
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/text_book/view/widgets/selection_gutter_painter.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('PROBE_DIR', defaultValue: '/tmp/cl/probe/out');

void _note(String s) {
  // ignore: avoid_print
  print('[PROBE] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

Future<bool> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

class _Observer extends BlocObserver {
  _Observer(this.inner);
  final BlocObserver inner;
  @override
  void onEvent(Bloc bloc, Object? event) {
    if (event is UpdateSelectedIndex) {
      final st = StackTrace.current.toString().split('\n')
          .where((l) => l.contains('package:otzaria') && !l.contains('probe_7261'))
          .take(6).join(' | ');
      _note('  EVENT UpdateSelectedIndex(${event.index}) from: $st');
    }
    inner.onEvent(bloc, event);
  }
  @override
  void onChange(BlocBase bloc, Change change) => inner.onChange(bloc, change);
  @override
  void onError(BlocBase bloc, Object error, StackTrace st) => inner.onError(bloc, error, st);
  @override
  void onTransition(Bloc bloc, Transition t) => inner.onTransition(bloc, t);
  @override
  void onCreate(BlocBase bloc) => inner.onCreate(bloc);
  @override
  void onClose(BlocBase bloc) => inner.onClose(bloc);
}

String _describe(TextBookTab tab) {
  final s = tab.bloc.state;
  if (s is! TextBookLoaded) return 'not loaded';
  final pos = tab.lines.position.value;
  final vis = pos?.visibleLines ?? const <int>[];
  final gutters = find.byType(ReaderLineGutter).evaluate()
      .map((e) => (e.widget as ReaderLineGutter).selectedLines)
      .where((l) => l.isNotEmpty).expand((l) => l).toSet().toList()..sort();
  final rgutters = <int>{};
  for (final e in find.byType(ReaderLineGutter).evaluate()) {
    final ro = e.renderObject;
    if (ro is RenderReaderLineGutter && ro.attached && (e.widget as ReaderLineGutter).selectedLines.isNotEmpty) {
      rgutters.addAll((e.widget as ReaderLineGutter).selectedLines);
    }
  }
  final bars = <String>[];
  for (final e in find.byType(CustomPaint).evaluate()) {
    final w = e.widget as CustomPaint;
    if (w.painter is SelectionGutterPainter || w.foregroundPainter is SelectionGutterPainter) {
      final ro = e.renderObject as RenderBox?;
      if (ro == null || !ro.attached || !ro.hasSize) { bars.add('detached'); continue; }
      final r = ro.localToGlobal(Offset.zero) & ro.size;
      bars.add('y${r.top.round()}-${r.bottom.round()}');
    }
  }
  final raw = tab.lines.positionsListener.itemPositions.value.toList()
    ..sort((a, b) => a.index.compareTo(b.index));
  final items = raw.where((p) => p.itemTrailingEdge > -0.05 && p.itemLeadingEdge < 0.5).take(4)
      .map((p) => '${p.index}:${p.itemLeadingEdge.toStringAsFixed(3)}..${p.itemTrailingEdge.toStringAsFixed(3)}').join(',');
  final focus = FocusManager.instance.primaryFocus;
  return 'sel=${s.selectedIndex} headEnd=${s.selectedHeadingSectionEnd} '
      'top=${pos?.topLine} vis=${vis.isEmpty ? '[]' : '${vis.first}..${vis.last}'} '
      'stateVis=${s.visibleIndices.isEmpty ? '[]' : '${s.visibleIndices.first}..${s.visibleIndices.last}'} '
      'items=[$items] bars=$bars gutterSelLines=$gutters attachedGutter=${rgutters.toList()..sort()} '
      'split=${s.showSplitView} pageShape=${s.showPageShapeView} cont=${s.continuousReadingMode} '
      'focus=${focus?.debugLabel ?? focus?.runtimeType}';
}

Future<void> _altArrow(WidgetTester tester, LogicalKeyboardKey key,
    {String platform = 'linux', bool repeat = false}) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft, platform: platform);
  await tester.sendKeyDownEvent(key, platform: platform);
  if (repeat) {
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 40));
      await tester.sendKeyRepeatEvent(key, platform: platform);
    }
  }
  await tester.sendKeyUpEvent(key, platform: platform);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft, platform: platform);
}

Future<void> _trace(WidgetTester tester, TextBookTab tab, String label,
    {Duration total = const Duration(milliseconds: 1500)}) async {
  // samples during the navigation scroll, then the settled state
  for (final ms in [16, 100, 250, 400]) {
    await _pumpFor(tester, Duration(milliseconds: ms == 16 ? 16 : 120));
    _note('  $label +~${ms}ms: ${_describe(tab)}');
  }
  await _pumpFor(tester, total);
  _note('  $label settled: ${_describe(tab)}');
}

Future<TextBookTab?> _open(WidgetTester tester, TabsBloc tabs, TextBook book,
    {required bool split, List<String> commentators = const [], bool pageShape = false, int index = 0}) async {
  tabs.add(CloseAllTabs());
  await _pumpFor(tester, const Duration(seconds: 2));
  final tab = TextBookTab(book: book, index: index, commentators: const [],
      splitedView: split, showPageShapeView: pageShape);
  tabs.add(AddTab(tab));
  tester.element(find.byType(App)).read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
  final ok = await _waitUntil(tester,
      () => tab.bloc.state is TextBookLoaded && tab.lines.isAttached,
      timeout: const Duration(seconds: 90));
  if (!ok) { _note('open failed ${book.title} state=${tab.bloc.state.runtimeType} attached=${tab.lines.isAttached}'); return null; }
  TextBookLoaded loaded() => tab.bloc.state as TextBookLoaded;
  await _waitUntil(tester, () => loaded().commentatorsLoaded, timeout: const Duration(seconds: 30));
  final active = [for (final c in commentators) if (loaded().availableCommentators.contains(c)) c];
  if (commentators.isNotEmpty) {
    tab.bloc.add(UpdateCommentators(active));
    await _waitUntil(tester, () => listEquals(loaded().activeCommentators, active) && !loaded().linksLoading,
        timeout: const Duration(seconds: 30));
  }
  await _pumpFor(tester, const Duration(seconds: 3));
  _note('opened "${book.title}" split=$split pageShape=$pageShape active=$active lines=${loaded().content.length}');
  return tab;
}

/// Real tap on the main text column at the given fraction of its height.
Future<void> _tapMain(WidgetTester tester, TextBookTab tab, double yFrac) async {
  final cv = find.byType(CombinedView);
  Rect r;
  if (cv.evaluate().isNotEmpty) {
    r = tester.getRect(cv.first);
  } else {
    final size = await windowManager.getSize();
    r = Rect.fromLTWH(0, 120, size.width, size.height - 160);
  }
  final p = Offset(r.left + r.width * 0.5, r.top + r.height * yFrac);
  _note('  tap at $p (main rect $r)');
  await tester.tapAt(p);
  await _pumpFor(tester, const Duration(milliseconds: 800));
}

Future<void> _scenario(WidgetTester tester, TextBookTab tab, String name,
    {int startLine = 5, double yFrac = 0.3, bool fast = false, bool repeat = false,
     String platform = 'linux', List<LogicalKeyboardKey>? keys}) async {
  _note('--- scenario $name');
  final jump = tab.lines.jumpToLine(startLine, alignment: 0);
  await _pumpFor(tester, const Duration(milliseconds: 600));
  await jump;
  await _pumpFor(tester, const Duration(milliseconds: 600));
  await _tapMain(tester, tab, yFrac);
  _note('  after tap: ${_describe(tab)}');
  keys ??= [LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowUp];
  if (fast) {
    for (final k in keys) {
      await _altArrow(tester, k, platform: platform);
      await tester.pump(const Duration(milliseconds: 60));
    }
    await _trace(tester, tab, 'fast x${keys.length}');
  } else {
    for (final k in keys) {
      await _altArrow(tester, k, platform: platform, repeat: repeat);
      await _trace(tester, tab, 'Alt+${k.keyLabel}${repeat ? ' (held)' : ''}');
    }
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('probe #7261', timeout: Timeout.none, (tester) async {
    Directory(_dir).createSync(recursive: true);
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    Bloc.observer = _Observer(Bloc.observer);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    _note('paths root=${await AppPaths.getDataRootPath()} lib=${await AppPaths.getLibraryPath()}');
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) { await tester.tap(skip.first); await _pumpFor(tester, const Duration(seconds: 2)); }
    for (var i = 0; i < 3; i++) { await tester.sendKeyEvent(LogicalKeyboardKey.escape); await _pumpFor(tester, const Duration(milliseconds: 300)); }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
    final books = library.getAllBooks().whereType<TextBook>().toList();
    TextBook? byTitle(String t) => books.where((b) => b.title == t).firstOrNull;
    final scenarios = (const String.fromEnvironment('SCEN', defaultValue: 'ABCDEFGHIJ')).split('');

    final bereshit = byTitle('בראשית')!;
    const rashi = ['רש"י על בראשית'];
    for (final mode in [
      (n: 'side', split: true, c: rashi, ps: false),
      (n: 'below', split: false, c: rashi, ps: false),
      (n: 'plain', split: false, c: const <String>[], ps: false),
      (n: 'pageShape', split: false, c: rashi, ps: true),
    ]) {
      if (!scenarios.contains(mode.n[0].toUpperCase()) && !scenarios.contains('A')) continue;
      final tab = await _open(tester, tabs, bereshit, split: mode.split, commentators: mode.c, pageShape: mode.ps);
      if (tab == null) continue;
      for (var r = 0; r < (mode.n == 'below' ? 4 : 1); r++) {
        await _scenario(tester, tab, '${mode.n} slow r$r', startLine: 5 + r * 7);
      }
      await _scenario(tester, tab, '${mode.n} fast-double', fast: true,
          keys: [LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowDown]);
      await _scenario(tester, tab, '${mode.n} held', repeat: true, keys: [LogicalKeyboardKey.arrowDown]);
      await _scenario(tester, tab, '${mode.n} windows-keydata', platform: 'windows',
          keys: [LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowUp]);
      // across a chapter heading: Bereshit 1:31 is the last verse before "פרק ב".
      final content = (tab.bloc.state as TextBookLoaded).content;
      final ch2 = content.indexWhere((l) => l.contains('פרק ב'));
      _note('  chapter-2 heading line=$ch2');
      if (ch2 > 3) {
        await _scenario(tester, tab, '${mode.n} cross-heading', startLine: ch2 - 3, yFrac: 0.15,
            keys: [LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowDown,
                   LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.arrowUp]);
      }
      if (!mode.ps) {
        tab.bloc.add(const ToggleContinuousReadingMode(true));
        await _pumpFor(tester, const Duration(seconds: 2));
        await _scenario(tester, tab, '${mode.n} continuous');
        tab.bloc.add(const ToggleContinuousReadingMode(false));
        await _pumpFor(tester, const Duration(seconds: 2));
      }
    }
    // long paragraphs: a book whose segments are longer than the viewport.
    for (final t in [if (scenarios.contains('L')) ...['מיקרופדיה תלמודית', 'משנה תורה, הלכות שבת']]) {
      final b = byTitle(t);
      if (b == null) { _note('missing $t'); continue; }
      for (final split in [true, false]) {
        final tab = await _open(tester, tabs, b, split: split, commentators: const []);
        if (tab == null) continue;
        final content = (tab.bloc.state as TextBookLoaded).content;
        var longest = 0;
        for (var i = 1; i < content.length && i < 400; i++) {
          if (content[i].length > content[longest].length) longest = i;
        }
        _note('  longest line in first 400: $longest len=${content[longest].length}');
        await _scenario(tester, tab, '$t split=$split long', startLine: longest, yFrac: 0.2,
            keys: [LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.arrowUp, LogicalKeyboardKey.arrowUp]);
      }
    }
    _note('finished');
  });
}
```
