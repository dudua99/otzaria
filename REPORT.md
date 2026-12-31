DONE

# #8467 grip round 5 real-app shots
- Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libs, library v44-20261218123905, Xvfb + openbox, LANG=he_IL.UTF-8, window 1280x800, x2 via GDK_SCALE=2
- BEFORE = d4312943b, AFTER = 6584a7626; PNGs qa-shots/8467-grip-real5 @ 478f31ad5

## measurements
before_x1_light_list.png: dpr=1.0 rowbg_end=1199 ink_px=[1204,1211] obstacle_px=1215 (211, 196, 180) | outer_clean=3.92 dots=8.00 inner_clean=4.92 (logical; physical 3.9/8/4.9)
before_x1_dark_list.png: dpr=1.0 rowbg_end=1199 ink_px=[1204,1211] obstacle_px=1215 (79, 69, 57) | outer_clean=3.92 dots=8.00 inner_clean=4.91 (logical; physical 3.9/8/4.9)
before_x1_light_hover.png: dpr=1.0 rowbg_end=1199 ink_px=[1204,1211] obstacle_px=1215 (211, 196, 180) | outer_clean=3.93 dots=8.00 inner_clean=4.92 (logical; physical 3.9/8/4.9)
before_x1_dark_hover.png: dpr=1.0 rowbg_end=1199 ink_px=[1204,1211] obstacle_px=1215 (79, 69, 57) | outer_clean=3.91 dots=8.00 inner_clean=4.90 (logical; physical 3.9/8/4.9)
before_x1_light_docked.png: dpr=1.0 rowbg_end=1188 ink_px=[1193,1200] obstacle_px=1205 (211, 196, 180) | outer_clean=4.92 dots=8.00 inner_clean=4.92 (logical; physical 4.9/8/4.9)
before_x1_light_long.png: dpr=1.0 rowbg_end=1187 ink_px=[1192,1199] obstacle_px=1206 (136, 125, 113) | outer_clean=6.92 dots=8.00 inner_clean=4.92 (logical; physical 6.9/8/4.9)
before_x2_light_list.png: dpr=2.0 rowbg_end=2399 ink_px=[2410,2421] obstacle_px=2430 (211, 196, 180) | outer_clean=4.32 dots=6.00 inner_clean=5.32 (logical; physical 8.6/12/10.6)
before_x2_dark_list.png: dpr=2.0 rowbg_end=2399 ink_px=[2410,2421] obstacle_px=2430 (79, 69, 57) | outer_clean=4.34 dots=6.00 inner_clean=5.34 (logical; physical 8.7/12/10.7)
before_x2_light_hover.png: dpr=2.0 rowbg_end=2399 ink_px=[2410,2421] obstacle_px=2430 (211, 196, 180) | outer_clean=4.31 dots=6.00 inner_clean=5.31 (logical; physical 8.6/12/10.6)
before_x2_dark_hover.png: dpr=2.0 rowbg_end=2399 ink_px=[2410,2421] obstacle_px=2430 (79, 69, 57) | outer_clean=4.32 dots=6.00 inner_clean=5.32 (logical; physical 8.6/12/10.6)
before_x2_light_docked.png: dpr=2.0 rowbg_end=2377 ink_px=[2387,2400] obstacle_px=2410 (211, 196, 180) | outer_clean=4.91 dots=7.00 inner_clean=4.89 (logical; physical 9.8/14/9.8)
before_x2_light_long.png: dpr=2.0 rowbg_end=2375 ink_px=[2386,2397] obstacle_px=2412 (136, 125, 113) | outer_clean=7.32 dots=6.00 inner_clean=5.32 (logical; physical 14.6/12/10.6)
after_x1_light_list.png: dpr=1.0 rowbg_end=1196 ink_px=[1202,1209] obstacle_px=1215 (211, 196, 180) | outer_clean=5.92 dots=8.00 inner_clean=5.92 (logical; physical 5.9/8/5.9)
after_x1_dark_list.png: dpr=1.0 rowbg_end=1196 ink_px=[1202,1209] obstacle_px=1215 (79, 69, 57) | outer_clean=5.92 dots=8.00 inner_clean=5.91 (logical; physical 5.9/8/5.9)
after_x1_light_hover.png: dpr=1.0 rowbg_end=1196 ink_px=[1202,1209] obstacle_px=1215 (211, 196, 180) | outer_clean=5.93 dots=8.00 inner_clean=5.92 (logical; physical 5.9/8/5.9)
after_x1_dark_hover.png: dpr=1.0 rowbg_end=1196 ink_px=[1202,1209] obstacle_px=1215 (79, 69, 57) | outer_clean=5.91 dots=8.00 inner_clean=5.90 (logical; physical 5.9/8/5.9)
after_x1_light_docked.png: dpr=1.0 rowbg_end=1186 ink_px=[1192,1199] obstacle_px=1205 (211, 196, 180) | outer_clean=5.92 dots=8.00 inner_clean=5.92 (logical; physical 5.9/8/5.9)
after_x1_light_long.png: dpr=1.0 rowbg_end=1184 ink_px=[1190,1197] obstacle_px=1206 (136, 125, 113) | outer_clean=8.92 dots=8.00 inner_clean=5.92 (logical; physical 8.9/8/5.9)
after_x2_light_list.png: dpr=2.0 rowbg_end=2393 ink_px=[2406,2417] obstacle_px=2430 (211, 196, 180) | outer_clean=6.32 dots=6.00 inner_clean=6.32 (logical; physical 12.6/12/12.6)
after_x2_dark_list.png: dpr=2.0 rowbg_end=2393 ink_px=[2406,2417] obstacle_px=2430 (79, 69, 57) | outer_clean=6.34 dots=6.00 inner_clean=6.34 (logical; physical 12.7/12/12.7)
after_x2_light_hover.png: dpr=2.0 rowbg_end=2393 ink_px=[2406,2417] obstacle_px=2430 (211, 196, 180) | outer_clean=6.31 dots=6.00 inner_clean=6.31 (logical; physical 12.6/12/12.6)
after_x2_dark_hover.png: dpr=2.0 rowbg_end=2393 ink_px=[2406,2417] obstacle_px=2430 (79, 69, 57) | outer_clean=6.32 dots=6.00 inner_clean=6.32 (logical; physical 12.6/12/12.6)
after_x2_light_docked.png: dpr=2.0 rowbg_end=2373 ink_px=[2385,2398] obstacle_px=2410 (211, 196, 180) | outer_clean=5.91 dots=7.00 inner_clean=5.89 (logical; physical 11.8/14/11.8)
after_x2_light_long.png: dpr=2.0 rowbg_end=2369 ink_px=[2382,2393] obstacle_px=2412 (136, 125, 113) | outer_clean=9.32 dots=6.00 inner_clean=6.32 (logical; physical 18.6/12/12.6)

