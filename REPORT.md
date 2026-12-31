DONE

# grip8467d real-app shots + measurements
- Ubuntu 24.04 native, Flutter 3.50.1, rustc 1.100.1 (20ddd0171 2026-11-25), clang-14, WPE SDK 2.48.7 (sha256 ok) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 (6.2 ABI), library v44-20261218123905 (parts + whole sha256 = manifest), Xvfb + openbox, LANG he_IL.UTF-8, window 1280x800, GDK_SCALE=2 (2560x1600) and 1 (1280x800). keyAutoUpdateIndex=false; user_state.db removed before each run.
- BEFORE x1 = b539fbd6a lib; AFTER = d4312943b tree (runs at wip 4ae1113cf, identical tree). BEFORE x2 = round-3 PNGs of qa-shots/8467-grip-real3 (same harness/window, v44).
- PNGs: qa-shots/8467-grip-real4 @ 74f55f26c (first push 5bfdd63a4 was before the footer fix; superseded).

## dot measurement (max contrast vs panel bg / pixels per dot, six dots)
```
after_x2_list.png bg (243, 230, 218) dots(maxContrast/pixels>1.2): 3.67/14px 3.67/14px 3.67/16px 3.67/16px 3.67/16px 3.67/16px
after_x2_dark_list.png bg (47, 41, 33) dots(maxContrast/pixels>1.2): 4.56/18px 4.56/18px 4.56/16px 4.56/17px 4.56/16px 4.56/16px
after_x1_list.png bg (243, 230, 218) dots(maxContrast/pixels>1.2): 3.06/4px 3.09/4px 3.43/4px 3.46/4px 3.46/4px 3.50/4px
after_x1_dark_list.png bg (47, 41, 33) dots(maxContrast/pixels>1.2): 4.00/4px 4.04/4px 4.34/5px 4.39/5px 4.39/5px 4.44/5px
after_x2_hover.png bg (243, 230, 218) dots(maxContrast/pixels>1.2): 7.64/16px 7.64/17px 7.64/16px 7.64/16px 7.64/16px 7.64/16px
before_x1_list.png bg (243, 230, 218) dots(maxContrast/pixels>1.2): 1.39/14px 1.36/4px 1.39/13px 1.38/3px 1.39/13px 1.38/3px
round3 after_list.png bg (243, 230, 218) dots(maxContrast/pixels>1.2): 1.39/24px 1.39/12px 1.39/25px 1.39/13px 1.39/25px 1.39/13px
```
Pixel scan, after_x2_list row 1: row bg ends 1200.0, ink 1204.5-1206.0 and 1209.5-1211.0, panel border line (outlineVariant 211,196,180) at 1215.0-1216.0, shadow beyond.

