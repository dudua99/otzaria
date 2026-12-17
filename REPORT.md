DONE

# 4394h real-app shots — Ubuntu 24.04 native, Xvfb 1920x1080 + openbox, window 1280x800 DPR1, Flutter 3.50.1, WPE 2.48.7 (+lunar libicu72/libavif15/libdav1d6, libjpeg62 from libjpeg-turbo 2.1.5), library v42-20261206004418 (no search index; indexing cancelled via IndexingBloc CancelIndexing), LANG he_IL.UTF-8, Hebrew UI

before = feat/commentary-marker-spacing-4394f @ eefcaacf3 lib (PR #7669 head); after = same + c9385e23b (test) + 970cafade (fix). One worktree; only lib/book_common/utils/link_anchor_markers.dart swapped between phases. Images were NOT opened; state verified from the widget-tree log and pixel diffs.

States: טור או"ח סימן א (book 380, line index 13), all five Tur commentators active (tur_1) and ב"ח only (tur_1_bach), light + dark; שו"ע או"ח א:א (382, index 4) regression. cmp_* = before (top) / after (bottom); crop_* = base text 760x430+400+120, before (top) / after (bottom).

## Pixel diff (ImageMagick compare -fuzz 10%)
```
oc_1 AE=0 bbox=0x0+1280+800
tur_1 AE=28359 bbox=1070x593+90+137
tur_1_bach AE=1469 bbox=1071x548+90+144
tur_1_dark AE=27475 bbox=1070x593+90+137
tur_1_bach_dark AE=1639 bbox=1071x548+90+144
```
oc_1 is pixel-identical (מג"א/ט"ז unchanged).

## [SHOTS] log — after
```
phase=after lib=/root/.local/share/otzaria/books
tour visible: 0
indexing cancelled: IndexingStopped
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "טור": matches=1 ids=[380]
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
tur_1: available matching=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה]
tur_1: activeCommentators(now)=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה] links loaded=3153
tur_1: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3153
tur_1:   line 13 anchors=64
tur_1:     בית יוסף => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1
tur_1:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @82
tur_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
tur_1:     בית יוסף => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @99
tur_1:     בית יוסף => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @118
tur_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @134
tur_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @280
tur_1:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @302
tur_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @302
tur_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @377
tur_1:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @381
tur_1:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @464
tur_1:     בית יוסף => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @464
tur_1:     בית יוסף => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @590
tur_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @636
tur_1:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @636
tur_1:     בית יוסף => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @641
tur_1:     בית יוסף => class=link-anchor-27 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @746
tur_1:     דרישה => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @804
tur_1:     בית יוסף => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @804
tur_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @809
tur_1:     בית יוסף => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @828
tur_1:     בית יוסף => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @888
tur_1:     דרישה => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @888
tur_1:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @913
tur_1:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @913
tur_1:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @931
tur_1:     בית יוסף => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @931
tur_1:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @931
tur_1:     דרישה => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @935
tur_1:     ב"ח => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1065
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
tur_1:     בית יוסף => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1317
tur_1:     ב"ח => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1317
tur_1:     דרכי משה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1349
tur_1:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1498
tur_1:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1553
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
tur_1:     בית יוסף => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1703
tur_1:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1703
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
tur_1:     בית יוסף => class=link-anchor-27 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2050
tur_1:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2050
tur_1:     ב"ח => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2050
tur_1:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2071
tur_1:     דרישה => class=link-anchor-31 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2081
tur_1:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2087
tur_1:     פרישה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2094
tur_1:     בית יוסף => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2094
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
tur_1:     בית יוסף => class=link-anchor-27 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2157
tur_1:     ב"ח => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2157
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
tur_1:     דרישה => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2258
tur_1:     ב"ח => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2337
tur_1:     פרישה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2337
tur_1:     בית יוסף => class=link-anchor-27 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2372
tur_1:     פרישה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2372
tur_1:     ב"ח => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2372
tur_1:     דרכי משה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @2388
tur_1:     דרישה => class=link-anchor-31 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2418
tur_1:     פרישה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2577
tur_1:   line 14 anchors=0
tur_1:   line 15 anchors=27
tur_1:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1:     בית יוסף => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
tur_1:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @29
tur_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @119
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
tur_1:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @186
tur_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @186
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
tur_1:     בית יוסף => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @291
tur_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @367
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
tur_1:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @422
tur_1:     בית יוסף => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @422
tur_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @518
tur_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @529
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
tur_1:     בית יוסף => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @687
tur_1:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
tur_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @772
tur_1:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @796
tur_1:     בית יוסף => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @796
tur_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @796
tur_1:     דרכי משה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @802
tur_1:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @881
tur_1:     בית יוסף => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @881
tur_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @941
tur_1:   line 16 anchors=0
tur_1:   line 17 anchors=58
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1:     בית יוסף => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @10
tur_1:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @19
tur_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @34
tur_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
tur_1:     בית יוסף => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @172
tur_1:     בית יוסף => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @192
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
tur_1:     בית יוסף => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @223
tur_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @223
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
tur_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @258
tur_1:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @258
tur_1:     בית יוסף => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @258
tur_1:     בית יוסף => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @291
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
tur_1:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @333
tur_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @333
tur_1:     בית יוסף => class=link-anchor-27 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @333
tur_1:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @377
tur_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
tur_1:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @412
tur_1:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @412
tur_1:     בית יוסף => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @412
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
tur_1:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
tur_1:     בית יוסף => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @508
tur_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @584
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
tur_1:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @609
tur_1:     בית יוסף => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @609
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_1:     בית יוסף => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @649
tur_1:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @649
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
tur_1:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @684
tur_1:     בית יוסף => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @684
tur_1:     ב"ח => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @684
tur_1:     בית יוסף => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @709
tur_1:     בית יוסף => class=link-anchor-27 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @727
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
tur_1:     בית יוסף => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @761
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
tur_1:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
tur_1:     בית יוסף => class=link-anchor-27 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @807
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
tur_1:     בית יוסף => class=link-anchor-27 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @948
tur_1:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @954
tur_1:     בית יוסף => class=link-anchor-27 text="[יח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @976
tur_1:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @988
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
tur_1:     בית יוסף => class=link-anchor-27 text="[יט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1013
tur_1:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1013
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
tur_1:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1039
tur_1:     בית יוסף => class=link-anchor-27 text="[כ]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1039
tur_1:   line 18 anchors=0
tur_1:   line 19 anchors=15
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1:     בית יוסף => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @10
tur_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
tur_1:     בית יוסף => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @28
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
tur_1:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @73
tur_1:     בית יוסף => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @73
tur_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @73
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @220
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
tur_1:     בית יוסף => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @282
tur_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @282
tur_1:     בית יוסף => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @331
tur_1:   line 20 anchors=0
tur_1:   overlay paragraph rect=L416.0 T130.9 R1161.0 B1612.9 (w745.0) link-anchor markers(58): ["[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.76 raised=no(baseline)]
tur_1: on-screen paragraphs with link-anchor overlay markers=1
tur_1:   base-marker text="[ג]" paintText=null variant=27 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) painted="[ג]" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L528.8 T180.9 R546.8 B199.9 (w18.0)
tur_1:   base-marker text="{ב}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ב}" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L634.4 T332.9 R653.7 B351.9 (w19.4)
tur_1:   base-marker text="[ד]" paintText=null variant=27 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) painted="[ד]" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L493.6 T370.9 R513.2 B389.9 (w19.7)
tur_1:   base-marker text="[ג]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ג]" font=Mekorot size=19.00 color=cc805610 rect=L471.8 T370.8 R488.0 B389.8 (w16.1)
tur_1:   base-marker text="[ז]" paintText=null variant=27 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) painted="[ז]" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L480.6 T522.9 R497.3 B541.9 (w16.7)
tur_1:   base-marker text="[ח]" paintText=null variant=27 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) painted="[ח]" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L610.7 T560.9 R631.4 B579.9 (w20.7)
tur_1:   base-marker text="{ג}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ג}" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L587.1 T560.9 R605.1 B579.9 (w18.0)
tur_1:   base-marker text="(ז)" paintText=null variant=24 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ז)" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L511.6 T560.9 R528.8 B579.9 (w17.1)
tur_1:   base-marker text="(ט)" paintText=null variant=24 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ט)" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L618.3 T636.9 R639.3 B655.9 (w21.0)
tur_1:   base-marker text="[יא]" paintText=null variant=27 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) painted="[יא]" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L586.3 T636.9 R612.7 B655.9 (w26.4)
tur_1:   base-marker text="[ו]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ו]" font=Mekorot size=19.00 color=cc805610 rect=L566.5 T636.8 R580.7 B655.8 (w14.2)
tur_1:   base-marker text="{ה}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ה}" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L507.0 T636.9 R527.5 B655.9 (w20.4)
tur_1:   base-marker text="[ז]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ז]" font=Mekorot size=19.00 color=cc805610 rect=L574.2 T712.8 R587.8 B731.8 (w13.6)
tur_1: HEAD markers on screen=0
tur_1:   PANE smartText="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א רי"ש ולא כטועין שהיא לביאה נקבה: פרט ד' דברים כו' נראה דמשום דלכאורה משמע שאלו הדברים הארבעה לא באו "
tur_1: CommentaryContent items=1
tur_1:   item ב"ח idx2=6 anchorStart=1 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B1683.0 (w290.0) content="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר" marked="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א "
after/tur_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot tur_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tur_1 window=1280x800 view=1280x800 dpr=1.0
tur_1_bach: available matching=[ב"ח]
tur_1_bach: activeCommentators(now)=[ב"ח] links loaded=1322
tur_1_bach: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=1322
tur_1_bach:   line 13 anchors=18
tur_1_bach:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @302
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @464
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @636
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @913
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @931
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1065
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1317
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2050
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
tur_1_bach:     ב"ח => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2157
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
tur_1_bach:     ב"ח => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2337
tur_1_bach:     ב"ח => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2372
tur_1_bach:   line 14 anchors=0
tur_1_bach:   line 15 anchors=12
tur_1_bach:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @29
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @186
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @422
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
tur_1_bach:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @796
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @881
tur_1_bach:   line 16 anchors=0
tur_1_bach:   line 17 anchors=21
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_bach:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @258
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @333
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @377
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @412
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @684
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
tur_1_bach:   line 18 anchors=0
tur_1_bach:   line 19 anchors=6
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_bach:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
tur_1_bach:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @73
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
tur_1_bach:   line 20 anchors=0
tur_1_bach:   overlay paragraph rect=L416.0 T130.9 R1161.0 B1574.9 (w745.0) link-anchor markers(12): ["[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
tur_1_bach: on-screen paragraphs with link-anchor overlay markers=1
tur_1_bach:   base-marker text="[ד]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ד]" font=Mekorot size=19.00 color=cc805610 rect=L550.8 T446.8 R568.2 B465.8 (w17.3)
tur_1_bach:   base-marker text="[ו]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ו]" font=Mekorot size=19.00 color=cc805610 rect=L446.6 T598.8 R460.8 B617.8 (w14.2)
tur_1_bach:   base-marker text="[ז]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ז]" font=Mekorot size=19.00 color=cc805610 rect=L477.6 T674.8 R491.2 B693.8 (w13.6)
tur_1_bach: HEAD markers on screen=0
tur_1_bach:   PANE smartText="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א רי"ש ולא כטועין שהיא לביאה נקבה: פרט ד' דברים כו' נראה דמשום דלכאורה משמע שאלו הדברים הארבעה לא באו "
tur_1_bach: CommentaryContent items=1
tur_1_bach:   item ב"ח idx2=6 anchorStart=1 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B1683.0 (w290.0) content="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר" marked="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א "
after/tur_1_bach navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot tur_1_bach navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tur_1_bach window=1280x800 view=1280x800 dpr=1.0
oc_1: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים]
oc_1: availableCommentators=31 matching=[באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם]
oc_1: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים] links loaded=2232
oc_1: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2232
oc_1:   line 4 anchors=12
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @10
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @40
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
oc_1:     מגן אברהם => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @40
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @55
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1:     מגן אברהם => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @589
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @602
oc_1:     מגן אברהם => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @678
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @701
oc_1:   line 5 anchors=3
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     מגן אברהם => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @95
oc_1:   line 6 anchors=3
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @22
oc_1:     מגן אברהם => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @41
oc_1:   line 7 anchors=4
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1:     מגן אברהם => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @8
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1:   line 8 anchors=11
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1:     מגן אברהם => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @30
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
oc_1:     מגן אברהם => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @49
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @60
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @83
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @139
oc_1:     מגן אברהם => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @139
oc_1:   line 9 anchors=4
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @31
oc_1:     מגן אברהם => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @31
oc_1:   line 10 anchors=3
oc_1:     מגן אברהם => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @28
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @106
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1:   line 11 anchors=3
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @23
oc_1:   overlay paragraph rect=L416.0 T130.9 R1161.0 B472.9 (w745.0) link-anchor markers(12): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
oc_1:   overlay paragraph rect=L416.0 T476.9 R1161.0 B591.0 (w745.0) link-anchor markers(3): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
oc_1:   overlay paragraph rect=L416.0 T595.0 R1161.0 B633.0 (w745.0) link-anchor markers(3): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L416.0 T637.0 R1161.0 B675.0 (w745.0) link-anchor markers(4): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
oc_1:   overlay paragraph rect=L416.0 T679.0 R1161.0 B793.0 (w745.0) link-anchor markers(11): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
oc_1:   overlay paragraph rect=L416.0 T797.0 R1161.0 B835.0 (w745.0) link-anchor markers(4): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L28.0 T297.0 R318.0 B396.0 (w290.0) link-anchor markers(1): ["(א)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L28.0 T440.0 R318.0 B506.0 (w290.0) link-anchor markers(1): ["(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L28.0 T550.0 R318.0 B616.0 (w290.0) link-anchor markers(1): ["(ג)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L28.0 T712.0 R318.0 B910.0 (w290.0) link-anchor markers(1): ["(א)" class=link-anchor-0 scale=0.88 raised=no(baseline)]
oc_1: on-screen paragraphs with link-anchor overlay markers=10
oc_1:   base-marker text="(ב)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ב)" font=Mekorot size=22.00 color=f2805610 rect=L618.6 T140.6 R637.9 B162.6 (w19.3)
oc_1:   base-marker text="(א)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=22.00 color=f2805610 rect=L587.1 T140.7 R612.0 B162.7 (w24.9)
oc_1:   base-marker text="(ג)" paintText=null variant=2 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=15.83 color=cc805610 rect=L578.2 T183.0 R591.8 B199.0 (w13.5)
oc_1:   base-marker text="ח" paintText=null variant=4 (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) painted="ח" font=Mekorot size=17.00 color=b0805610 rect=L623.9 T685.5 R631.7 B702.5 (w7.8)
oc_1:   base-marker text="(ח)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ח)" font=FrankRuhlCLM size=22.00 color=f2805610 rect=L527.6 T688.7 R552.0 B710.7 (w24.4)
oc_1:   HEAD text="(א)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=19.36 color=f2805610 rect=L296.1 T306.1 R318.1 B325.1 (w22.0)
oc_1:   HEAD text="(ב)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ב)" font=FrankRuhlCLM size=19.36 color=f2805610 rect=L297.9 T449.1 R318.1 B468.1 (w20.2)
oc_1:   HEAD text="(ג)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ג)" font=FrankRuhlCLM size=19.36 color=f2805610 rect=L299.3 T559.1 R318.1 B578.1 (w18.8)
oc_1:   HEAD text="(א)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(א)" font=Mekorot size=19.36 color=f2805610 rect=L299.8 T721.0 R318.1 B740.0 (w18.3)
oc_1: HEAD markers on screen=4
oc_1:   PANE overlay rect=L28.0 T297.0 R318.0 B396.0 (w290.0) markers=[RaisedMarker("(א)"#1 scale:0.88 italic:false variant:10)]
oc_1:   PANE overlay rect=L28.0 T440.0 R318.0 B506.0 (w290.0) markers=[RaisedMarker("(ב)"#1 scale:0.88 italic:false variant:10)]
oc_1:   PANE overlay rect=L28.0 T550.0 R318.0 B616.0 (w290.0) markers=[RaisedMarker("(ג)"#1 scale:0.88 italic:false variant:10)]
oc_1:   PANE overlay rect=L28.0 T712.0 R318.0 B910.0 (w290.0) markers=[RaisedMarker("(א)"#1 scale:0.88 italic:false variant:0)]
oc_1:   PANE smartText="<span class="link-anchor-range"><span class="link-anchor-head link-anchor-10">(א)</span></span> <b>שיהא הוא מעורר השחר</b>. בשל"ה כתוב סוד לחבר יום ולילה בתורה "
oc_1:   PANE smartText="<span class="link-anchor-range"><span class="link-anchor-head link-anchor-10">(ב)</span></span> <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב"י): "
oc_1: CommentaryContent items=4
oc_1:   item מגן אברהם idx2=10 anchorStart=40 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B396.0 (w290.0) content="(א) <b>שיהא הוא מעורר השחר</b>. בשל"ה כת" marked="<span class="link-anchor-head link-anchor-10">(א)</span> <b>"
oc_1:   item מגן אברהם idx2=11 anchorStart=589 anchorEnd=null label=ב spans=1 headLike=true rect=L28.0 T440.0 R318.0 B506.0 (w290.0) content="(ב) <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב" marked="<span class="link-anchor-head link-anchor-10">(ב)</span> <b>"
oc_1:   item מגן אברהם idx2=12 anchorStart=678 anchorEnd=null label=ג spans=1 headLike=true rect=L28.0 T550.0 R318.0 B616.0 (w290.0) content="(ג) <b>ומיד</b>. ל"ד אלא ישהא מעט כדאי' " marked="<span class="link-anchor-head link-anchor-10">(ג)</span> <b>"
oc_1:   item טורי זהב על שולחן ערוך אורח חיים idx2=4 anchorStart=4 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T712.0 R318.0 B910.0 (w290.0) content="(א) <b>יתגבר כארי. </b> עיקר גבורה כנגד " marked="<span class="link-anchor-head link-anchor-0">(א)</span> <b>י"
after/oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_1 window=1280x800 view=1280x800 dpr=1.0
dark=true
tur_1_dark: available matching=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה]
tur_1_dark: activeCommentators(now)=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה] links loaded=3153
tur_1_dark: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3153
tur_1_dark:   line 13 anchors=64
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1
tur_1_dark:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1_dark:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @82
tur_1_dark:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @99
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @118
tur_1_dark:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @134
tur_1_dark:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @280
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @302
tur_1_dark:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @302
tur_1_dark:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @377
tur_1_dark:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @381
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @464
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @464
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @590
tur_1_dark:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @636
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @636
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @641
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @746
tur_1_dark:     דרישה => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @804
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @804
tur_1_dark:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @809
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @828
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @888
tur_1_dark:     דרישה => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @888
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @913
tur_1_dark:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @913
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @931
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @931
tur_1_dark:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @931
tur_1_dark:     דרישה => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @935
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1065
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1317
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1317
tur_1_dark:     דרכי משה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1349
tur_1_dark:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1498
tur_1_dark:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1553
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1703
tur_1_dark:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1703
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2050
tur_1_dark:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2050
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2050
tur_1_dark:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2071
tur_1_dark:     דרישה => class=link-anchor-31 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2081
tur_1_dark:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2087
tur_1_dark:     פרישה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2094
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2094
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2157
tur_1_dark:     ב"ח => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2157
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
tur_1_dark:     דרישה => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2258
tur_1_dark:     ב"ח => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2337
tur_1_dark:     פרישה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2337
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2372
tur_1_dark:     פרישה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2372
tur_1_dark:     ב"ח => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2372
tur_1_dark:     דרכי משה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @2388
tur_1_dark:     דרישה => class=link-anchor-31 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2418
tur_1_dark:     פרישה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2577
tur_1_dark:   line 14 anchors=0
tur_1_dark:   line 15 anchors=27
tur_1_dark:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @29
tur_1_dark:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @119
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @186
tur_1_dark:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @186
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @291
tur_1_dark:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @367
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @422
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @422
tur_1_dark:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @518
tur_1_dark:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @529
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @687
tur_1_dark:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
tur_1_dark:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @772
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @796
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @796
tur_1_dark:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @796
tur_1_dark:     דרכי משה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @802
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @881
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @881
tur_1_dark:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @941
tur_1_dark:   line 16 anchors=0
tur_1_dark:   line 17 anchors=58
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @10
tur_1_dark:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1_dark:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @19
tur_1_dark:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @34
tur_1_dark:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @172
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @192
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @223
tur_1_dark:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @223
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
tur_1_dark:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @258
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @258
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @258
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @291
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @333
tur_1_dark:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @333
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @333
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @377
tur_1_dark:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @412
tur_1_dark:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @412
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @412
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @508
tur_1_dark:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @584
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
tur_1_dark:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @609
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @609
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @649
tur_1_dark:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @649
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
tur_1_dark:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @684
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @684
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @684
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @709
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @727
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @761
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
tur_1_dark:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @807
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @948
tur_1_dark:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @954
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @976
tur_1_dark:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @988
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[יט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1013
tur_1_dark:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1013
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
tur_1_dark:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1039
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[כ]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1039
tur_1_dark:   line 18 anchors=0
tur_1_dark:   line 19 anchors=15
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_dark:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @10
tur_1_dark:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @28
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
tur_1_dark:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @73
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @73
tur_1_dark:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @73
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_1_dark:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @220
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @282
tur_1_dark:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @282
tur_1_dark:     בית יוסף => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @331
tur_1_dark:   line 20 anchors=0
tur_1_dark:   overlay paragraph rect=L416.0 T130.9 R1161.0 B1612.9 (w745.0) link-anchor markers(58): ["[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.76 raised=no(baseline)]
tur_1_dark: on-screen paragraphs with link-anchor overlay markers=1
tur_1_dark:   base-marker text="[ג]" paintText=null variant=27 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) painted="[ג]" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L528.8 T180.9 R546.8 B199.9 (w18.0)
tur_1_dark:   base-marker text="{ב}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ב}" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L634.4 T332.9 R653.7 B351.9 (w19.4)
tur_1_dark:   base-marker text="[ד]" paintText=null variant=27 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) painted="[ד]" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L493.6 T370.9 R513.2 B389.9 (w19.7)
tur_1_dark:   base-marker text="[ג]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ג]" font=Mekorot size=19.00 color=ccf4bd6f rect=L471.8 T370.8 R488.0 B389.8 (w16.1)
tur_1_dark:   base-marker text="[ז]" paintText=null variant=27 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) painted="[ז]" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L480.6 T522.9 R497.3 B541.9 (w16.7)
tur_1_dark:   base-marker text="[ח]" paintText=null variant=27 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) painted="[ח]" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L610.7 T560.9 R631.4 B579.9 (w20.7)
tur_1_dark:   base-marker text="{ג}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ג}" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L587.1 T560.9 R605.1 B579.9 (w18.0)
tur_1_dark:   base-marker text="(ז)" paintText=null variant=24 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ז)" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L511.6 T560.9 R528.8 B579.9 (w17.1)
tur_1_dark:   base-marker text="(ט)" paintText=null variant=24 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ט)" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L618.3 T636.9 R639.3 B655.9 (w21.0)
tur_1_dark:   base-marker text="[יא]" paintText=null variant=27 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) painted="[יא]" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L586.3 T636.9 R612.7 B655.9 (w26.4)
tur_1_dark:   base-marker text="[ו]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ו]" font=Mekorot size=19.00 color=ccf4bd6f rect=L566.5 T636.8 R580.7 B655.8 (w14.2)
tur_1_dark:   base-marker text="{ה}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ה}" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L507.0 T636.9 R527.5 B655.9 (w20.4)
tur_1_dark:   base-marker text="[ז]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ז]" font=Mekorot size=19.00 color=ccf4bd6f rect=L574.2 T712.8 R587.8 B731.8 (w13.6)
tur_1_dark: HEAD markers on screen=0
tur_1_dark:   PANE smartText="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א רי"ש ולא כטועין שהיא לביאה נקבה: פרט ד' דברים כו' נראה דמשום דלכאורה משמע שאלו הדברים הארבעה לא באו "
tur_1_dark: CommentaryContent items=1
tur_1_dark:   item ב"ח idx2=6 anchorStart=1 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B1683.0 (w290.0) content="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר" marked="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א "
after/tur_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot tur_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tur_1_dark window=1280x800 view=1280x800 dpr=1.0
tur_1_bach_dark: available matching=[ב"ח]
tur_1_bach_dark: activeCommentators(now)=[ב"ח] links loaded=1322
tur_1_bach_dark: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=1322
tur_1_bach_dark:   line 13 anchors=18
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @302
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @464
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @636
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @913
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @931
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1065
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1317
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2050
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2157
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2337
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2372
tur_1_bach_dark:   line 14 anchors=0
tur_1_bach_dark:   line 15 anchors=12
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @29
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @186
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @422
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
tur_1_bach_dark:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @796
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @881
tur_1_bach_dark:   line 16 anchors=0
tur_1_bach_dark:   line 17 anchors=21
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @258
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @333
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @377
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @412
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @684
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
tur_1_bach_dark:   line 18 anchors=0
tur_1_bach_dark:   line 19 anchors=6
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
tur_1_bach_dark:     ב"ח => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @73
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
tur_1_bach_dark:   line 20 anchors=0
tur_1_bach_dark:   overlay paragraph rect=L416.0 T130.9 R1161.0 B1574.9 (w745.0) link-anchor markers(12): ["[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
tur_1_bach_dark: on-screen paragraphs with link-anchor overlay markers=1
tur_1_bach_dark:   base-marker text="[ד]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ד]" font=Mekorot size=19.00 color=ccf4bd6f rect=L550.8 T446.8 R568.2 B465.8 (w17.3)
tur_1_bach_dark:   base-marker text="[ו]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ו]" font=Mekorot size=19.00 color=ccf4bd6f rect=L446.6 T598.8 R460.8 B617.8 (w14.2)
tur_1_bach_dark:   base-marker text="[ז]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ז]" font=Mekorot size=19.00 color=ccf4bd6f rect=L477.6 T674.8 R491.2 B693.8 (w13.6)
tur_1_bach_dark: HEAD markers on screen=0
tur_1_bach_dark:   PANE smartText="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א רי"ש ולא כטועין שהיא לביאה נקבה: פרט ד' דברים כו' נראה דמשום דלכאורה משמע שאלו הדברים הארבעה לא באו "
tur_1_bach_dark: CommentaryContent items=1
tur_1_bach_dark:   item ב"ח idx2=6 anchorStart=1 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B1683.0 (w290.0) content="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר" marked="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א "
after/tur_1_bach_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot tur_1_bach_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tur_1_bach_dark window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log — after
```
19:47:28 watching /tmp/shots_after
19:49:28 captured tur_1 wid=8388611 size=1280x800
19:49:53 captured tur_1_bach wid=8388611 size=1280x800
19:50:10 captured oc_1 wid=8388611 size=1280x800
19:50:38 captured tur_1_dark wid=8388611 size=1280x800
19:51:03 captured tur_1_bach_dark wid=8388611 size=1280x800
19:51:05 finished
```
## [SHOTS] log — before
```
phase=before lib=/root/.local/share/otzaria/books
tour visible: 0
indexing cancelled: IndexingStopped
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "טור": matches=1 ids=[380]
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
tur_1: available matching=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה]
tur_1: activeCommentators(now)=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה] links loaded=3153
tur_1: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3153
tur_1:   line 13 anchors=64
tur_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
tur_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @82
tur_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
tur_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
tur_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @118
tur_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @134
tur_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @280
tur_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @302
tur_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @302
tur_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @377
tur_1:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @381
tur_1:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @464
tur_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @464
tur_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @590
tur_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @636
tur_1:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @636
tur_1:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_1:     בית יוסף => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @746
tur_1:     דרישה => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @804
tur_1:     בית יוסף => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @804
tur_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @809
tur_1:     בית יוסף => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @828
tur_1:     בית יוסף => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @888
tur_1:     דרישה => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @888
tur_1:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @913
tur_1:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @913
tur_1:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @931
tur_1:     בית יוסף => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @931
tur_1:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @931
tur_1:     דרישה => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @935
tur_1:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1065
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
tur_1:     בית יוסף => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1317
tur_1:     ב"ח => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1317
tur_1:     דרכי משה => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1349
tur_1:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1498
tur_1:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1553
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
tur_1:     בית יוסף => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1703
tur_1:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1703
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
tur_1:     בית יוסף => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2050
tur_1:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2050
tur_1:     ב"ח => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2050
tur_1:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2071
tur_1:     דרישה => class=link-anchor-31 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2081
tur_1:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2087
tur_1:     פרישה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2094
tur_1:     בית יוסף => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2094
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
tur_1:     בית יוסף => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2157
tur_1:     ב"ח => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2157
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
tur_1:     דרישה => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2258
tur_1:     ב"ח => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2337
tur_1:     פרישה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2337
tur_1:     בית יוסף => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2372
tur_1:     פרישה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2372
tur_1:     ב"ח => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2372
tur_1:     דרכי משה => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2388
tur_1:     דרישה => class=link-anchor-31 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2418
tur_1:     פרישה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2577
tur_1:   line 14 anchors=0
tur_1:   line 15 anchors=27
tur_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
tur_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
tur_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @29
tur_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @119
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
tur_1:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @186
tur_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @186
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
tur_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @291
tur_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @367
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
tur_1:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @422
tur_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @422
tur_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @518
tur_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @529
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
tur_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @687
tur_1:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
tur_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @772
tur_1:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @796
tur_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @796
tur_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @796
tur_1:     דרכי משה => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @802
tur_1:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @881
tur_1:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @881
tur_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @941
tur_1:   line 16 anchors=0
tur_1:   line 17 anchors=58
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
tur_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @19
tur_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @34
tur_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
tur_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @192
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
tur_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @223
tur_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @223
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
tur_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @258
tur_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @258
tur_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @258
tur_1:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @291
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
tur_1:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @333
tur_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @333
tur_1:     בית יוסף => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @333
tur_1:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @377
tur_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
tur_1:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @412
tur_1:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @412
tur_1:     בית יוסף => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @412
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
tur_1:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @508
tur_1:     בית יוסף => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
tur_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @584
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
tur_1:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @609
tur_1:     בית יוסף => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @609
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_1:     בית יוסף => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @649
tur_1:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @649
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
tur_1:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @684
tur_1:     בית יוסף => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @684
tur_1:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @684
tur_1:     בית יוסף => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @709
tur_1:     בית יוסף => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @727
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
tur_1:     בית יוסף => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @761
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
tur_1:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
tur_1:     בית יוסף => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @807
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
tur_1:     בית יוסף => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @948
tur_1:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @954
tur_1:     בית יוסף => class=link-anchor-3 text="[יח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @976
tur_1:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @988
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
tur_1:     בית יוסף => class=link-anchor-3 text="[יט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1013
tur_1:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1013
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
tur_1:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1039
tur_1:     בית יוסף => class=link-anchor-3 text="[כ]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1039
tur_1:   line 18 anchors=0
tur_1:   line 19 anchors=15
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
tur_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
tur_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @28
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
tur_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @73
tur_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @73
tur_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @73
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @220
tur_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
tur_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @282
tur_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @282
tur_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @331
tur_1:   line 20 anchors=0
tur_1:   overlay paragraph rect=L416.0 T130.9 R1161.0 B1612.9 (w745.0) link-anchor markers(58): ["[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.76 raised=no(baseline)]
tur_1: on-screen paragraphs with link-anchor overlay markers=1
tur_1:   base-marker text="[ג]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ג]" font=Mekorot size=19.00 color=cc805610 rect=L529.4 T180.8 R545.5 B199.8 (w16.1)
tur_1:   base-marker text="{ב}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ב}" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L634.4 T332.9 R653.7 B351.9 (w19.4)
tur_1:   base-marker text="[ד]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ד]" font=Mekorot size=19.00 color=cc805610 rect=L493.9 T370.8 R511.2 B389.8 (w17.3)
tur_1:   base-marker text="{ג}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ג}" font=Mekorot size=19.00 color=cc805610 rect=L472.0 T370.8 R488.1 B389.8 (w16.1)
tur_1:   base-marker text="[ז]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ז]" font=Mekorot size=19.00 color=cc805610 rect=L480.9 T522.8 R494.5 B541.8 (w13.6)
tur_1:   base-marker text="[ח]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ח]" font=Mekorot size=19.00 color=cc805610 rect=L611.3 T560.8 R629.3 B579.8 (w18.0)
tur_1:   base-marker text="{ג}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ג}" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L587.6 T560.9 R605.5 B579.9 (w18.0)
tur_1:   base-marker text="(ז)" paintText=null variant=24 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ז)" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L511.9 T560.9 R529.0 B579.9 (w17.1)
tur_1:   base-marker text="(ט)" paintText=null variant=24 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ט)" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L615.7 T636.9 R636.7 B655.9 (w21.0)
tur_1:   base-marker text="[יא]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[יא]" font=Mekorot size=19.00 color=cc805610 rect=L587.8 T636.8 R610.1 B655.8 (w22.3)
tur_1:   base-marker text="{ו}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ו}" font=Mekorot size=19.00 color=cc805610 rect=L567.8 T636.8 R582.0 B655.8 (w14.2)
tur_1:   base-marker text="{ה}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ה}" font=FrankRuhlCLM size=19.00 color=cc805610 rect=L507.7 T636.9 R528.2 B655.9 (w20.4)
tur_1:   base-marker text="{ז}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ז}" font=Mekorot size=19.00 color=cc805610 rect=L574.2 T712.8 R587.8 B731.8 (w13.6)
tur_1: HEAD markers on screen=0
tur_1:   PANE smartText="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א רי"ש ולא כטועין שהיא לביאה נקבה: פרט ד' דברים כו' נראה דמשום דלכאורה משמע שאלו הדברים הארבעה לא באו "
tur_1: CommentaryContent items=1
tur_1:   item ב"ח idx2=6 anchorStart=1 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B1683.0 (w290.0) content="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר" marked="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א "
before/tur_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot tur_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tur_1 window=1280x800 view=1280x800 dpr=1.0
tur_1_bach: available matching=[ב"ח]
tur_1_bach: activeCommentators(now)=[ב"ח] links loaded=1322
tur_1_bach: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=1322
tur_1_bach:   line 13 anchors=18
tur_1_bach:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @302
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @464
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @636
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @913
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @931
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1065
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1317
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2050
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
tur_1_bach:     ב"ח => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2157
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
tur_1_bach:     ב"ח => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2337
tur_1_bach:     ב"ח => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2372
tur_1_bach:   line 14 anchors=0
tur_1_bach:   line 15 anchors=12
tur_1_bach:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @29
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @186
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @422
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
tur_1_bach:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @796
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @881
tur_1_bach:   line 16 anchors=0
tur_1_bach:   line 17 anchors=21
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_bach:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @258
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @333
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @377
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @412
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @508
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @684
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
tur_1_bach:   line 18 anchors=0
tur_1_bach:   line 19 anchors=6
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_bach:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
tur_1_bach:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @73
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_1_bach:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
tur_1_bach:   line 20 anchors=0
tur_1_bach:   overlay paragraph rect=L416.0 T130.9 R1161.0 B1574.9 (w745.0) link-anchor markers(12): ["{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline)]
tur_1_bach: on-screen paragraphs with link-anchor overlay markers=1
tur_1_bach:   base-marker text="{ד}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ד}" font=Mekorot size=19.00 color=cc805610 rect=L550.8 T446.8 R568.2 B465.8 (w17.3)
tur_1_bach:   base-marker text="{ו}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ו}" font=Mekorot size=19.00 color=cc805610 rect=L446.6 T598.8 R460.8 B617.8 (w14.2)
tur_1_bach:   base-marker text="{ז}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ז}" font=Mekorot size=19.00 color=cc805610 rect=L477.6 T674.8 R491.2 B693.8 (w13.6)
tur_1_bach: HEAD markers on screen=0
tur_1_bach:   PANE smartText="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א רי"ש ולא כטועין שהיא לביאה נקבה: פרט ד' דברים כו' נראה דמשום דלכאורה משמע שאלו הדברים הארבעה לא באו "
tur_1_bach: CommentaryContent items=1
tur_1_bach:   item ב"ח idx2=6 anchorStart=1 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B1683.0 (w290.0) content="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר" marked="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א "
before/tur_1_bach navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot tur_1_bach navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tur_1_bach window=1280x800 view=1280x800 dpr=1.0
oc_1: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
oc_1: availableCommentators=31 matching=[באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם]
oc_1: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים] links loaded=2232
oc_1: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2232
oc_1:   line 4 anchors=12
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @10
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @40
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
oc_1:     מגן אברהם => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @40
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @55
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1:     מגן אברהם => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @589
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @602
oc_1:     מגן אברהם => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @678
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @701
oc_1:   line 5 anchors=3
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     מגן אברהם => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @95
oc_1:   line 6 anchors=3
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @22
oc_1:     מגן אברהם => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @41
oc_1:   line 7 anchors=4
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1:     מגן אברהם => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @8
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1:   line 8 anchors=11
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1:     מגן אברהם => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @30
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
oc_1:     מגן אברהם => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @49
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @60
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @83
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @139
oc_1:     מגן אברהם => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @139
oc_1:   line 9 anchors=4
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @31
oc_1:     מגן אברהם => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @31
oc_1:   line 10 anchors=3
oc_1:     מגן אברהם => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @28
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @106
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1:   line 11 anchors=3
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @23
oc_1:   overlay paragraph rect=L416.0 T130.9 R1161.0 B472.9 (w745.0) link-anchor markers(12): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
oc_1:   overlay paragraph rect=L416.0 T476.9 R1161.0 B591.0 (w745.0) link-anchor markers(3): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
oc_1:   overlay paragraph rect=L416.0 T595.0 R1161.0 B633.0 (w745.0) link-anchor markers(3): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L416.0 T637.0 R1161.0 B675.0 (w745.0) link-anchor markers(4): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
oc_1:   overlay paragraph rect=L416.0 T679.0 R1161.0 B793.0 (w745.0) link-anchor markers(11): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
oc_1:   overlay paragraph rect=L416.0 T797.0 R1161.0 B835.0 (w745.0) link-anchor markers(4): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L28.0 T297.0 R318.0 B396.0 (w290.0) link-anchor markers(1): ["(א)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L28.0 T440.0 R318.0 B506.0 (w290.0) link-anchor markers(1): ["(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L28.0 T550.0 R318.0 B616.0 (w290.0) link-anchor markers(1): ["(ג)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L28.0 T712.0 R318.0 B910.0 (w290.0) link-anchor markers(1): ["(א)" class=link-anchor-0 scale=0.88 raised=no(baseline)]
oc_1: on-screen paragraphs with link-anchor overlay markers=10
oc_1:   base-marker text="(ב)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ב)" font=Mekorot size=22.00 color=f2805610 rect=L618.6 T140.6 R637.9 B162.6 (w19.3)
oc_1:   base-marker text="(א)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=22.00 color=f2805610 rect=L587.1 T140.7 R612.0 B162.7 (w24.9)
oc_1:   base-marker text="(ג)" paintText=null variant=2 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=15.83 color=cc805610 rect=L578.2 T183.0 R591.8 B199.0 (w13.5)
oc_1:   base-marker text="ח" paintText=null variant=4 (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) painted="ח" font=Mekorot size=17.00 color=b0805610 rect=L623.9 T685.5 R631.7 B702.5 (w7.8)
oc_1:   base-marker text="(ח)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ח)" font=FrankRuhlCLM size=22.00 color=f2805610 rect=L527.6 T688.7 R552.0 B710.7 (w24.4)
oc_1:   HEAD text="(א)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=19.36 color=f2805610 rect=L296.1 T306.1 R318.1 B325.1 (w22.0)
oc_1:   HEAD text="(ב)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ב)" font=FrankRuhlCLM size=19.36 color=f2805610 rect=L297.9 T449.1 R318.1 B468.1 (w20.2)
oc_1:   HEAD text="(ג)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ג)" font=FrankRuhlCLM size=19.36 color=f2805610 rect=L299.3 T559.1 R318.1 B578.1 (w18.8)
oc_1:   HEAD text="(א)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(א)" font=Mekorot size=19.36 color=f2805610 rect=L299.8 T721.0 R318.1 B740.0 (w18.3)
oc_1: HEAD markers on screen=4
oc_1:   PANE overlay rect=L28.0 T297.0 R318.0 B396.0 (w290.0) markers=[RaisedMarker("(א)"#1 scale:0.88 italic:false variant:10)]
oc_1:   PANE overlay rect=L28.0 T440.0 R318.0 B506.0 (w290.0) markers=[RaisedMarker("(ב)"#1 scale:0.88 italic:false variant:10)]
oc_1:   PANE overlay rect=L28.0 T550.0 R318.0 B616.0 (w290.0) markers=[RaisedMarker("(ג)"#1 scale:0.88 italic:false variant:10)]
oc_1:   PANE overlay rect=L28.0 T712.0 R318.0 B910.0 (w290.0) markers=[RaisedMarker("(א)"#1 scale:0.88 italic:false variant:0)]
oc_1:   PANE smartText="<span class="link-anchor-range"><span class="link-anchor-head link-anchor-10">(א)</span></span> <b>שיהא הוא מעורר השחר</b>. בשל"ה כתוב סוד לחבר יום ולילה בתורה "
oc_1:   PANE smartText="<span class="link-anchor-range"><span class="link-anchor-head link-anchor-10">(ב)</span></span> <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב"י): "
oc_1: CommentaryContent items=4
oc_1:   item מגן אברהם idx2=10 anchorStart=40 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B396.0 (w290.0) content="(א) <b>שיהא הוא מעורר השחר</b>. בשל"ה כת" marked="<span class="link-anchor-head link-anchor-10">(א)</span> <b>"
oc_1:   item מגן אברהם idx2=11 anchorStart=589 anchorEnd=null label=ב spans=1 headLike=true rect=L28.0 T440.0 R318.0 B506.0 (w290.0) content="(ב) <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב" marked="<span class="link-anchor-head link-anchor-10">(ב)</span> <b>"
oc_1:   item מגן אברהם idx2=12 anchorStart=678 anchorEnd=null label=ג spans=1 headLike=true rect=L28.0 T550.0 R318.0 B616.0 (w290.0) content="(ג) <b>ומיד</b>. ל"ד אלא ישהא מעט כדאי' " marked="<span class="link-anchor-head link-anchor-10">(ג)</span> <b>"
oc_1:   item טורי זהב על שולחן ערוך אורח חיים idx2=4 anchorStart=4 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T712.0 R318.0 B910.0 (w290.0) content="(א) <b>יתגבר כארי. </b> עיקר גבורה כנגד " marked="<span class="link-anchor-head link-anchor-0">(א)</span> <b>י"
before/oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_1 window=1280x800 view=1280x800 dpr=1.0
dark=true
tur_1_dark: available matching=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה]
tur_1_dark: activeCommentators(now)=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה] links loaded=3153
tur_1_dark: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3153
tur_1_dark:   line 13 anchors=64
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1_dark:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
tur_1_dark:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @82
tur_1_dark:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @118
tur_1_dark:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @134
tur_1_dark:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @280
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @302
tur_1_dark:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @302
tur_1_dark:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @377
tur_1_dark:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @381
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @464
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @464
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @590
tur_1_dark:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @636
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @636
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @746
tur_1_dark:     דרישה => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @804
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @804
tur_1_dark:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @809
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @828
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @888
tur_1_dark:     דרישה => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @888
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @913
tur_1_dark:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @913
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @931
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @931
tur_1_dark:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @931
tur_1_dark:     דרישה => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @935
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1065
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1317
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1317
tur_1_dark:     דרכי משה => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1349
tur_1_dark:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1498
tur_1_dark:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1553
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1703
tur_1_dark:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1703
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2050
tur_1_dark:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2050
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2050
tur_1_dark:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2071
tur_1_dark:     דרישה => class=link-anchor-31 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2081
tur_1_dark:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2087
tur_1_dark:     פרישה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2094
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2094
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2157
tur_1_dark:     ב"ח => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2157
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
tur_1_dark:     דרישה => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2258
tur_1_dark:     ב"ח => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2337
tur_1_dark:     פרישה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2337
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2372
tur_1_dark:     פרישה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2372
tur_1_dark:     ב"ח => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2372
tur_1_dark:     דרכי משה => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2388
tur_1_dark:     דרישה => class=link-anchor-31 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2418
tur_1_dark:     פרישה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2577
tur_1_dark:   line 14 anchors=0
tur_1_dark:   line 15 anchors=27
tur_1_dark:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @29
tur_1_dark:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @119
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @186
tur_1_dark:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @186
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @291
tur_1_dark:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @367
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @422
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @422
tur_1_dark:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @518
tur_1_dark:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @529
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @687
tur_1_dark:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
tur_1_dark:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @772
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @796
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @796
tur_1_dark:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @796
tur_1_dark:     דרכי משה => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @802
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @881
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @881
tur_1_dark:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @941
tur_1_dark:   line 16 anchors=0
tur_1_dark:   line 17 anchors=58
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1_dark:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
tur_1_dark:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @19
tur_1_dark:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @34
tur_1_dark:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @192
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @223
tur_1_dark:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @223
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
tur_1_dark:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @258
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @258
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @258
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @291
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @333
tur_1_dark:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @333
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @333
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @377
tur_1_dark:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @412
tur_1_dark:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @412
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @412
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @508
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
tur_1_dark:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @584
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
tur_1_dark:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @609
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @609
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @649
tur_1_dark:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @649
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
tur_1_dark:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @684
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @684
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @684
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @709
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @727
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @761
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
tur_1_dark:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @807
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @948
tur_1_dark:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @954
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @976
tur_1_dark:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @988
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[יט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1013
tur_1_dark:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1013
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
tur_1_dark:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1039
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[כ]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1039
tur_1_dark:   line 18 anchors=0
tur_1_dark:   line 19 anchors=15
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_dark:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_1_dark:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @28
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
tur_1_dark:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @73
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @73
tur_1_dark:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @73
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_1_dark:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @220
tur_1_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @282
tur_1_dark:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @282
tur_1_dark:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @331
tur_1_dark:   line 20 anchors=0
tur_1_dark:   overlay paragraph rect=L416.0 T130.9 R1161.0 B1612.9 (w745.0) link-anchor markers(58): ["[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.76 raised=no(baseline)]
tur_1_dark: on-screen paragraphs with link-anchor overlay markers=1
tur_1_dark:   base-marker text="[ג]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ג]" font=Mekorot size=19.00 color=ccf4bd6f rect=L529.4 T180.8 R545.5 B199.8 (w16.1)
tur_1_dark:   base-marker text="{ב}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ב}" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L634.4 T332.9 R653.7 B351.9 (w19.4)
tur_1_dark:   base-marker text="[ד]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ד]" font=Mekorot size=19.00 color=ccf4bd6f rect=L493.9 T370.8 R511.2 B389.8 (w17.3)
tur_1_dark:   base-marker text="{ג}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ג}" font=Mekorot size=19.00 color=ccf4bd6f rect=L472.0 T370.8 R488.1 B389.8 (w16.1)
tur_1_dark:   base-marker text="[ז]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ז]" font=Mekorot size=19.00 color=ccf4bd6f rect=L480.9 T522.8 R494.5 B541.8 (w13.6)
tur_1_dark:   base-marker text="[ח]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[ח]" font=Mekorot size=19.00 color=ccf4bd6f rect=L611.3 T560.8 R629.3 B579.8 (w18.0)
tur_1_dark:   base-marker text="{ג}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ג}" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L587.6 T560.9 R605.5 B579.9 (w18.0)
tur_1_dark:   base-marker text="(ז)" paintText=null variant=24 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ז)" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L511.9 T560.9 R529.0 B579.9 (w17.1)
tur_1_dark:   base-marker text="(ט)" paintText=null variant=24 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ט)" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L615.7 T636.9 R636.7 B655.9 (w21.0)
tur_1_dark:   base-marker text="[יא]" paintText=null variant=3 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) painted="[יא]" font=Mekorot size=19.00 color=ccf4bd6f rect=L587.8 T636.8 R610.1 B655.8 (w22.3)
tur_1_dark:   base-marker text="{ו}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ו}" font=Mekorot size=19.00 color=ccf4bd6f rect=L567.8 T636.8 R582.0 B655.8 (w14.2)
tur_1_dark:   base-marker text="{ה}" paintText=null variant=31 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) painted="{ה}" font=FrankRuhlCLM size=19.00 color=ccf4bd6f rect=L507.7 T636.9 R528.2 B655.9 (w20.4)
tur_1_dark:   base-marker text="{ז}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ז}" font=Mekorot size=19.00 color=ccf4bd6f rect=L574.2 T712.8 R587.8 B731.8 (w13.6)
tur_1_dark: HEAD markers on screen=0
tur_1_dark:   PANE smartText="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א רי"ש ולא כטועין שהיא לביאה נקבה: פרט ד' דברים כו' נראה דמשום דלכאורה משמע שאלו הדברים הארבעה לא באו "
tur_1_dark: CommentaryContent items=1
tur_1_dark:   item ב"ח idx2=6 anchorStart=1 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B1683.0 (w290.0) content="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר" marked="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א "
before/tur_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot tur_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tur_1_dark window=1280x800 view=1280x800 dpr=1.0
tur_1_bach_dark: available matching=[ב"ח]
tur_1_bach_dark: activeCommentators(now)=[ב"ח] links loaded=1322
tur_1_bach_dark: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=1322
tur_1_bach_dark:   line 13 anchors=18
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @302
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @464
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @636
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @913
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @931
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1065
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1317
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2050
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2157
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2337
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2372
tur_1_bach_dark:   line 14 anchors=0
tur_1_bach_dark:   line 15 anchors=12
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @29
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @186
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @422
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
tur_1_bach_dark:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @796
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @881
tur_1_bach_dark:   line 16 anchors=0
tur_1_bach_dark:   line 17 anchors=21
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @258
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @333
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @377
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @412
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @508
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @684
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
tur_1_bach_dark:   line 18 anchors=0
tur_1_bach_dark:   line 19 anchors=6
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
tur_1_bach_dark:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @73
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_1_bach_dark:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
tur_1_bach_dark:   line 20 anchors=0
tur_1_bach_dark:   overlay paragraph rect=L416.0 T130.9 R1161.0 B1574.9 (w745.0) link-anchor markers(12): ["{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline)]
tur_1_bach_dark: on-screen paragraphs with link-anchor overlay markers=1
tur_1_bach_dark:   base-marker text="{ד}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ד}" font=Mekorot size=19.00 color=ccf4bd6f rect=L550.8 T446.8 R568.2 B465.8 (w17.3)
tur_1_bach_dark:   base-marker text="{ו}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ו}" font=Mekorot size=19.00 color=ccf4bd6f rect=L446.6 T598.8 R460.8 B617.8 (w14.2)
tur_1_bach_dark:   base-marker text="{ז}" paintText=null variant=30 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) painted="{ז}" font=Mekorot size=19.00 color=ccf4bd6f rect=L477.6 T674.8 R491.2 B693.8 (w13.6)
tur_1_bach_dark: HEAD markers on screen=0
tur_1_bach_dark:   PANE smartText="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א רי"ש ולא כטועין שהיא לביאה נקבה: פרט ד' דברים כו' נראה דמשום דלכאורה משמע שאלו הדברים הארבעה לא באו "
tur_1_bach_dark: CommentaryContent items=1
tur_1_bach_dark:   item ב"ח idx2=6 anchorStart=1 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B1683.0 (w290.0) content="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר" marked="יהודה בן תימא אומר הוי עז כנמר וכו'. נמר הוא מה שקורין בל"א "
before/tur_1_bach_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot tur_1_bach_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tur_1_bach_dark window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log — before
```
19:44:31 watching /tmp/shots_before
19:45:39 captured tur_1 wid=8388611 size=1280x800
19:46:04 captured tur_1_bach wid=8388611 size=1280x800
19:46:30 captured oc_1 wid=8388611 size=1280x800
19:46:58 captured tur_1_dark wid=8388611 size=1280x800
19:47:23 captured tur_1_bach_dark wid=8388611 size=1280x800
19:47:25 finished
```
## PNGs
```
after_oc_1.png 1280x800
after_tur_1.png 1280x800
after_tur_1_bach.png 1280x800
after_tur_1_bach_dark.png 1280x800
after_tur_1_dark.png 1280x800
before_oc_1.png 1280x800
before_tur_1.png 1280x800
before_tur_1_bach.png 1280x800
before_tur_1_bach_dark.png 1280x800
before_tur_1_dark.png 1280x800
cmp_oc_1.png 1280x1600
cmp_tur_1.png 1280x1600
cmp_tur_1_bach.png 1280x1600
cmp_tur_1_bach_dark.png 1280x1600
cmp_tur_1_dark.png 1280x1600
crop_tur_1.png 760x860
crop_tur_1_dark.png 760x860
```
## shots_4394h_test.dart
```dart
// Local-only helper for the #4394 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_4394d5_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/book_common/utils/link_anchor_markers.dart';
import 'package:otzaria/book_common/utils/link_anchor_variants.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/widgets/commentary/commentary_content.dart';
import 'package:otzaria/widgets/smart_text/smart_text.dart';
import 'package:otzaria/widgets/smart_text/raised_markers.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס') ||
        (e.widget as RichText).text.toPlainText().toLowerCase().contains(
          'index',
        ))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 && dialogs <= 1;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 2));
  // A "הידעת?" live tip appears after a few launches (launch counter) and
  // covers the page corner; dismiss it so it is not in the capture.
  final tipOff = find.text('אל תציג טיפים נוספים');
  if (tipOff.evaluate().isNotEmpty) {
    _note('pre-shot $name: live tip card visible -> dismissed');
    await tester.tap(tipOff.first);
    await _pumpFor(tester, const Duration(seconds: 2));
  }
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}

String _r(Rect? r) => r == null
    ? '-'
    : !r.isFinite
    ? 'nonFinite'
    : 'L${r.left.toStringAsFixed(1)} T${r.top.toStringAsFixed(1)} R${r.right.toStringAsFixed(1)} B${r.bottom.toStringAsFixed(1)} (w${r.width.toStringAsFixed(1)})';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

Rect? _firstRect(Finder f) {
  final els = f.evaluate().toList();
  return els.isEmpty ? null : _rectOf(els.first);
}

Future<void> _closeMenus(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(milliseconds: 400));
  }
}

String _variantDesc(int? i) {
  if (i == null || i < 0 || i >= kLinkAnchorVariants.length) return 'variant=?';
  final dynamic v = kLinkAnchorVariants[i];
  try {
    // round 2: tier + delimiter + bold, Mekorot font, thin gaps in-line
    final dynamic t = v.tier;
    final dynamic d = v.delimiter;
    return 'tier=${t.toString().split(".").last} scale=${t.scale} opacity=${t.opacity} raised=${t.raised} '
        'delimiter=${d.open}x${d.close} bold=${v.bold} font=${() { try { return v.fontFamily; } catch (_) { return kLinkAnchorMarkerFont; } }()}';
  } catch (_) {}
  try {
    // round 1: tier + rashi
    final dynamic t = v.tier;
    return 'tier=${t.toString().split(".").last} scale=${t.scale} opacity=${t.opacity} raised=${t.raised} rashi=${v.rashiScript}';
  } catch (_) {}
  return 'bold=${v.bold} italic=${v.italic} rashi=${v.rashiScript} delimiter=${v.delimiter.open}x${v.delimiter.close} '
      'scale=$kLinkAnchorMarkerScale raised=true(all, factor $kRaisedMarkerRaiseFactor)';
}



void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('tur pairs (#4394h) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _closeMenus(tester);
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    ctx.read<IndexingBloc>().add(CancelIndexing());
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('indexing cancelled: ${ctx.read<IndexingBloc>().state.runtimeType}');
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note(
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} dark=${settings.state.isDarkMode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );
    _uiCheck('$_phase/startup');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final texts = library.getAllBooks().whereType<TextBook>().toList();
    TextBook pick(String title, int id) {
      final m = texts.where((b) => b.title == title).toList();
      _note('book "$title": matches=${m.length} ids=${m.map((b) => b.id).toList()}');
      final byId = m.where((b) => b.id == id).toList();
      if (byId.isEmpty) _abort('book $title id $id not found', 4);
      return byId.first;
    }

    void logMarkers(String name, TextBookTab tab) {
      final st = tab.bloc.state as TextBookLoaded;
      final top = tab.index;
      _note('$name: book="${st.book.title}" top line index=${tab.index} anchor=${tab.lines.captureAnchor()} '
          'showPageShapeView=${st.showPageShapeView} showFixedPageView=${st.showFixedPageView} '
          'showSplitView=${st.showSplitView} showLeftPane=${st.showLeftPane} '
          'showAnchorMarkers=${st.bodyDisplayProfile.showAnchorMarkers} fontSize=${st.fontSize} '
          'links loaded=${st.links.length}');
      final styles = anchorStyleIndexByCommentator(st.links);
      for (var li = top; li < top + 8 && li < st.content.length; li++) {
        final anchors = (st.linksByLine[li + 1] ?? const <Link>[])
            .where((l) => l.anchorStart != null)
            .toList()
          ..sort((a, b) => a.anchorStart!.compareTo(b.anchorStart!));
        final items = [
          for (final l in anchors)
            if (anchorMarkerText(l) != null)
              '${l.path2} => class=link-anchor-${styles[l.path2]} text="${anchorMarkerText(l)}" (${_variantDesc(styles[l.path2])}) @${l.anchorStart}',
        ];
        _note('$name:   line ${li} anchors=${items.length}');
        for (final i in items) {
          _note('$name:     $i');
        }
      }
      var shown = 0;
      for (final e in find.byType(RaisedMarkerOverlay).evaluate()) {
        final r = _rectOf(e);
        if (r == null || r.bottom < 90 || r.top > 800) continue;
        final w = e.widget as RaisedMarkerOverlay;
        final ms = [
          for (final m in w.markers)
            if (m.useLinkColor)
              '"${m.text}" class=link-anchor-${m.variantIndex} scale=${m.scale} '
                  'raised=${_variantDesc(m.variantIndex).contains('raised=true') ? 'yes' : 'no(baseline)'}',
        ];
        if (ms.isEmpty) continue;
        shown++;
        _note('$name:   overlay paragraph rect=${_r(r)} link-anchor markers(${ms.length}): $ms');
      }
      _note('$name: on-screen paragraphs with link-anchor overlay markers=$shown');
    }

    Future<TextBookTab> open(TextBook book, int index) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      final tab = TextBookTab(book: book, index: index, commentaryPaneOpen: true);
      tabs.add(AddTab(tab));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded,
          timeout: const Duration(minutes: 2));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 3));
      final st = tab.bloc.state as TextBookLoaded;
      if (st.showPageShapeView) {
        tab.bloc.add(const TogglePageShapeView(false));
        _note('page-shape view was on (saved preference) -> turned off');
      }
      if (st.showLeftPane) tab.bloc.add(const ToggleLeftPane(false));
      await _pumpFor(tester, const Duration(seconds: 3));
      tab.bloc.add(UpdateSelectedIndex(index));
      await _pumpFor(tester, const Duration(seconds: 6));
      return tab;
    }

    Future<void> ensureCommentators(String name, TextBookTab tab, List<String> prefixes) async {
      final st = tab.bloc.state as TextBookLoaded;
      _note('$name: activeCommentators(before)=${st.activeCommentators}');
      _note('$name: availableCommentators=${st.availableCommentators.length} '
          'matching=${st.availableCommentators.where((t) => prefixes.any((p) => t == p || t.startsWith('$p ') || t.startsWith('$p,'))).toList()}');
      final want = <String>[...st.activeCommentators];
      for (final t in st.availableCommentators) {
        if (prefixes.any((p) => t == p || t.startsWith('$p ') || t.startsWith('$p,')) && !want.contains(t)) want.add(t);
      }
      if (want.length != st.activeCommentators.length) {
        tab.bloc.add(UpdateCommentators(want, isUserAction: true));
        await _pumpFor(tester, const Duration(seconds: 8));
      }
      final st2 = tab.bloc.state as TextBookLoaded;
      _note('$name: activeCommentators(now)=${st2.activeCommentators} links loaded=${st2.links.length}');
    }


    String painted(RenderRaisedMarkerOverlay render, RaisedMarkerPlacement p) {
      final span = render.debugPaintedSpan(p);
      final st = span.style;
      return '"${span.toPlainText()}" font=${st?.fontFamily} size=${st?.fontSize?.toStringAsFixed(2)} color=${st?.color?.toARGB32().toRadixString(16)}';
    }

    void logHeads(String name) {
      var heads = 0;
      for (final e in find.byType(RaisedMarkerOverlay).evaluate()) {
        final r = _rectOf(e);
        if (r == null || r.bottom < 0 || r.top > 800) continue;
        final render = e.renderObject as RenderRaisedMarkerOverlay;
        final origin = render.localToGlobal(Offset.zero);
        for (final p in render.debugPlacements()) {
          if (!p.marker.useLinkColor) continue;
          final kind = p.marker.clickable ? 'base-marker' : 'HEAD';
          if (!p.marker.clickable) heads++;
          final rect = p.paintRect.shift(origin);
          if (rect.top > 800 || rect.bottom < 0) continue;
          if (!p.marker.clickable || rect.left < 640) {
            _note('$name:   $kind text="${p.marker.text}" paintText=${p.marker.paintText} variant=${p.marker.variantIndex} '
                '(${_variantDesc(p.marker.variantIndex)}) painted=${painted(render, p)} rect=${_r(rect)}');
          }
        }
      }
      _note('$name: HEAD markers on screen=$heads');
      for (final e in find.byType(RaisedMarkerOverlay).evaluate()) {
        final r = _rectOf(e);
        if (r == null || r.left > 400 || r.top > 800) continue;
        final w = e.widget as RaisedMarkerOverlay;
        _note('$name:   PANE overlay rect=${_r(r)} markers=${w.markers}');
      }
      for (final e in find.byType(CommentaryContent).evaluate().take(2)) {
        final sm = find.descendant(of: find.byWidget(e.widget), matching: find.byType(SmartTextWidget)).evaluate();
        for (final x in sm) {
          final t = (x.widget as SmartTextWidget).text;
          _note('$name:   PANE smartText="${t.substring(0, t.length.clamp(0, 160))}"');
        }
      }
      final items = find.byType(CommentaryContent).evaluate().toList();
      _note('$name: CommentaryContent items=${items.length}');
      for (final e in items.take(6)) {
        final w = e.widget as CommentaryContent;
        final l = w.link;
        final r = _rectOf(e);
        _note('$name:   item ${l.path2} idx2=${l.index2} anchorStart=${l.anchorStart} anchorEnd=${l.anchorEnd} '
            'label=${l.anchorLabel} spans=${l.anchorSpans.length} headLike=${w.headLetterLikeMarker} rect=${_r(r)} '
            'content="${(l.loadedContent ?? '').substring(0, (l.loadedContent ?? '').length.clamp(0, 40))}" '
            'marked="${markCommentaryHeadLetter(l.loadedContent ?? '', l).substring(0, 60.clamp(0, markCommentaryHeadLetter(l.loadedContent ?? '', l).length))}"');
      }
    }

    Future<void> capture(String name, TextBook book, int index, List<String> prefixes) async {
      final tab = await open(book, index);
      await ensureCommentators(name, tab, prefixes);
      final st = tab.bloc.state as TextBookLoaded;
      if (!st.showSplitView) {
        tab.bloc.add(const ToggleSplitView(true));
        await _pumpFor(tester, const Duration(seconds: 4));
      }
      logMarkers(name, tab);
      logHeads(name);
      _uiCheck('$_phase/$name');
      await _shot(tester, name);
    }

    Future<void> captureExact(String name, TextBook book, int index, List<String> exact) async {
      final tab = await open(book, index);
      final st = tab.bloc.state as TextBookLoaded;
      final want = [for (final t in st.availableCommentators) if (exact.contains(t)) t];
      _note('$name: available matching=$want');
      tab.bloc.add(UpdateCommentators(want, isUserAction: true));
      await _pumpFor(tester, const Duration(seconds: 8));
      final st2 = tab.bloc.state as TextBookLoaded;
      _note('$name: activeCommentators(now)=${st2.activeCommentators} links loaded=${st2.links.length}');
      if (!st2.showSplitView) {
        tab.bloc.add(const ToggleSplitView(true));
        await _pumpFor(tester, const Duration(seconds: 4));
      }
      logMarkers(name, tab);
      logHeads(name);
      _uiCheck('$_phase/$name');
      await _shot(tester, name);
    }

    const tur5 = ['בית יוסף', 'ב"ח', 'דרכי משה', 'פרישה', 'דרישה'];
    const ocPrefixes = ['מגן אברהם', 'טורי זהב', 'באר היטב'];
    final tur = pick('טור', 380);
    final oc = pick('שולחן ערוך, אורח חיים', 382);
    await captureExact('tur_1', tur, 13, tur5);
    await captureExact('tur_1_bach', tur, 13, const ['ב"ח']);
    await capture('oc_1', oc, 4, ocPrefixes);
    settings.add(const UpdateThemeMode(ThemeMode.dark));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('dark=${settings.state.isDarkMode}');
    await captureExact('tur_1_dark', tur, 13, tur5);
    await captureExact('tur_1_bach_dark', tur, 13, const ['ב"ח']);
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
