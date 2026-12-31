DONE

# grip8467c real-app shots
- Ubuntu 24.04 native, Flutter 3.50.1, WPE SDK 2.48.7 + lunar libs + libjpeg62, library v44-20261218123905 (sha256 ok), Xvfb 2800x1800 + openbox, LANG he_IL.UTF-8, GDK_SCALE=2, window 1280x800 logical (2560x1600 PNG)
- BEFORE 18e7b412a, AFTER 8ce260c34; databases/user_state.db removed before each phase. First AFTER run (indexing toast, fresh prefs) and a run where user_state.db was not removed are discarded.
- PNGs: qa-shots/8467-grip-real3 @ 6d34267e99c2c6ec4d202db9d87d486ad4e39415

## pixel diff (columns that differ before/after in the row band, logical px)
```
list [(1199.0, 1200.5), (1203.5, 1205.5), (1209.0, 1210.5), (1213.5, 1215.0)]
dark_list [(1199.0, 1200.5), (1203.5, 1205.0), (1209.0, 1210.5), (1213.5, 1215.0)]
docked [(1188.0, 1189.5), (1192.5, 1194.5), (1198.0, 1199.5), (1202.5, 1204.5)]
long [(1187.0, 1188.5), (1191.5, 1193.5), (1197.0, 1198.5), (1201.5, 1203.5)]
hover [(1198.5, 1200.5), (1203.5, 1205.5), (1208.5, 1210.5), (1213.5, 1215.0)]
```
## log before
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handles=4
handle שולחן עבודה 1 center=Offset(1202.0, 149.5) listRight=1216.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 127.5, 1208.0, 171.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1075.2, 131.5, 1164.0, 151.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי center=Offset(1202.0, 193.5) listRight=1216.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 171.5, 1208.0, 215.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1103.7, 175.5, 1164.0, 195.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא center=Offset(1202.0, 237.5) listRight=1216.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת center=Offset(1202.0, 281.5) listRight=1216.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 259.5, 1208.0, 303.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1092.9, 263.5, 1164.0, 283.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready list window=1280x800
handle שיעור גמרא center=Offset(1202.0, 237.5) listRight=1216.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
state hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready hover window=1280x800
feedback copies of name=2
state dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dragging window=1280x800
after drag back workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handle שולחן עבודה 1 center=Offset(1202.0, 149.5) listRight=1216.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 127.5, 1208.0, 171.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1075.2, 131.5, 1164.0, 151.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי center=Offset(1202.0, 193.5) listRight=1216.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 171.5, 1208.0, 215.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1103.7, 175.5, 1164.0, 195.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא center=Offset(1202.0, 237.5) listRight=1216.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת center=Offset(1202.0, 281.5) listRight=1216.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 259.5, 1208.0, 303.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1092.9, 263.5, 1164.0, 283.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
handle שיעור גמרא center=Offset(1202.0, 237.5) listRight=1216.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready dark_hover window=1280x800
docked isPinned=true isDocked=true list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0)
handle שולחן עבודה 1 center=Offset(1191.0, 150.0) listRight=1205.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(873.0, 128.0, 1197.0, 172.0) rowFromListEdge=8.0 title=Rect.fromLTRB(1064.2, 132.0, 1153.0, 152.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי center=Offset(1191.0, 194.0) listRight=1205.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(873.0, 172.0, 1197.0, 216.0) rowFromListEdge=8.0 title=Rect.fromLTRB(1092.7, 176.0, 1153.0, 196.0) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא center=Offset(1191.0, 238.0) listRight=1205.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(873.0, 216.0, 1197.0, 260.0) rowFromListEdge=8.0 title=Rect.fromLTRB(1082.4, 220.0, 1153.0, 240.0) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת center=Offset(1191.0, 282.0) listRight=1205.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(873.0, 260.0, 1197.0, 304.0) rowFromListEdge=8.0 title=Rect.fromLTRB(1081.9, 264.0, 1153.0, 284.0) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state docked rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready docked window=1280x800
long count=20 list=Rect.fromLTRB(832.0, 119.5, 1204.0, 623.5) track=Rect.fromLTRB(1204.0, 119.5, 1216.0, 623.5)
handle לימוד יומי center=Offset(1190.0, 193.5) listRight=1204.0 dotsFromListEdge=14.0 row=Rect.fromLTRB(840.0, 171.5, 1196.0, 215.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1091.7, 175.5, 1152.0, 195.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state long rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק, נושא 1, ריק, נושא 2, ריק, נושא 3, ריק, נושא 4, ריק, נושא 5, ריק, נושא 6, ריק, נושא 7, ריק, נושא 8, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready long window=1280x800
finished
```
## log after
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
nav texts: {ספרייה, חיפוש, כלים, הגדרות}
workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handles=4
handle שולחן עבודה 1 center=Offset(1212.0, 149.5) listRight=1216.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 127.5, 1208.0, 171.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1075.2, 131.5, 1164.0, 151.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי center=Offset(1212.0, 193.5) listRight=1216.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 171.5, 1208.0, 215.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1103.7, 175.5, 1164.0, 195.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא center=Offset(1212.0, 237.5) listRight=1216.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת center=Offset(1212.0, 281.5) listRight=1216.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 259.5, 1208.0, 303.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1092.9, 263.5, 1164.0, 283.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready list window=1280x800
handle שיעור גמרא center=Offset(1212.0, 237.5) listRight=1216.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
state hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready hover window=1280x800
feedback copies of name=2
state dragging rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dragging window=1280x800
after drag back workspaces=[שולחן עבודה 1, לימוד יומי, שיעור גמרא, הכנה לשבת]
handle שולחן עבודה 1 center=Offset(1212.0, 149.5) listRight=1216.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 127.5, 1208.0, 171.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1075.2, 131.5, 1164.0, 151.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי center=Offset(1212.0, 193.5) listRight=1216.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 171.5, 1208.0, 215.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1103.7, 175.5, 1164.0, 195.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא center=Offset(1212.0, 237.5) listRight=1216.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת center=Offset(1212.0, 281.5) listRight=1216.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 259.5, 1208.0, 303.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1092.9, 263.5, 1164.0, 283.5) color=Color(alpha: 1.0000, red: 0.3098, green: 0.2706, blue: 0.2235, colorSpace: ColorSpace.sRGB) size=16.0
state dark_list rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready dark_list window=1280x800
handle שיעור גמרא center=Offset(1212.0, 237.5) listRight=1216.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 215.5, 1208.0, 259.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1093.4, 219.5, 1164.0, 239.5) color=Color(alpha: 1.0000, red: 0.6118, green: 0.5608, blue: 0.5020, colorSpace: ColorSpace.sRGB) size=16.0
state dark_hover rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=1 moveUp=0 moveDown=0
ready dark_hover window=1280x800
docked isPinned=true isDocked=true list=Rect.fromLTRB(865.0, 120.0, 1205.0, 744.0)
handle שולחן עבודה 1 center=Offset(1201.0, 150.0) listRight=1205.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(873.0, 128.0, 1197.0, 172.0) rowFromListEdge=8.0 title=Rect.fromLTRB(1064.2, 132.0, 1153.0, 152.0) color=Color(alpha: 1.0000, red: 0.5059, green: 0.4588, blue: 0.4039, colorSpace: ColorSpace.sRGB) size=16.0
handle לימוד יומי center=Offset(1201.0, 194.0) listRight=1205.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(873.0, 172.0, 1197.0, 216.0) rowFromListEdge=8.0 title=Rect.fromLTRB(1092.7, 176.0, 1153.0, 196.0) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle שיעור גמרא center=Offset(1201.0, 238.0) listRight=1205.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(873.0, 216.0, 1197.0, 260.0) rowFromListEdge=8.0 title=Rect.fromLTRB(1082.4, 220.0, 1153.0, 240.0) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
handle הכנה לשבת center=Offset(1201.0, 282.0) listRight=1205.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(873.0, 260.0, 1197.0, 304.0) rowFromListEdge=8.0 title=Rect.fromLTRB(1081.9, 264.0, 1153.0, 284.0) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state docked rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready docked window=1280x800
long count=20 list=Rect.fromLTRB(832.0, 119.5, 1204.0, 623.5) track=Rect.fromLTRB(1204.0, 119.5, 1216.0, 623.5)
handle לימוד יומי center=Offset(1200.0, 193.5) listRight=1204.0 dotsFromListEdge=4.0 row=Rect.fromLTRB(840.0, 171.5, 1196.0, 215.5) rowFromListEdge=8.0 title=Rect.fromLTRB(1091.7, 175.5, 1152.0, 195.5) color=Color(alpha: 1.0000, red: 0.8275, green: 0.7686, blue: 0.7059, colorSpace: ColorSpace.sRGB) size=16.0
state long rows=[שולחן עבודה 1, ריק, לימוד יומי, ריק, שיעור גמרא, ריק, הכנה לשבת, ריק, נושא 1, ריק, נושא 2, ריק, נושא 3, ריק, נושא 4, ריק, נושא 5, ריק, נושא 6, ריק, נושא 7, ריק, נושא 8, ריק] indexingTexts=[] progress=0 renameInMenu=0 tooltip=0 moveUp=0 moveDown=0
ready long window=1280x800
finished
```
## watch
```
17:42:54 watching /work/shots_before
17:43:34 captured list wid=8388611 size=2560x1600
17:43:39 captured hover wid=8388611 size=2560x1600
17:43:44 captured dragging wid=8388611 size=2560x1600
17:43:53 captured dark_list wid=8388611 size=2560x1600
17:43:58 captured dark_hover wid=8388611 size=2560x1600
17:44:08 captured docked wid=8388611 size=2560x1600
17:44:23 captured long wid=8388611 size=2560x1600
17:44:23 finished
17:41:22 watching /work/shots_after
17:42:02 captured list wid=8388611 size=2560x1600
17:42:08 captured hover wid=8388611 size=2560x1600
17:42:14 captured dragging wid=8388611 size=2560x1600
17:42:22 captured dark_list wid=8388611 size=2560x1600
17:42:28 captured dark_hover wid=8388611 size=2560x1600
17:42:38 captured docked wid=8388611 size=2560x1600
17:42:53 captured long wid=8388611 size=2560x1600
17:42:54 finished
```
## harness integration_test/shots_8467c_test.dart (never committed)
```dart
// Local-only helper for the #8467 round-3 screenshots (never committed).
// Run: flutter test integration_test/shots_8467c_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=before|after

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
      final list = listRect();
      final c = handleOf(name);
      _note('handle $name center=$c listRight=${list.right} dotsFromListEdge=${list.right - c.dx} '
          'row=$rowRect rowFromListEdge=${list.right - rowRect.right} title=${tester.getRect(_row(name))} '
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