## off-screen
dpr=1.0 gutter=16.0 ink_phys=[288,295] rowBgEnd=284.0 lineInner=299.0 outer_clean=3.92 inner_clean=4.92 (physical 3.92/4.92)
dpr=1.25 gutter=16.0 ink_phys=[361,368] rowBgEnd=355.0 lineInner=373.75 outer_clean=3.92 inner_clean=4.89 (physical 4.90/6.11)
dpr=1.5 gutter=16.0 ink_phys=[433,442] rowBgEnd=426.0 lineInner=448.5 outer_clean=3.99 inner_clean=4.96 (physical 5.98/7.45)
dpr=2.0 gutter=16.0 ink_phys=[577,590] rowBgEnd=568.0 lineInner=598.0 outer_clean=3.91 inner_clean=4.89 (physical 7.81/9.79)
dpr=1.0 gutter=19.0 ink_phys=[286,293] rowBgEnd=281.0 lineInner=299.0 outer_clean=5.92 inner_clean=5.92 (physical 5.92/5.92)
dpr=1.25 gutter=19.0 ink_phys=[358,366] rowBgEnd=351.25 lineInner=373.75 outer_clean=5.97 inner_clean=5.95 (physical 7.46/7.44)
dpr=1.5 gutter=19.0 ink_phys=[430,439] rowBgEnd=421.5 lineInner=448.5 outer_clean=5.99 inner_clean=5.96 (physical 8.98/8.95)
dpr=2.0 gutter=19.0 ink_phys=[573,586] rowBgEnd=562.0 lineInner=598.0 outer_clean=5.91 inner_clean=5.89 (physical 11.81/11.79)