## log after_x2
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handles=4
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1200.0, 141.5, 1216.0, 157.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) title=Rect.fromLTRB(1067.2, 131.5, 1156.0, 151.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי iconBox=Rect.fromLTRB(1200.0, 185.5, 1216.0, 201.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 171.5, 1200.0, 215.5) title=Rect.fromLTRB(1095.7, 175.5, 1156.0, 195.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא iconBox=Rect.fromLTRB(1200.0, 229.5, 1216.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1200.0, 259.5) title=Rect.fromLTRB(1085.4, 219.5, 1156.0, 239.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת iconBox=Rect.fromLTRB(1200.0, 273.5, 1216.0, 289.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 259.5, 1200.0, 303.5) title=Rect.fromLTRB(1084.9, 263.5, 1156.0, 283.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
state list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready list window=1280x800
handle שיעור גמרא iconBox=Rect.fromLTRB(1200.0, 229.5, 1216.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1200.0, 259.5) title=Rect.fromLTRB(1085.4, 219.5, 1156.0, 239.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
state hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready hover window=1280x800
feedback copies of name=2
state dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dragging window=1280x800
after drag back workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1200.0, 141.5, 1216.0, 157.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) title=Rect.fromLTRB(1067.2, 131.5, 1156.0, 151.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי iconBox=Rect.fromLTRB(1200.0, 185.5, 1216.0, 201.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 171.5, 1200.0, 215.5) title=Rect.fromLTRB(1095.7, 175.5, 1156.0, 195.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא iconBox=Rect.fromLTRB(1200.0, 229.5, 1216.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1200.0, 259.5) title=Rect.fromLTRB(1085.4, 219.5, 1156.0, 239.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת iconBox=Rect.fromLTRB(1200.0, 273.5, 1216.0, 289.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 259.5, 1200.0, 303.5) title=Rect.fromLTRB(1084.9, 263.5, 1156.0, 283.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
handle שיעור גמרא iconBox=Rect.fromLTRB(1200.0, 229.5, 1216.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1200.0, 259.5) title=Rect.fromLTRB(1085.4, 219.5, 1156.0, 239.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready dark_hover window=1280x800
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1200.0, 141.5, 1216.0, 157.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) title=Rect.fromLTRB(1067.2, 131.5, 1156.0, 151.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
state selected_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready selected_hover window=1280x800
search handles=0 rowBefore=Rect.fromLTRB(840.0, 215.5, 1200.0, 259.5) rowAfter=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) same=false
state search rows=[שיעור גמרא, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready search window=1280x800
docked isPinned=true isDocked=true list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0)
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1189.0, 142.0, 1205.0, 158.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 128.0, 1189.0, 172.0) title=Rect.fromLTRB(1056.2, 132.0, 1145.0, 152.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי iconBox=Rect.fromLTRB(1189.0, 186.0, 1205.0, 202.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 172.0, 1189.0, 216.0) title=Rect.fromLTRB(1084.7, 176.0, 1145.0, 196.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא iconBox=Rect.fromLTRB(1189.0, 230.0, 1205.0, 246.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 216.0, 1189.0, 260.0) title=Rect.fromLTRB(1074.4, 220.0, 1145.0, 240.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת iconBox=Rect.fromLTRB(1189.0, 274.0, 1205.0, 290.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 260.0, 1189.0, 304.0) title=Rect.fromLTRB(1073.9, 264.0, 1145.0, 284.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
state docked rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready docked window=1280x800
long count=20 list=Rect.fromLTRB(832.0, 119.5, 1204.0, 623.5) track=Rect.fromLTRB(1204.0, 119.5, 1216.0, 623.5)
handle לימוד יומי iconBox=Rect.fromLTRB(1188.0, 185.5, 1204.0, 201.5) list=Rect.fromLTRB(832.0, 119.5, 1204.0, 623.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 171.5, 1188.0, 215.5) title=Rect.fromLTRB(1083.7, 175.5, 1144.0, 195.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
state long rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק, נושא 1, ריק, נושא 2, ריק, נושא 3, ריק, נושא 4, ריק, נושא 5, ריק, נושא 6, ריק, נושא 7, ריק, נושא 8, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready long window=1280x800
finished
```
```
19:01:45 watching /tmp/w/shots_after_x2
19:02:41 captured list wid=8388611 size=2560x1600
19:02:46 captured hover wid=8388611 size=2560x1600
19:02:51 captured dragging wid=8388611 size=2560x1600
19:02:59 captured dark_list wid=8388611 size=2560x1600
19:03:04 captured dark_hover wid=8388611 size=2560x1600
19:03:12 captured selected_hover wid=8388611 size=2560x1600
19:03:16 captured search wid=8388611 size=2560x1600
19:03:25 captured docked wid=8388611 size=2560x1600
19:03:38 captured long wid=8388611 size=2560x1600
19:03:39 finished
```
## log after_x1
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handles=4
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1200.0, 141.5, 1216.0, 157.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) title=Rect.fromLTRB(1067.2, 131.5, 1156.0, 151.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי iconBox=Rect.fromLTRB(1200.0, 185.5, 1216.0, 201.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 171.5, 1200.0, 215.5) title=Rect.fromLTRB(1095.7, 175.5, 1156.0, 195.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא iconBox=Rect.fromLTRB(1200.0, 229.5, 1216.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1200.0, 259.5) title=Rect.fromLTRB(1085.4, 219.5, 1156.0, 239.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת iconBox=Rect.fromLTRB(1200.0, 273.5, 1216.0, 289.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 259.5, 1200.0, 303.5) title=Rect.fromLTRB(1084.9, 263.5, 1156.0, 283.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
state list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready list window=1280x800
handle שיעור גמרא iconBox=Rect.fromLTRB(1200.0, 229.5, 1216.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1200.0, 259.5) title=Rect.fromLTRB(1085.4, 219.5, 1156.0, 239.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
state hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready hover window=1280x800
feedback copies of name=2
state dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dragging window=1280x800
after drag back workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1200.0, 141.5, 1216.0, 157.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) title=Rect.fromLTRB(1067.2, 131.5, 1156.0, 151.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי iconBox=Rect.fromLTRB(1200.0, 185.5, 1216.0, 201.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 171.5, 1200.0, 215.5) title=Rect.fromLTRB(1095.7, 175.5, 1156.0, 195.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא iconBox=Rect.fromLTRB(1200.0, 229.5, 1216.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1200.0, 259.5) title=Rect.fromLTRB(1085.4, 219.5, 1156.0, 239.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת iconBox=Rect.fromLTRB(1200.0, 273.5, 1216.0, 289.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 259.5, 1200.0, 303.5) title=Rect.fromLTRB(1084.9, 263.5, 1156.0, 283.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
handle שיעור גמרא iconBox=Rect.fromLTRB(1200.0, 229.5, 1216.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1200.0, 259.5) title=Rect.fromLTRB(1085.4, 219.5, 1156.0, 239.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready dark_hover window=1280x800
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1200.0, 141.5, 1216.0, 157.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) title=Rect.fromLTRB(1067.2, 131.5, 1156.0, 151.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
state selected_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready selected_hover window=1280x800
search handles=0 rowBefore=Rect.fromLTRB(840.0, 215.5, 1200.0, 259.5) rowAfter=Rect.fromLTRB(840.0, 127.5, 1200.0, 171.5) same=false
state search rows=[שיעור גמרא, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready search window=1280x800
docked isPinned=true isDocked=true list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0)
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1189.0, 142.0, 1205.0, 158.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 128.0, 1189.0, 172.0) title=Rect.fromLTRB(1056.2, 132.0, 1145.0, 152.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי iconBox=Rect.fromLTRB(1189.0, 186.0, 1205.0, 202.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 172.0, 1189.0, 216.0) title=Rect.fromLTRB(1084.7, 176.0, 1145.0, 196.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא iconBox=Rect.fromLTRB(1189.0, 230.0, 1205.0, 246.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 216.0, 1189.0, 260.0) title=Rect.fromLTRB(1074.4, 220.0, 1145.0, 240.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת iconBox=Rect.fromLTRB(1189.0, 274.0, 1205.0, 290.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 260.0, 1189.0, 304.0) title=Rect.fromLTRB(1073.9, 264.0, 1145.0, 284.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
state docked rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready docked window=1280x800
long count=20 list=Rect.fromLTRB(832.0, 119.5, 1204.0, 623.5) track=Rect.fromLTRB(1204.0, 119.5, 1216.0, 623.5)
handle לימוד יומי iconBox=Rect.fromLTRB(1188.0, 185.5, 1204.0, 201.5) list=Rect.fromLTRB(832.0, 119.5, 1204.0, 623.5) edgeToInk=4.67 inkToRowBg=4.67 rowFromListEdge=16.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 171.5, 1188.0, 215.5) title=Rect.fromLTRB(1083.7, 175.5, 1144.0, 195.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
state long rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק, נושא 1, ריק, נושא 2, ריק, נושא 3, ריק, נושא 4, ריק, נושא 5, ריק, נושא 6, ריק, נושא 7, ריק, נושא 8, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready long window=1280x800
finished
```
```
19:03:44 watching /tmp/w/shots_after_x1
19:04:37 captured list wid=8388611 size=1280x800
19:04:42 captured hover wid=8388611 size=1280x800
19:04:46 captured dragging wid=8388611 size=1280x800
19:04:55 captured dark_list wid=8388611 size=1280x800
19:04:59 captured dark_hover wid=8388611 size=1280x800
19:05:06 captured selected_hover wid=8388611 size=1280x800
19:05:10 captured search wid=8388611 size=1280x800
19:05:18 captured docked wid=8388611 size=1280x800
19:05:31 captured long wid=8388611 size=1280x800
19:05:32 finished
```
## log before_x1
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handles=4
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1204.0, 141.5, 1220.0, 157.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 127.5, 1208.0, 171.5) title=Rect.fromLTRB(1075.2, 131.5, 1164.0, 151.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי iconBox=Rect.fromLTRB(1204.0, 185.5, 1220.0, 201.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 171.5, 1208.0, 215.5) title=Rect.fromLTRB(1103.7, 175.5, 1164.0, 195.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא iconBox=Rect.fromLTRB(1204.0, 229.5, 1220.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת iconBox=Rect.fromLTRB(1204.0, 273.5, 1220.0, 289.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 259.5, 1208.0, 303.5) title=Rect.fromLTRB(1092.9, 263.5, 1164.0, 283.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready list window=1280x800
handle שיעור גמרא iconBox=Rect.fromLTRB(1204.0, 229.5, 1220.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
state hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready hover window=1280x800
feedback copies of name=2
state dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dragging window=1280x800
after drag back workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1204.0, 141.5, 1220.0, 157.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 127.5, 1208.0, 171.5) title=Rect.fromLTRB(1075.2, 131.5, 1164.0, 151.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי iconBox=Rect.fromLTRB(1204.0, 185.5, 1220.0, 201.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 171.5, 1208.0, 215.5) title=Rect.fromLTRB(1103.7, 175.5, 1164.0, 195.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא iconBox=Rect.fromLTRB(1204.0, 229.5, 1220.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת iconBox=Rect.fromLTRB(1204.0, 273.5, 1220.0, 289.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 259.5, 1208.0, 303.5) title=Rect.fromLTRB(1092.9, 263.5, 1164.0, 283.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
handle שיעור גמרא iconBox=Rect.fromLTRB(1204.0, 229.5, 1220.0, 245.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready dark_hover window=1280x800
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1204.0, 141.5, 1220.0, 157.5) list=Rect.fromLTRB(832.0, 119.5, 1216.0, 311.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 127.5, 1208.0, 171.5) title=Rect.fromLTRB(1075.2, 131.5, 1164.0, 151.5) color=Color(alpha: 1.0000, red: 0.3373, green: 0.2667, blue: 0.1647, colorSpace: ColorSpace.sRGB) size=16.0
state selected_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready selected_hover window=1280x800
search handles=0 rowBefore=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) rowAfter=Rect.fromLTRB(840.0, 127.5, 1208.0, 171.5) same=false
state search rows=[שיעור גמרא, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready search window=1280x800
docked isPinned=true isDocked=true list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0)
handle שולחן עבודה 1 iconBox=Rect.fromLTRB(1193.0, 142.0, 1209.0, 158.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 128.0, 1197.0, 172.0) title=Rect.fromLTRB(1064.2, 132.0, 1153.0, 152.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי iconBox=Rect.fromLTRB(1193.0, 186.0, 1209.0, 202.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 172.0, 1197.0, 216.0) title=Rect.fromLTRB(1092.7, 176.0, 1153.0, 196.0) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא iconBox=Rect.fromLTRB(1193.0, 230.0, 1209.0, 246.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 216.0, 1197.0, 260.0) title=Rect.fromLTRB(1082.4, 220.0, 1153.0, 240.0) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת iconBox=Rect.fromLTRB(1193.0, 274.0, 1209.0, 290.0) list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(873.0, 260.0, 1197.0, 304.0) title=Rect.fromLTRB(1081.9, 264.0, 1153.0, 284.0) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state docked rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready docked window=1280x800
long count=20 list=Rect.fromLTRB(832.0, 119.5, 1204.0, 623.5) track=Rect.fromLTRB(1204.0, 119.5, 1216.0, 623.5)
handle לימוד יומי iconBox=Rect.fromLTRB(1192.0, 185.5, 1208.0, 201.5) list=Rect.fromLTRB(832.0, 119.5, 1204.0, 623.5) edgeToInk=0.67 inkToRowBg=0.67 rowFromListEdge=8.0 rowEndGap=8.0 row=Rect.fromLTRB(840.0, 171.5, 1196.0, 215.5) title=Rect.fromLTRB(1091.7, 175.5, 1152.0, 195.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state long rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק, נושא 1, ריק, נושא 2, ריק, נושא 3, ריק, נושא 4, ריק, נושא 5, ריק, נושא 6, ריק, נושא 7, ריק, נושא 8, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready long window=1280x800
finished
```
```
18:48:49 watching /tmp/w/shots_before_x1
18:50:33 captured list wid=8388611 size=1280x800
18:50:37 captured hover wid=8388611 size=1280x800
18:50:42 captured dragging wid=8388611 size=1280x800
18:50:50 captured dark_list wid=8388611 size=1280x800
18:50:55 captured dark_hover wid=8388611 size=1280x800
18:51:02 captured selected_hover wid=8388611 size=1280x800
18:51:06 captured search wid=8388611 size=1280x800
18:51:14 captured docked wid=8388611 size=1280x800
18:51:27 captured long wid=8388611 size=1280x800
18:51:28 finished
```
## harness integration_test/shots_8467d_test.dart (never committed)
```dart
// Local-only helper for the #8467 round-4 screenshots (never committed).
// Run: flutter test integration_test/shots_8467d_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=before|after

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/title_bar_flyout/title_bar_flyout_controller.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/lists/compact_list_row.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:otzaria/workspaces/view/workspaces_view.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

List<String> _texts() => [
  for (final e in find.byType(Text).evaluate())
    if ((e.widget as Text).data case final d? when d.isNotEmpty) d,
];

void _logState(String label) {
  final t = _texts();
  final busy = t.where((s) => s.contains('אינדוקס')).toList();
  final rows = [
    for (final e in find
        .descendant(of: find.byType(CompactListRow), matching: find.byType(Text))
        .evaluate())
      (e.widget as Text).data,
  ];
  _note(
    '$label rows=$rows indexingTexts=$busy '
    'progress=${find.byType(LinearProgressIndicator).evaluate().length + find.byType(CircularProgressIndicator).evaluate().length} '
    'renameInMenu=${find.text('שנה שם').evaluate().length} '
    'tooltip=${find.text('גרור ושחרר לשינוי סדר').evaluate().length} '
    'moveUp=${find.text('הזז למעלה').evaluate().length} moveDown=${find.text('הזז למטה').evaluate().length}',
  );
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  final size = await windowManager.getSize();
  _logState('state $name');
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

Finder _row(String name) => find.descendant(
  of: find.byType(CompactListRow),
  matching: find.text(name),
);

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('workspaces drag order (#8467) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    final bar = tester.element(find.byType(CustomTitleBar).first);
    final workspaces = bar.read<WorkspaceBloc>();
    _note('nav texts: ${_texts().where((s) => RegExp(r'ספרי|חיפוש|כלים|הגדרות').hasMatch(s) && s.length < 12).toSet()}');
    if (_phase == 'restart') {
      await _waitUntil(tester, () => workspaces.state.workspaces.length >= 4);
      _note('after restart workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()}');
      TitleBarFlyoutController.of(bar).open(TitleBarFlyout.workspaces);
      await _waitUntil(tester, () => find.byType(WorkspacesView).evaluate().isNotEmpty);
      await _shot(tester, 'list');
      _note('finished');
      File('$_dir/finished.txt').writeAsStringSync('ok');
      return;
    }
    // Same names in both phases; the first run creates them, later runs reuse them.
    const names = ['לימוד יומי', 'שיעור גמרא', 'הכנה לשבת'];
    for (final name in names) {
      if (workspaces.state.workspaces.any((w) => w.name == name)) continue;
      workspaces.add(AddWorkspace(name: name, tabs: const [], currentTabIndex: 0));
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    _note('workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()}');
    final settings = bar.read<SettingsBloc>();
    settings.add(const UpdateFollowSystemTheme(false));
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));
    TitleBarFlyoutController.of(bar).open(TitleBarFlyout.workspaces);
    await _waitUntil(tester, () => find.byType(WorkspacesView).evaluate().isNotEmpty);
    await _pumpFor(tester, const Duration(seconds: 2));
    final handle = find.byIcon(FluentIcons.re_order_dots_vertical_24_regular);
    _note('handles=${handle.evaluate().length}');
    Element handleEl(String name) {
      final y = tester.getCenter(_row(name)).dy;
      for (final e in handle.evaluate()) {
        final box = e.renderObject! as RenderBox;
        final c = box.localToGlobal(box.size.center(Offset.zero));
        if ((c.dy - y).abs() < 20) return e;
      }
      throw StateError('no handle for $name');
    }
    Offset handleOf(String name) {
      final box = handleEl(name).renderObject! as RenderBox;
      return box.localToGlobal(box.size.center(Offset.zero));
    }
    Rect listRect() => tester.getRect(find
        .descendant(of: find.byType(WorkspacesView), matching: find.byType(Scrollable))
        .last);
    void logHandle(String name) {
      final rowRect = tester.getRect(find.ancestor(of: _row(name), matching: find.byType(CompactListRow)));
      final icon = handleEl(name).widget as Icon;
      final box = handleEl(name).renderObject! as RenderBox;
      final iconRect = box.localToGlobal(Offset.zero) & box.size;
      final list = listRect();
      // ink of re_order_dots_vertical at 16: x 4.67..11.33 inside the icon box (glyph is not mirrored)
      final inkLeft = iconRect.left + 4.67, inkRight = iconRect.left + 11.33;
      _note('handle $name iconBox=$iconRect list=$list edgeToInk=${(list.right - inkRight).toStringAsFixed(2)} '
          'inkToRowBg=${(inkLeft - rowRect.right).toStringAsFixed(2)} rowFromListEdge=${list.right - rowRect.right} '
          'rowEndGap=${rowRect.left - list.left} row=$rowRect title=${tester.getRect(_row(name))} '
          'color=${icon.color} size=${icon.size}');
    }
    for (final name in ['שולחן עבודה 1', 'לימוד יומי', 'שיעור גמרא', 'הכנה לשבת']) {
      logHandle(name);
    }
    await _shot(tester, 'list');

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: handleOf('שיעור גמרא'));
    await mouse.moveTo(handleOf('שיעור גמרא') + const Offset(1, 0));
    await _pumpFor(tester, const Duration(seconds: 2));
    logHandle('שיעור גמרא');
    await _shot(tester, 'hover');
    await mouse.moveTo(const Offset(5, 790));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await mouse.removePointer();

    // Drag "הכנה לשבת" by its handle over "לימוד יומי" and hold it there.
    final gesture = await tester.startGesture(
      handleOf('הכנה לשבת'),
      kind: PointerDeviceKind.mouse,
    );
    await _pumpFor(tester, const Duration(milliseconds: 200));
    await gesture.moveBy(const Offset(0, -6));
    await _pumpFor(tester, const Duration(milliseconds: 300));
    await gesture.moveTo(tester.getCenter(_row('לימוד יומי')) + const Offset(-40, 0));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    _note('feedback copies of name=${find.text('הכנה לשבת').evaluate().length}');
    await _shot(tester, 'dragging');
    await gesture.moveTo(handleOf('הכנה לשבת'));
    await _pumpFor(tester, const Duration(milliseconds: 300));
    await gesture.up();
    await gesture.moveTo(const Offset(5, 790));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('after drag back workspaces=${workspaces.state.workspaces.map((w) => w.name).toList()}');

    settings.add(const UpdateDarkMode(true));
    await _pumpFor(tester, const Duration(seconds: 3));
    for (final name in ['שולחן עבודה 1', 'לימוד יומי', 'שיעור גמרא', 'הכנה לשבת']) {
      logHandle(name);
    }
    await _shot(tester, 'dark_list');
    await gesture.moveTo(handleOf('שיעור גמרא'));
    await gesture.moveTo(handleOf('שיעור גמרא') + const Offset(1, 0));
    await _pumpFor(tester, const Duration(seconds: 2));
    logHandle('שיעור גמרא');
    await _shot(tester, 'dark_hover');
    await gesture.moveTo(const Offset(5, 790));
    await gesture.removePointer();
    settings.add(const UpdateDarkMode(false));
    await _pumpFor(tester, const Duration(seconds: 2));

    // Hover over the handle of the active (selected) workspace.
    final m2 = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await m2.addPointer(location: handleOf('שולחן עבודה 1'));
    await m2.moveTo(handleOf('שולחן עבודה 1') + const Offset(1, 0));
    await _pumpFor(tester, const Duration(seconds: 2));
    logHandle('שולחן עבודה 1');
    await _shot(tester, 'selected_hover');
    await m2.moveTo(const Offset(5, 790));
    await _pumpFor(tester, const Duration(milliseconds: 500));
    await m2.removePointer();

    // Search: the handles go away, the rows must not move.
    final rowBefore = tester.getRect(find.ancestor(of: _row('שיעור גמרא'), matching: find.byType(CompactListRow)));
    final field = find.descendant(of: find.byType(WorkspacesView), matching: find.byType(EditableText)).first;
    await tester.enterText(field, 'שי');
    await _pumpFor(tester, const Duration(seconds: 1));
    final rowAfter = tester.getRect(find.ancestor(of: _row('שיעור גמרא'), matching: find.byType(CompactListRow)));
    _note('search handles=${handle.evaluate().length} rowBefore=$rowBefore rowAfter=$rowAfter same=${rowBefore == rowAfter}');
    await _shot(tester, 'search');
    await tester.enterText(field, '');
    await _pumpFor(tester, const Duration(seconds: 1));

    // Docked panel (pinned column).
    final flyout = TitleBarFlyoutController.of(bar);
    flyout.togglePin();
    await _pumpFor(tester, const Duration(seconds: 2));
    flyout.open(TitleBarFlyout.workspaces);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('docked isPinned=${flyout.isPinned} isDocked=${flyout.isDocked} list=${listRect()}');
    for (final name in ['שולחן עבודה 1', 'לימוד יומי', 'שיעור גמרא', 'הכנה לשבת']) {
      logHandle(name);
    }
    await _shot(tester, 'docked');
    flyout.togglePin();
    await _pumpFor(tester, const Duration(seconds: 1));
    flyout.close();
    await _pumpFor(tester, const Duration(seconds: 1));

    // Long list: the scroll rail.
    for (var i = 1; i <= 16; i++) {
      final name = 'נושא $i';
      if (workspaces.state.workspaces.any((w) => w.name == name)) continue;
      workspaces.add(AddWorkspace(name: name, tabs: const [], currentTabIndex: 0));
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    flyout.open(TitleBarFlyout.workspaces);
    await _waitUntil(tester, () => find.byType(WorkspacesView).evaluate().isNotEmpty);
    await _pumpFor(tester, const Duration(seconds: 2));
    final track = find.byKey(ScrollablePositionedListScrollbar.trackKey);
    _note('long count=${workspaces.state.workspaces.length} list=${listRect()} '
        'track=${track.evaluate().isEmpty ? null : tester.getRect(track)}');
    logHandle('לימוד יומי');
    await _shot(tester, 'long');

    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}

```
## fractional DPR check (own, never committed): test/zz_dpr_scratch_test.dart
```dart
// scratch, never committed: dot completeness at fractional DPR
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/theme/app_theme_data.dart';
import 'package:otzaria/widgets/lists/items_list_view.dart';

void main() {
  setUpAll(() async {
    final f = File('${Platform.environment['HOME']}/.pub-cache/hosted/pub.dev/fluentui_system_icons-1.1.273/lib/fonts/FluentSystemIcons-Regular.ttf');
    final l = FontLoader('packages/fluentui_system_icons/FluentSystemIcons-Regular')
      ..addFont(Future.value(ByteData.view(Uint8List.fromList(f.readAsBytesSync()).buffer)));
    await l.load();
  });
  for (final dark in [false, true]) {
  for (final dpr in [1.0, 1.25, 1.5, 2.0]) {
    testWidgets('dpr $dpr dark $dark', (tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 300));
      final key = GlobalKey();
      final cs = ColorScheme.fromSeed(seedColor: const Color(0xFF8B5E3C), brightness: dark ? Brightness.dark : Brightness.light);
      await tester.pumpWidget(MaterialApp(
        theme: ThemeData(colorScheme: cs),
        home: Directionality(textDirection: TextDirection.rtl, child: Scaffold(
          body: RepaintBoundary(key: key, child: ColoredBox(color: cs.surfaceContainer, child: SizedBox(width: 300, height: 220, child: ItemsListView(
            items: const ['אחד', 'שתיים', 'שלוש'],
            onItemTap: (_, _, _) {},
            onReorder: (_, _) {},
            isSelectedBuilder: (i) => i == 'אחד',
            titleBuilder: (i) => i as String,
            hintText: 'h', emptyText: 'e', notFoundText: 'n',
          ))))))));
      await tester.pump();
      final dots = find.byIcon(FluentIcons.re_order_dots_vertical_24_regular);
      final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final origin = boundary.localToGlobal(Offset.zero);
      final listR = tester.getRect(find.byType(Scrollable).last);
      late ui.Image img; late ByteData data;
      await tester.runAsync(() async {
        img = await boundary.toImage(pixelRatio: dpr);
        data = (await img.toByteData(format: ui.ImageByteFormat.rawRgba))!;
      });
      Color px(int x, int y) { final i = (y * img.width + x) * 4; return Color.fromARGB(data.getUint8(i+3), data.getUint8(i), data.getUint8(i+1), data.getUint8(i+2)); }
      double lum(Color c) => c.computeLuminance();
      final bg = cs.surfaceContainer;
      String report = 'dpr=$dpr dark=$dark bg=${bg.toARGB32().toRadixString(16)} outline contrast=${((lum(cs.outline) > lum(bg) ? lum(cs.outline) : lum(bg)) + .05) / ((lum(cs.outline) > lum(bg) ? lum(bg) : lum(cs.outline)) + .05)}\n';
      const ink = [(9.34,11.33,2.66,4.67),(4.67,6.66,2.66,4.67),(9.34,11.33,7.33,9.34),(4.67,6.66,7.33,9.34),(9.34,11.33,12.0,14.02),(4.67,6.66,12.0,14.02)];
      for (var r = 0; r < 3; r++) {
        final box = tester.getRect(dots.at(r)).shift(-origin);
        final parts = <String>[];
        for (final (x0, x1, y0, y1) in ink) {
          var best = 1.0; var cnt = 0; var sum = 0.0;
          for (var X = ((box.left + x0) * dpr).floor() - 1; X <= ((box.left + x1) * dpr).ceil(); X++) {
            for (var Y = ((box.top + y0) * dpr).floor() - 1; Y <= ((box.top + y1) * dpr).ceil(); Y++) {
              final c = px(X, Y); final a = lum(c), b = lum(bg);
              final cr = ((a > b ? a : b) + .05) / ((a > b ? b : a) + .05);
              if (cr > best) best = cr; if (cr > 1.1) { cnt++; sum += cr - 1; }
            }
          }
          parts.add('${best.toStringAsFixed(2)}/${cnt}px/${sum.toStringAsFixed(1)}');
        }
        // gaps in logical px from list edge and row bg
        final row = tester.getRect(find.text(['אחד','שתיים','שלוש'][r]).first);
        report += ' row$r inkFromEdge=${(listR.right - (box.left + 11.33 + origin.dx)).toStringAsFixed(2)} dots(maxCR/px/area)=${parts.join(' ')}\n';
      }
      // ignore: avoid_print
      print(report);
    });
  }}
}
```
## crops
```bash
# usage: crops.sh <scale> <beforeDir/prefix> <afterPrefix> <outdir>
S=$1; B=$2; A=$3; O=$4; mkdir -p $O
crop() { # file x y w h (logical) -> stdout file
  convert "$1" -crop $(( $4*S ))x$(( $5*S ))+$(( $2*S ))+$(( $3*S )) +repage "$6"; }
pair() { # name x y w h
  local a="${A}_$1.png" b="${B}_$1.png"
  [ -f "$a" ] && [ -f "$b" ] || { echo "skip $1"; return; }
  crop "$a" $2 $3 $4 $5 /tmp/w/ca.png; crop "$b" $2 $3 $4 $5 /tmp/w/cb.png
  convert /tmp/w/ca.png \( -size $(( 16*S ))x$(( $5*S )) xc:white \) /tmp/w/cb.png +append "$O/compare_x${S}_$1.png"
}
pair list 820 105 410 280
pair hover 820 105 410 280
pair dragging 820 105 410 280
pair dark_list 820 105 410 280
pair dark_hover 820 105 410 280
pair docked 850 105 375 280
pair long 820 105 410 330
# zoom of the edge, x4 logical
Z=$(( 4 / S ))
for v in a b; do f=$([ $v = a ] && echo "${A}_list.png" || echo "${B}_list.png"); crop "$f" 1180 125 46 92 /tmp/w/z$v.png; convert /tmp/w/z$v.png -filter point -resize $(( Z*100 ))% /tmp/w/z$v.png; done
convert /tmp/w/za.png \( -size 32x$(( 92*4 )) xc:white \) /tmp/w/zb.png +append "$O/zoom_x${S}_edge.png"
```