## [SHOTS] before_x1
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
light geom: dpr=1.0 dotsBox=Rect.fromLTRB(1200.0, 141.5, 1216.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) handles=4 docked=false
state light_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_list window=1280x800
state light_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_hover window=1280x800
state light_dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_dragging window=1280x800
after drag workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
dark geom: dpr=1.0 dotsBox=Rect.fromLTRB(1200.0, 141.5, 1216.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) handles=4 docked=false
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready dark_hover window=1280x800
docked geom: dpr=1.0 dotsBox=Rect.fromLTRB(1189.0, 142.0, 1205.0, 158.0) row=Rect.fromLTRB(873.0, 128.0, 1189.0, 172.0) handles=4 docked=true
state light_docked rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_docked window=1280x800
long geom: dpr=1.0 dotsBox=Rect.fromLTRB(1188.0, 141.5, 1204.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1188.0, 171.5) handles=12 docked=false
state light_long rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק, נושא 1, ריק, נושא 2, ריק, נושא 3, ריק, נושא 4, ריק, נושא 5, ריק, נושא 6, ריק, נושא 7, ריק, נושא 8, ריק]
ready light_long window=1280x800
finished

## [SHOTS] after_x1
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
light geom: dpr=1.0 dotsBox=Rect.fromLTRB(1198.0, 141.5, 1214.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1197.0, 171.5) handles=4 docked=false
state light_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_list window=1280x800
state light_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_hover window=1280x800
state light_dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_dragging window=1280x800
after drag workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
dark geom: dpr=1.0 dotsBox=Rect.fromLTRB(1198.0, 141.5, 1214.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1197.0, 171.5) handles=4 docked=false
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready dark_hover window=1280x800
docked geom: dpr=1.0 dotsBox=Rect.fromLTRB(1188.0, 142.0, 1204.0, 158.0) row=Rect.fromLTRB(873.0, 128.0, 1187.0, 172.0) handles=4 docked=true
state light_docked rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_docked window=1280x800
long geom: dpr=1.0 dotsBox=Rect.fromLTRB(1186.0, 141.5, 1202.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1185.0, 171.5) handles=12 docked=false
state light_long rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק, נושא 1, ריק, נושא 2, ריק, נושא 3, ריק, נושא 4, ריק, נושא 5, ריק, נושא 6, ריק, נושא 7, ריק, נושא 8, ריק]
ready light_long window=1280x800
finished

## [SHOTS] before_x2
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
light geom: dpr=2.0 dotsBox=Rect.fromLTRB(1200.0, 141.5, 1216.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) handles=4 docked=false
state light_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_list window=1280x800
state light_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_hover window=1280x800
state light_dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_dragging window=1280x800
after drag workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
dark geom: dpr=2.0 dotsBox=Rect.fromLTRB(1200.0, 141.5, 1216.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) handles=4 docked=false
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready dark_hover window=1280x800
docked geom: dpr=2.0 dotsBox=Rect.fromLTRB(1189.0, 142.0, 1205.0, 158.0) row=Rect.fromLTRB(873.0, 128.0, 1189.0, 172.0) handles=4 docked=true
state light_docked rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_docked window=1280x800
long geom: dpr=2.0 dotsBox=Rect.fromLTRB(1188.0, 141.5, 1204.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1188.0, 171.5) handles=12 docked=false
state light_long rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק, נושא 1, ריק, נושא 2, ריק, נושא 3, ריק, נושא 4, ריק, נושא 5, ריק, נושא 6, ריק, נושא 7, ריק, נושא 8, ריק]
ready light_long window=1280x800
finished

## [SHOTS] after_x2
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
light geom: dpr=2.0 dotsBox=Rect.fromLTRB(1198.0, 141.5, 1214.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1197.0, 171.5) handles=4 docked=false
state light_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_list window=1280x800
state light_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_hover window=1280x800
state light_dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_dragging window=1280x800
after drag workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
dark geom: dpr=2.0 dotsBox=Rect.fromLTRB(1198.0, 141.5, 1214.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1197.0, 171.5) handles=4 docked=false
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready dark_hover window=1280x800
docked geom: dpr=2.0 dotsBox=Rect.fromLTRB(1188.0, 142.0, 1204.0, 158.0) row=Rect.fromLTRB(873.0, 128.0, 1187.0, 172.0) handles=4 docked=true
state light_docked rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 moveUp=0 moveDown=0
ready light_docked window=1280x800
long geom: dpr=2.0 dotsBox=Rect.fromLTRB(1186.0, 141.5, 1202.0, 157.5) row=Rect.fromLTRB(840.0, 127.5, 1185.0, 171.5) handles=12 docked=false
state light_long rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק, נושא 1, ריק, נושא 2, ריק, נושא 3, ריק, נושא 4, ריק, נושא 5, ריק, נושא 6, ריק, נושא 7, ריק, נושא 8, ריק]
ready light_long window=1280x800
finished
