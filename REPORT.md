DONE

# 4394d5 real-app shots — Ubuntu 24.04 native, Xvfb 1920x1080 + openbox, window 1280x800 DPR1, Flutter 3.50.1, WPE 2.48.7 (+lunar libicu72/libavif15/libdav1d6, libjpeg62 from libjpeg-turbo 2.1.5), library v42-20261206004418 + index v42
before=d0783cf44 (PR head) after=33b5a2bca; PNGs qa-shots/4394d5-real 7eafc28eda88658a0949497003e86e0d8a537351
Method: one checkout; BEFORE = lib/book_common/utils/link_anchor_markers.dart from d0783cf44 in the working tree (only file the fix changes), AFTER = 33b5a2bca. Test file below (local only, never committed).

## PNGs
after_tur_oc_1.png 1280x800
after_yd_127.png 1280x800
after_yd_127_dark.png 1280x800
after_yd_91.png 1280x800
after_yd_91_dark.png 1280x800
before_tur_oc_1.png 1280x800
before_yd_127.png 1280x800
before_yd_127_dark.png 1280x800
before_yd_91.png 1280x800
before_yd_91_dark.png 1280x800
cmp_tur_oc_1.png 1280x1600
cmp_yd_127.png 1280x1600
cmp_yd_127_dark.png 1280x1600
cmp_yd_91.png 1280x1600
cmp_yd_91_dark.png 1280x1600

## [SHOTS] log — before
```
[SHOTS] phase=before lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
[SHOTS] before/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] book "שולחן ערוך, יורה דעה": matches=1 ids=[383]
[SHOTS] book "טור": matches=1 ids=[380]
[SHOTS] yd_91: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה]
[SHOTS] yd_91: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
[SHOTS] yd_91: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=8738
[SHOTS] yd_91: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=8738
[SHOTS] yd_91:   line 858 anchors=6
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @35
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @39
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @39
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @39
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @45
[SHOTS] yd_91:   line 859 anchors=13
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @67
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @99
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @99
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @191
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @191
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91:   line 860 anchors=4
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @32
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @43
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @57
[SHOTS] yd_91:   line 861 anchors=28
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @20
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @78
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @87
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @87
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @87
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @96
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @101
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @107
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @172
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @172
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @182
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @192
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @197
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @197
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @197
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @197
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @197
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @244
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @249
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @272
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @315
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @348
[SHOTS] yd_91:   line 862 anchors=54
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @36
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @36
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @68
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @68
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @68
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @68
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @68
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @138
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @138
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @227
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @227
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @227
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @227
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @337
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @455
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @513
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @622
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @736
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @736
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @736
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @756
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @835
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ט]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @835
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @835
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @835
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[י]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @873
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @878
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @902
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @968
[SHOTS] yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1084
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1111
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[יא]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @1111
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1120
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1142
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1175
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1269
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1273
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1284
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1518
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1578
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1618
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1702
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1724
[SHOTS] yd_91:   line 863 anchors=7
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @70
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @155
[SHOTS] yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91:   line 864 anchors=17
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @73
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @113
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @118
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @118
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @166
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @208
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @213
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @269
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[יב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @269
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @274
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-28 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @291
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @296
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @353
[SHOTS] yd_91:   line 865 anchors=4
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T130.9 R1161.0 B206.9 (w1117.0) link-anchor markers(6): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T210.9 R1161.0 B362.9 (w1117.0) link-anchor markers(13): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T366.9 R1161.0 B442.9 (w1117.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T446.9 R1161.0 B598.9 (w1117.0) link-anchor markers(28): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ט]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-28 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.5277777777777779 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T602.9 R1161.0 B1210.9 (w1117.0) link-anchor markers(53): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "[ח]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.76 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ט" class=link-anchor-4 scale=0.68 raised=yes, "[יא]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-1 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "[יב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "[יג]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "{טו}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] yd_91: on-screen paragraphs with link-anchor overlay markers=5
[SHOTS] yd_91: GAPS markers measured=88 asymmetric(>1px)=30 maxDiff=6.3px
[SHOTS] yd_91:   gap " מותרים (א) אלא {א" (א) gapBefore=9.4 gapAfter=9.4
[SHOTS] yd_91:   gap "(א) אלא {א} [א] [א" {א} gapBefore=9.4 gapAfter=5.7
[SHOTS] yd_91:   gap "אלא {א} [א] [א] שצ" [א] gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_91:   gap "{א} [א] [א] שצריך " [א] gapBefore=5.7 gapAfter=9.4
[SHOTS] yd_91:   gap "] שצריך (א) להדיח " (א) gapBefore=9.4 gapAfter=9.4
[SHOTS] yd_91:   gap "(ב) ב {א} [א] כל" {א} gapBefore=5.2 gapAfter=5.7
[SHOTS] yd_91:   gap ") ב {א} [א] כל מיד" [א] gapBefore=5.7 gapAfter=10.0
[SHOTS] yd_91:   gap "חה כגון (ב) להניח " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91:   gap "ור צונן [ב] אסור ל" [ב] gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91:   gap " לכתחלה (ב) דילמא " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91:   gap "לא הדחה {ב} [ב] [א" {ב} gapBefore=12.1 gapAfter=5.7
[SHOTS] yd_91:   gap "דחה {ב} [ב] [א] וד" [ב] gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_91:   gap "{ב} [ב] [א] ודוקא " [א] gapBefore=5.7 gapAfter=12.1
[SHOTS] yd_91:   gap "הגה (ג) {ג} [ג] (ג" {ג} gapBefore=4.8 gapAfter=4.8
[SHOTS] yd_91:   gap "{ג} [ג] (ג) ודוקא " (ג) gapBefore=5.5 gapAfter=7.7
[SHOTS] yd_91:   gap "שר רותח {ה} [ז] [ה" {ה} gapBefore=8.1 gapAfter=5.7
[SHOTS] yd_91:   gap "[ז] [ה] (ה) הכל אס" (ה) gapBefore=6.6 gapAfter=8.1
[SHOTS] yd_91:   gap "לב צונן (ו) [ו] [ה" (ו) gapBefore=8.8 gapAfter=5.7
[SHOTS] yd_91:   gap "[ו] [ה] (ז) קולף ה" (ז) gapBefore=5.7 gapAfter=8.8
[SHOTS] yd_91:   gap "ו] מותר {ד} {ח} [ז" {ד} gapBefore=8.5 gapAfter=5.7
[SHOTS] yd_91:   gap "לל כ"ט) [ז] (ט) וה" [ז] gapBefore=8.5 gapAfter=5.5
[SHOTS] yd_91:   gap ""ט) [ז] (ט) והחלב " (ט) gapBefore=5.5 gapAfter=8.5
[SHOTS] yd_91:   gap "מת מלחו {ה} (יא) ד" {ה} gapBefore=9.1 gapAfter=5.7
[SHOTS] yd_91:   gap "לחו {ה} (יא) דהיינו" (יא) gapBefore=5.7 gapAfter=9.1
[SHOTS] before/yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_91 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] yd_127: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה]
[SHOTS] yd_127: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
[SHOTS] yd_127: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=5690
[SHOTS] yd_127: book="שולחן ערוך, יורה דעה" top line index=1253 anchor=ReadingAnchor(1253+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5690
[SHOTS] yd_127:   line 1253 anchors=59
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @28
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @28
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @28
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @40
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @45
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @125
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @130
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @130
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @143
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @150
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @150
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @212
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @222
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @237
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @270
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @270
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @278
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @288
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @288
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @299
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @305
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @322
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @322
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @322
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @360
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @429
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @429
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @446
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @523
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @523
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @535
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @535
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @623
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @647
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @713
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @788
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @788
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @831
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @848
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @848
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @856
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @862
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @874
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @907
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @958
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1075
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1256
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @1338
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1338
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1471
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1477
[SHOTS] yd_127:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1518
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1622
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1622
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1664
[SHOTS] yd_127:   line 1254 anchors=10
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @90
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @149
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @215
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @235
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @252
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @252
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @357
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @357
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @357
[SHOTS] yd_127:   line 1255 anchors=42
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כ}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @25
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @31
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @38
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @50
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @50
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @102
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @105
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @168
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @206
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @223
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @229
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @275
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @311
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @320
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @330
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @362
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @453
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @456
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @498
[SHOTS] yd_127:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @540
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @586
[SHOTS] yd_127:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @591
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @615
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @649
[SHOTS] yd_127:     שולחן ערוך, אבן העזר => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @654
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @718
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @718
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @723
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ל)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @897
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @913
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @967
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @967
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @967
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(לא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @967
[SHOTS] yd_127:     תשובות הריב"ש => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1006
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ל}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1023
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(לב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1023
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1113
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1212
[SHOTS] yd_127:   line 1256 anchors=2
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127:   line 1257 anchors=0
[SHOTS] yd_127:   line 1258 anchors=0
[SHOTS] yd_127:   line 1259 anchors=17
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @62
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @73
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @90
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @90
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @114
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @142
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @152
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @212
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @237
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @245
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @268
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @320
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @320
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @392
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @396
[SHOTS] yd_127:   line 1260 anchors=24
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @61
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @61
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @61
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @80
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @105
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @105
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @105
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @105
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @121
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @163
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @202
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @223
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @223
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @248
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @276
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @276
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @295
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @360
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @457
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @507
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @537
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @636
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @653
[SHOTS] yd_127:   overlay paragraph rect=L44.0 T131.0 R1161.0 B739.0 (w1117.0) link-anchor markers(58): ["א" class=link-anchor-4 scale=0.68 raised=yes, "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "ד" class=link-anchor-4 scale=0.68 raised=yes, "(יז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{יד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{טו}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{טז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(כ)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{יז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] yd_127:   overlay paragraph rect=L44.0 T743.0 R1161.0 B895.0 (w1117.0) link-anchor markers(10): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "{יח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(כא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(כב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] yd_127: on-screen paragraphs with link-anchor overlay markers=2
[SHOTS] yd_127: GAPS markers measured=60 asymmetric(>1px)=30 maxDiff=5.0px
[SHOTS] yd_127:   gap "סך יינך {א} {א} (א" {א} gapBefore=9.7 gapAfter=5.7
[SHOTS] yd_127:   gap "ינך {א} {א} (א) אם" {א} gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_127:   gap "{א} {א} (א) אם הוא" (א) gapBefore=5.7 gapAfter=9.7
[SHOTS] yd_127:   gap "וא בידו (א) {ב} (ב" (א) gapBefore=9.7 gapAfter=5.7
[SHOTS] yd_127:   gap "ידו (א) {ב} (ב) נא" {ב} gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_127:   gap "(א) {ב} (ב) נאמן ב" (ב) gapBefore=5.7 gapAfter=9.7
[SHOTS] yd_127:   gap " לבעלים (ג) אם בפע" (ג) gapBefore=9.7 gapAfter=9.7
[SHOTS] yd_127:   gap "סך יינך (ד) נאמן ג" (ד) gapBefore=10.1 gapAfter=10.1
[SHOTS] yd_127:   gap " נאמן ג {ג} אפי' א" {ג} gapBefore=5.2 gapAfter=10.1
[SHOTS] yd_127:   gap "אם הבעל (ב) מכחישו" (ב) gapBefore=10.1 gapAfter=10.1
[SHOTS] yd_127:   gap " מכחישו {ד} (ה) אב" {ד} gapBefore=10.1 gapAfter=5.7
[SHOTS] yd_127:   gap "ישו {ד} (ה) אבל אם" (ה) gapBefore=5.7 gapAfter=10.1
[SHOTS] yd_127:   gap " אחר כך (ג) אינו נ" (ג) gapBefore=8.6 gapAfter=8.6
[SHOTS] yd_127:   gap "נו נאמן (ו) אם הבע" (ו) gapBefore=8.6 gapAfter=8.6
[SHOTS] yd_127:   gap " מכחישו {ה} (תוך כ" {ה} gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_127:   gap " האומר) {ו} (ז) או" {ו} gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_127:   gap "מר) {ו} (ז) או אומ" (ז) gapBefore=5.7 gapAfter=8.6
[SHOTS] yd_127:   gap "ודע {ז} (ט) אבל אם" (ט) gapBefore=5.7 gapAfter=7.4
[SHOTS] yd_127:   gap "יא: הגה (יא) (ה) {ח" (יא) gapBefore=7.4 gapAfter=5.5
[SHOTS] yd_127:   gap "יא) (ה) {ח} ומלמדי" {ח} gapBefore=4.8 gapAfter=7.4
[SHOTS] yd_127:   gap "ין אותו {ג} (יב) א" {ג} gapBefore=8.5 gapAfter=4.8
[SHOTS] yd_127:   gap "ותו {ג} (יב) אף על " (יב) gapBefore=4.8 gapAfter=8.5
[SHOTS] yd_127:   gap "עלים שם (יג) (ז) מה" (יג) gapBefore=6.8 gapAfter=5.5
[SHOTS] yd_127:   gap "שם (יג) (ז) מהני (" (ז) gapBefore=5.5 gapAfter=6.8
[SHOTS] before/yd_127 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_127 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_127 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] tur_oc_1: activeCommentators(before)=[בית יוסף, ב"ח, פרישה, דרישה]
[SHOTS] tur_oc_1: availableCommentators=8 matching=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה]
[SHOTS] tur_oc_1: activeCommentators(now)=[בית יוסף, ב"ח, פרישה, דרישה, דרכי משה] links loaded=3153
[SHOTS] tur_oc_1: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3153
[SHOTS] tur_oc_1:   line 13 anchors=64
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @1
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @82
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @87
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @99
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @118
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @134
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @280
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @302
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @302
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @377
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @381
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @464
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @464
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @590
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @636
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @636
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @641
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @746
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @804
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @804
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @809
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @828
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @888
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @888
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @913
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @913
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @931
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @931
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @931
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @935
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @1065
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1317
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @1317
[SHOTS] tur_oc_1:     דרכי משה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1349
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1498
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1553
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1703
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1703
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2050
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2050
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @2050
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2071
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @2081
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2087
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2094
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2094
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2157
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @2157
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @2258
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @2337
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2337
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2372
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2372
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @2372
[SHOTS] tur_oc_1:     דרכי משה => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2388
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @2418
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2577
[SHOTS] tur_oc_1:   line 14 anchors=0
[SHOTS] tur_oc_1:   line 15 anchors=27
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @1
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @29
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @119
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @186
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @186
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @291
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @367
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @422
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @422
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @518
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @529
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @687
[SHOTS] tur_oc_1:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @772
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @796
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @796
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @796
[SHOTS] tur_oc_1:     דרכי משה => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @802
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @881
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @881
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @941
[SHOTS] tur_oc_1:   line 16 anchors=0
[SHOTS] tur_oc_1:   line 17 anchors=58
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @10
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @10
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @19
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @34
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @96
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @172
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @192
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @223
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @223
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @258
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @258
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @258
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @291
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @333
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @333
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @333
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @377
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @386
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @412
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @412
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @412
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @508
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @508
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @584
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @609
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @609
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @649
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @649
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @684
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @684
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @684
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @709
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @727
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @761
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @807
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @807
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @948
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @954
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @976
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @988
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1013
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1013
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1039
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[כ]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1039
[SHOTS] tur_oc_1:   line 18 anchors=0
[SHOTS] tur_oc_1:   line 19 anchors=15
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @10
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @10
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @16
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @28
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @73
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @73
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @73
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @220
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @282
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @282
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @331
[SHOTS] tur_oc_1:   line 20 anchors=0
[SHOTS] tur_oc_1:   overlay paragraph rect=L44.0 T130.9 R1161.0 B1118.9 (w1117.0) link-anchor markers(58): ["[א]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[טו]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[טו]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[טז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[טז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[יח]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יט]" class=link-anchor-28 scale=0.76 raised=no(baseline)]
[SHOTS] tur_oc_1: on-screen paragraphs with link-anchor overlay markers=1
[SHOTS] tur_oc_1: GAPS markers measured=54 asymmetric(>1px)=28 maxDiff=5.4px
[SHOTS] tur_oc_1:   gap "[א] {א} יהודה " {א} gapBefore=5.7 gapAfter=8.1
[SHOTS] tur_oc_1:   gap " שבשמים (א) פרט [א" (א) gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "(א) פרט [א] ארבעה " [א] gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "א יתברך [ג] והתחיל" [ג] gapBefore=8.7 gapAfter=8.7
[SHOTS] tur_oc_1:   gap "עז כנמר [ב] לפי שה" [ב] gapBefore=8.7 gapAfter=8.7
[SHOTS] tur_oc_1:   gap "מלעיגין [ג] ואל תמ" [ג] gapBefore=8.6 gapAfter=8.6
[SHOTS] tur_oc_1:   gap "ת המצוה {ב} [ד] וכ" {ב} gapBefore=8.6 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "צוה {ב} [ד] וכן א"" [ד] gapBefore=5.7 gapAfter=8.6
[SHOTS] tur_oc_1:   gap "בשר ודם [ה] וכן (ב" [ה] gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "[ה] וכן (ב) הוא או" (ב) gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "א יתברך [ד] {ג} על" [ד] gapBefore=8.6 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ברך [ד] {ג} על כן " {ג} gapBefore=5.7 gapAfter=8.6
[SHOTS] tur_oc_1:   gap "ן העו"ג [ה] היה מח" [ה] gapBefore=10.8 gapAfter=10.8
[SHOTS] tur_oc_1:   gap "ים עליו {ד} [ו] וא" {ד} gapBefore=10.0 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ליו {ד} [ו] ואמר [" [ו] gapBefore=5.7 gapAfter=10.0
[SHOTS] tur_oc_1:   gap " גומרין [ח] (ג) וא" [ח] gapBefore=8.3 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "רין [ח] (ג) ואמר [" (ג) gapBefore=5.7 gapAfter=8.3
[SHOTS] tur_oc_1:   gap "בעבודתו [י] (ד) וא" [י] gapBefore=8.8 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "דתו [י] (ד) ואמר ר" (ד) gapBefore=5.7 gapAfter=8.8
[SHOTS] tur_oc_1:   gap " הרגלים {ה} [ח] שר" {ה} gapBefore=8.8 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "לים {ה} [ח] שרגליך" [ח] gapBefore=5.7 gapAfter=8.8
[SHOTS] tur_oc_1:   gap "ב ירוצו [ט] [יא] {" [ט] gapBefore=8.7 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ט] [יא] {ו} וכן (ה" {ו} gapBefore=5.7 gapAfter=8.7
[SHOTS] tur_oc_1:   gap "סעיף א] [יב] {ח} לכ" [יב] gapBefore=9.4 gapAfter=5.7
[SHOTS] before/tur_oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot tur_oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready tur_oc_1 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] dark=true
[SHOTS] yd_91_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה]
[SHOTS] yd_91_dark: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
[SHOTS] yd_91_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=8738
[SHOTS] yd_91_dark: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=8738
[SHOTS] yd_91_dark:   line 858 anchors=6
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @35
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @39
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @39
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @39
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @45
[SHOTS] yd_91_dark:   line 859 anchors=13
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @67
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @99
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @99
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @191
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @191
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91_dark:   line 860 anchors=4
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @32
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @43
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @57
[SHOTS] yd_91_dark:   line 861 anchors=28
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @20
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @78
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @87
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @87
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @87
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @96
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @101
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @107
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @172
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @182
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @192
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @197
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @197
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @197
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @197
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @197
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @244
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @249
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @272
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @315
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @348
[SHOTS] yd_91_dark:   line 862 anchors=54
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @36
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @36
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @68
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @68
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @68
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @68
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @68
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @138
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @138
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @227
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @227
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @227
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @227
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @337
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @455
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @513
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @622
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @736
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @736
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @736
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @756
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ט]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @835
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[י]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @873
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @878
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @902
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @968
[SHOTS] yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1084
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1111
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[יא]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @1111
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1120
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1142
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1175
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1269
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1273
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1284
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1518
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1578
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1618
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1702
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1724
[SHOTS] yd_91_dark:   line 863 anchors=7
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @70
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @155
[SHOTS] yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:   line 864 anchors=17
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @73
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @113
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @118
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @118
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @166
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @208
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @213
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @269
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[יב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @269
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @274
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-28 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @291
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @296
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @353
[SHOTS] yd_91_dark:   line 865 anchors=4
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T130.9 R1161.0 B206.9 (w1117.0) link-anchor markers(6): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T210.9 R1161.0 B362.9 (w1117.0) link-anchor markers(13): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T366.9 R1161.0 B442.9 (w1117.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T446.9 R1161.0 B598.9 (w1117.0) link-anchor markers(28): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ט]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-28 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.5277777777777779 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T602.9 R1161.0 B1210.9 (w1117.0) link-anchor markers(53): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "[ח]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.76 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ט" class=link-anchor-4 scale=0.68 raised=yes, "[יא]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-1 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "[יב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "[יג]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "{טו}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] yd_91_dark: on-screen paragraphs with link-anchor overlay markers=5
[SHOTS] yd_91_dark: GAPS markers measured=88 asymmetric(>1px)=30 maxDiff=6.3px
[SHOTS] yd_91_dark:   gap " מותרים (א) אלא {א" (א) gapBefore=9.4 gapAfter=9.4
[SHOTS] yd_91_dark:   gap "(א) אלא {א} [א] [א" {א} gapBefore=9.4 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "אלא {א} [א] [א] שצ" [א] gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "{א} [א] [א] שצריך " [א] gapBefore=5.7 gapAfter=9.4
[SHOTS] yd_91_dark:   gap "] שצריך (א) להדיח " (א) gapBefore=9.4 gapAfter=9.4
[SHOTS] yd_91_dark:   gap "(ב) ב {א} [א] כל" {א} gapBefore=5.2 gapAfter=5.7
[SHOTS] yd_91_dark:   gap ") ב {א} [א] כל מיד" [א] gapBefore=5.7 gapAfter=10.0
[SHOTS] yd_91_dark:   gap "חה כגון (ב) להניח " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91_dark:   gap "ור צונן [ב] אסור ל" [ב] gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91_dark:   gap " לכתחלה (ב) דילמא " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91_dark:   gap "לא הדחה {ב} [ב] [א" {ב} gapBefore=12.1 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "דחה {ב} [ב] [א] וד" [ב] gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "{ב} [ב] [א] ודוקא " [א] gapBefore=5.7 gapAfter=12.1
[SHOTS] yd_91_dark:   gap "הגה (ג) {ג} [ג] (ג" {ג} gapBefore=4.8 gapAfter=4.8
[SHOTS] yd_91_dark:   gap "{ג} [ג] (ג) ודוקא " (ג) gapBefore=5.5 gapAfter=7.7
[SHOTS] yd_91_dark:   gap "שר רותח {ה} [ז] [ה" {ה} gapBefore=8.1 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "[ז] [ה] (ה) הכל אס" (ה) gapBefore=6.6 gapAfter=8.1
[SHOTS] yd_91_dark:   gap "לב צונן (ו) [ו] [ה" (ו) gapBefore=8.8 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "[ו] [ה] (ז) קולף ה" (ז) gapBefore=5.7 gapAfter=8.8
[SHOTS] yd_91_dark:   gap "ו] מותר {ד} {ח} [ז" {ד} gapBefore=8.5 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "לל כ"ט) [ז] (ט) וה" [ז] gapBefore=8.5 gapAfter=5.5
[SHOTS] yd_91_dark:   gap ""ט) [ז] (ט) והחלב " (ט) gapBefore=5.5 gapAfter=8.5
[SHOTS] yd_91_dark:   gap "מת מלחו {ה} (יא) ד" {ה} gapBefore=9.1 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "לחו {ה} (יא) דהיינו" (יא) gapBefore=5.7 gapAfter=9.1
[SHOTS] before/yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_91_dark window=1280x800 view=1280x800 dpr=1.0
[SHOTS] yd_127_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה]
[SHOTS] yd_127_dark: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
[SHOTS] yd_127_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=5690
[SHOTS] yd_127_dark: book="שולחן ערוך, יורה דעה" top line index=1253 anchor=ReadingAnchor(1253+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5690
[SHOTS] yd_127_dark:   line 1253 anchors=59
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @28
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @28
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @28
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @40
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @45
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @125
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @130
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @130
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @143
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @150
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @150
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @212
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @222
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @237
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @270
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @270
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @278
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @288
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @288
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @299
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @305
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @322
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @322
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @322
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @360
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @429
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @429
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @446
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @523
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @523
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @535
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @535
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @623
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @647
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @713
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @788
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @788
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @831
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @848
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @848
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @856
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @862
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @874
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @907
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @958
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1075
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1256
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @1338
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1338
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1471
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1477
[SHOTS] yd_127_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1518
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1622
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1622
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1664
[SHOTS] yd_127_dark:   line 1254 anchors=10
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @90
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @149
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @215
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @235
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @252
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @252
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @357
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @357
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @357
[SHOTS] yd_127_dark:   line 1255 anchors=42
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כ}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @25
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @31
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @38
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @50
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @50
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @102
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @105
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @168
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @206
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @223
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @229
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @275
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @311
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @320
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @330
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @362
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @453
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @456
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @498
[SHOTS] yd_127_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @540
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @586
[SHOTS] yd_127_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @591
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @615
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @649
[SHOTS] yd_127_dark:     שולחן ערוך, אבן העזר => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @654
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @718
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @718
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @723
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ל)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @897
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @913
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @967
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @967
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @967
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(לא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @967
[SHOTS] yd_127_dark:     תשובות הריב"ש => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1006
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ל}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1023
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(לב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1023
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1113
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1212
[SHOTS] yd_127_dark:   line 1256 anchors=2
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:   line 1257 anchors=0
[SHOTS] yd_127_dark:   line 1258 anchors=0
[SHOTS] yd_127_dark:   line 1259 anchors=17
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @62
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @73
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @90
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @90
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @114
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @142
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @152
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @212
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @237
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @245
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @268
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @320
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @320
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @392
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @396
[SHOTS] yd_127_dark:   line 1260 anchors=24
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @61
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @61
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @61
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @80
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @105
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @105
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @105
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @105
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @121
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @163
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @202
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @223
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @223
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @248
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @276
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @276
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @295
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @360
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @457
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @507
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @537
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @636
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @653
[SHOTS] yd_127_dark:   overlay paragraph rect=L44.0 T131.0 R1161.0 B739.0 (w1117.0) link-anchor markers(58): ["א" class=link-anchor-4 scale=0.68 raised=yes, "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "ד" class=link-anchor-4 scale=0.68 raised=yes, "(יז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{יד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{טו}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{טז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(כ)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{יז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] yd_127_dark:   overlay paragraph rect=L44.0 T743.0 R1161.0 B895.0 (w1117.0) link-anchor markers(10): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "{יח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(כא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(כב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] yd_127_dark: on-screen paragraphs with link-anchor overlay markers=2
[SHOTS] yd_127_dark: GAPS markers measured=60 asymmetric(>1px)=30 maxDiff=5.0px
[SHOTS] yd_127_dark:   gap "סך יינך {א} {א} (א" {א} gapBefore=9.7 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "ינך {א} {א} (א) אם" {א} gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "{א} {א} (א) אם הוא" (א) gapBefore=5.7 gapAfter=9.7
[SHOTS] yd_127_dark:   gap "וא בידו (א) {ב} (ב" (א) gapBefore=9.7 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "ידו (א) {ב} (ב) נא" {ב} gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "(א) {ב} (ב) נאמן ב" (ב) gapBefore=5.7 gapAfter=9.7
[SHOTS] yd_127_dark:   gap " לבעלים (ג) אם בפע" (ג) gapBefore=9.7 gapAfter=9.7
[SHOTS] yd_127_dark:   gap "סך יינך (ד) נאמן ג" (ד) gapBefore=10.1 gapAfter=10.1
[SHOTS] yd_127_dark:   gap " נאמן ג {ג} אפי' א" {ג} gapBefore=5.2 gapAfter=10.1
[SHOTS] yd_127_dark:   gap "אם הבעל (ב) מכחישו" (ב) gapBefore=10.1 gapAfter=10.1
[SHOTS] yd_127_dark:   gap " מכחישו {ד} (ה) אב" {ד} gapBefore=10.1 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "ישו {ד} (ה) אבל אם" (ה) gapBefore=5.7 gapAfter=10.1
[SHOTS] yd_127_dark:   gap " אחר כך (ג) אינו נ" (ג) gapBefore=8.6 gapAfter=8.6
[SHOTS] yd_127_dark:   gap "נו נאמן (ו) אם הבע" (ו) gapBefore=8.6 gapAfter=8.6
[SHOTS] yd_127_dark:   gap " מכחישו {ה} (תוך כ" {ה} gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_127_dark:   gap " האומר) {ו} (ז) או" {ו} gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "מר) {ו} (ז) או אומ" (ז) gapBefore=5.7 gapAfter=8.6
[SHOTS] yd_127_dark:   gap "ודע {ז} (ט) אבל אם" (ט) gapBefore=5.7 gapAfter=7.4
[SHOTS] yd_127_dark:   gap "יא: הגה (יא) (ה) {ח" (יא) gapBefore=7.4 gapAfter=5.5
[SHOTS] yd_127_dark:   gap "יא) (ה) {ח} ומלמדי" {ח} gapBefore=4.8 gapAfter=7.4
[SHOTS] yd_127_dark:   gap "ין אותו {ג} (יב) א" {ג} gapBefore=8.5 gapAfter=4.8
[SHOTS] yd_127_dark:   gap "ותו {ג} (יב) אף על " (יב) gapBefore=4.8 gapAfter=8.5
[SHOTS] yd_127_dark:   gap "עלים שם (יג) (ז) מה" (יג) gapBefore=6.8 gapAfter=5.5
[SHOTS] yd_127_dark:   gap "שם (יג) (ז) מהני (" (ז) gapBefore=5.5 gapAfter=6.8
[SHOTS] before/yd_127_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_127_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_127_dark window=1280x800 view=1280x800 dpr=1.0
[SHOTS] finished
```
## watch.log before
```
19:12:19 watching /root/shots_before
19:15:51 captured yd_91 wid=8388611 size=1280x800
19:16:05 captured yd_127 wid=8388611 size=1280x800
19:16:27 captured tur_oc_1 wid=8388611 size=1280x800
19:16:44 captured yd_91_dark wid=8388611 size=1280x800
19:16:57 captured yd_127_dark wid=8388611 size=1280x800
19:17:00 finished
```
## [SHOTS] log — after
```
[SHOTS] phase=after lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
[SHOTS] after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] book "שולחן ערוך, יורה דעה": matches=1 ids=[383]
[SHOTS] book "טור": matches=1 ids=[380]
[SHOTS] yd_91: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה]
[SHOTS] yd_91: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
[SHOTS] yd_91: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=8738
[SHOTS] yd_91: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=8738
[SHOTS] yd_91:   line 858 anchors=6
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @35
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @39
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @39
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @39
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @45
[SHOTS] yd_91:   line 859 anchors=13
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @67
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @99
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @99
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @191
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @191
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91:   line 860 anchors=4
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @32
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @43
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @57
[SHOTS] yd_91:   line 861 anchors=28
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @20
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @78
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @87
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-27 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @87
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @87
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @96
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-31 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @101
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @107
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @172
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @172
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @182
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @192
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @197
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-31 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @197
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @197
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @197
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @197
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @244
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @249
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @272
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @315
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @348
[SHOTS] yd_91:   line 862 anchors=54
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @36
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @36
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @68
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @68
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @68
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-31 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @68
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @68
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @138
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @138
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @227
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @227
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @227
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @227
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @337
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @455
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @513
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @622
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @736
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @736
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @736
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @756
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @835
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ט]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @835
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @835
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @835
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[י]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @873
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @878
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @902
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @968
[SHOTS] yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1084
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-31 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @1111
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[יא]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @1111
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1120
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1142
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-31 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @1175
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1269
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-31 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @1273
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1284
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1518
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1578
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1618
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1702
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1724
[SHOTS] yd_91:   line 863 anchors=7
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @70
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @155
[SHOTS] yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91:   line 864 anchors=17
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @73
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @113
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-31 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @118
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @118
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-31 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @166
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @208
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @213
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @269
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[יב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @269
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @274
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-27 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @291
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @296
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @353
[SHOTS] yd_91:   line 865 anchors=4
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T130.9 R1161.0 B206.9 (w1117.0) link-anchor markers(6): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T210.9 R1161.0 B362.9 (w1117.0) link-anchor markers(13): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T366.9 R1161.0 B442.9 (w1117.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T446.9 R1161.0 B598.9 (w1117.0) link-anchor markers(28): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ו}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.5277777777777779 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T602.9 R1161.0 B1210.9 (w1117.0) link-anchor markers(53): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "[ח]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.76 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ט" class=link-anchor-4 scale=0.68 raised=yes, "[יא]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-1 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "[יב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{י}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{יא}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{יב}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "[יג]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "{טו}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] yd_91: on-screen paragraphs with link-anchor overlay markers=5
[SHOTS] yd_91: GAPS markers measured=88 asymmetric(>1px)=30 maxDiff=6.3px
[SHOTS] yd_91:   gap " מותרים (א) אלא {א" (א) gapBefore=9.3 gapAfter=9.3
[SHOTS] yd_91:   gap "(א) אלא {א} [א] [א" {א} gapBefore=9.3 gapAfter=5.6
[SHOTS] yd_91:   gap "אלא {א} [א] [א] שצ" [א] gapBefore=5.6 gapAfter=5.6
[SHOTS] yd_91:   gap "{א} [א] [א] שצריך " [א] gapBefore=5.6 gapAfter=9.3
[SHOTS] yd_91:   gap "] שצריך (א) להדיח " (א) gapBefore=9.3 gapAfter=9.3
[SHOTS] yd_91:   gap "(ב) ב {א} [א] כל" {א} gapBefore=5.2 gapAfter=5.7
[SHOTS] yd_91:   gap ") ב {א} [א] כל מיד" [א] gapBefore=5.7 gapAfter=10.0
[SHOTS] yd_91:   gap "חה כגון (ב) להניח " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91:   gap "ור צונן [ב] אסור ל" [ב] gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91:   gap " לכתחלה (ב) דילמא " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91:   gap "לא הדחה {ב} [ב] [א" {ב} gapBefore=12.1 gapAfter=5.7
[SHOTS] yd_91:   gap "דחה {ב} [ב] [א] וד" [ב] gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_91:   gap "{ב} [ב] [א] ודוקא " [א] gapBefore=5.7 gapAfter=12.1
[SHOTS] yd_91:   gap "הגה (ג) {ג} [ג] (ג" {ג} gapBefore=4.8 gapAfter=4.8
[SHOTS] yd_91:   gap "{ג} [ג] (ג) ודוקא " (ג) gapBefore=5.5 gapAfter=7.7
[SHOTS] yd_91:   gap "שר רותח {ה} [ז] [ה" {ה} gapBefore=8.0 gapAfter=5.6
[SHOTS] yd_91:   gap "[ז] [ה] (ה) הכל אס" (ה) gapBefore=6.6 gapAfter=8.0
[SHOTS] yd_91:   gap "לב צונן (ו) [ו] [ה" (ו) gapBefore=8.8 gapAfter=5.7
[SHOTS] yd_91:   gap "[ו] [ה] (ז) קולף ה" (ז) gapBefore=5.7 gapAfter=8.8
[SHOTS] yd_91:   gap "ו] מותר {ד} {ח} [ז" {ד} gapBefore=8.3 gapAfter=5.7
[SHOTS] yd_91:   gap "לל כ"ט) [ז] (ט) וה" [ז] gapBefore=8.3 gapAfter=5.5
[SHOTS] yd_91:   gap ""ט) [ז] (ט) והחלב " (ט) gapBefore=5.5 gapAfter=8.3
[SHOTS] yd_91:   gap "מת מלחו {ה} (יא) ד" {ה} gapBefore=9.0 gapAfter=5.7
[SHOTS] yd_91:   gap "לחו {ה} (יא) דהיינו" (יא) gapBefore=5.7 gapAfter=9.0
[SHOTS] after/yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_91 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] yd_127: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה]
[SHOTS] yd_127: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
[SHOTS] yd_127: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=5690
[SHOTS] yd_127: book="שולחן ערוך, יורה דעה" top line index=1253 anchor=ReadingAnchor(1253+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5690
[SHOTS] yd_127:   line 1253 anchors=59
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @28
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @28
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @28
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @40
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @45
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @125
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @130
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @130
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @143
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @150
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @150
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @212
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @222
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @237
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @270
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @270
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @278
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @288
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @288
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @299
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @305
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @322
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @322
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @322
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @360
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @429
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @429
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @446
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @523
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @523
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @535
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @535
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @623
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @647
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @713
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @788
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @788
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @831
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @848
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @848
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @856
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @862
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @874
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @907
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @958
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1075
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1256
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @1338
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1338
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1471
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1477
[SHOTS] yd_127:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1518
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1622
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1622
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1664
[SHOTS] yd_127:   line 1254 anchors=10
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @90
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-31 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @149
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @215
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @235
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @252
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @252
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @357
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @357
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @357
[SHOTS] yd_127:   line 1255 anchors=42
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כ}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @25
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @31
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @38
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @50
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @50
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @102
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @105
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @168
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @206
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @223
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @229
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @275
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @311
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-31 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @320
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @330
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @362
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @453
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @456
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @498
[SHOTS] yd_127:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @540
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @586
[SHOTS] yd_127:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @591
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @615
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @649
[SHOTS] yd_127:     שולחן ערוך, אבן העזר => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @654
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @718
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @718
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @723
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ל)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @897
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @913
[SHOTS] yd_127:     חוות דעת ביאורים => class=link-anchor-31 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @967
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @967
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @967
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(לא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @967
[SHOTS] yd_127:     תשובות הריב"ש => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1006
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ל}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1023
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(לב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1023
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1113
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1212
[SHOTS] yd_127:   line 1256 anchors=2
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127:   line 1257 anchors=0
[SHOTS] yd_127:   line 1258 anchors=0
[SHOTS] yd_127:   line 1259 anchors=17
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @62
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @73
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @90
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @90
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @114
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @142
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @152
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @212
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @237
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @245
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @268
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @320
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @320
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @392
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @396
[SHOTS] yd_127:   line 1260 anchors=24
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @61
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @61
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @61
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @80
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @105
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @105
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @105
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @105
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @121
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @163
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @202
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @223
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @223
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @248
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @276
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @276
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @295
[SHOTS] yd_127:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @360
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @457
[SHOTS] yd_127:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @507
[SHOTS] yd_127:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @537
[SHOTS] yd_127:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @636
[SHOTS] yd_127:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @653
[SHOTS] yd_127:   overlay paragraph rect=L44.0 T131.0 R1161.0 B739.0 (w1117.0) link-anchor markers(58): ["א" class=link-anchor-4 scale=0.68 raised=yes, "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "ד" class=link-anchor-4 scale=0.68 raised=yes, "(יז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{יד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{טו}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{טז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(כ)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{יז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] yd_127:   overlay paragraph rect=L44.0 T743.0 R1161.0 B895.0 (w1117.0) link-anchor markers(10): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "{יח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(כא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(כב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] yd_127: on-screen paragraphs with link-anchor overlay markers=2
[SHOTS] yd_127: GAPS markers measured=60 asymmetric(>1px)=30 maxDiff=5.0px
[SHOTS] yd_127:   gap "סך יינך {א} {א} (א" {א} gapBefore=9.6 gapAfter=5.7
[SHOTS] yd_127:   gap "ינך {א} {א} (א) אם" {א} gapBefore=5.7 gapAfter=5.6
[SHOTS] yd_127:   gap "{א} {א} (א) אם הוא" (א) gapBefore=5.6 gapAfter=9.6
[SHOTS] yd_127:   gap "וא בידו (א) {ב} (ב" (א) gapBefore=9.6 gapAfter=5.7
[SHOTS] yd_127:   gap "ידו (א) {ב} (ב) נא" {ב} gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_127:   gap "(א) {ב} (ב) נאמן ב" (ב) gapBefore=5.7 gapAfter=9.6
[SHOTS] yd_127:   gap " לבעלים (ג) אם בפע" (ג) gapBefore=9.6 gapAfter=9.6
[SHOTS] yd_127:   gap "סך יינך (ד) נאמן ג" (ד) gapBefore=10.1 gapAfter=10.1
[SHOTS] yd_127:   gap " נאמן ג {ג} אפי' א" {ג} gapBefore=5.2 gapAfter=10.1
[SHOTS] yd_127:   gap "אם הבעל (ב) מכחישו" (ב) gapBefore=10.1 gapAfter=10.1
[SHOTS] yd_127:   gap " מכחישו {ד} (ה) אב" {ד} gapBefore=10.1 gapAfter=5.7
[SHOTS] yd_127:   gap "ישו {ד} (ה) אבל אם" (ה) gapBefore=5.7 gapAfter=10.1
[SHOTS] yd_127:   gap " אחר כך (ג) אינו נ" (ג) gapBefore=8.6 gapAfter=8.6
[SHOTS] yd_127:   gap "נו נאמן (ו) אם הבע" (ו) gapBefore=8.6 gapAfter=8.6
[SHOTS] yd_127:   gap " מכחישו {ה} (תוך כ" {ה} gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_127:   gap " האומר) {ו} (ז) או" {ו} gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_127:   gap "מר) {ו} (ז) או אומ" (ז) gapBefore=5.7 gapAfter=8.6
[SHOTS] yd_127:   gap "ודע {ז} (ט) אבל אם" (ט) gapBefore=5.7 gapAfter=7.4
[SHOTS] yd_127:   gap "יא: הגה (יא) (ה) {ח" (יא) gapBefore=7.4 gapAfter=5.5
[SHOTS] yd_127:   gap "יא) (ה) {ח} ומלמדי" {ח} gapBefore=4.8 gapAfter=7.4
[SHOTS] yd_127:   gap "ין אותו {ג} (יב) א" {ג} gapBefore=8.4 gapAfter=4.7
[SHOTS] yd_127:   gap "ותו {ג} (יב) אף על " (יב) gapBefore=4.7 gapAfter=8.4
[SHOTS] yd_127:   gap "עלים שם (יג) (ז) מה" (יג) gapBefore=6.8 gapAfter=5.5
[SHOTS] yd_127:   gap "שם (יג) (ז) מהני (" (ז) gapBefore=5.5 gapAfter=6.8
[SHOTS] after/yd_127 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_127 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_127 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] tur_oc_1: activeCommentators(before)=[בית יוסף, ב"ח, פרישה, דרישה, דרכי משה]
[SHOTS] tur_oc_1: availableCommentators=8 matching=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה]
[SHOTS] tur_oc_1: activeCommentators(now)=[בית יוסף, ב"ח, פרישה, דרישה, דרכי משה] links loaded=3153
[SHOTS] tur_oc_1: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3153
[SHOTS] tur_oc_1:   line 13 anchors=64
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @1
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @82
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @99
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @118
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @134
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @280
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @302
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @302
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @377
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @381
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @464
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @464
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @590
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @636
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @636
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @641
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @746
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @804
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @804
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @809
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @828
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @888
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @888
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @913
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @913
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @931
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @931
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @931
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @935
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @1065
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1317
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @1317
[SHOTS] tur_oc_1:     דרכי משה => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1349
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1498
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1553
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1703
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1703
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2050
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2050
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @2050
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2071
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @2081
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2087
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2094
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2094
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2157
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @2157
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @2258
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @2337
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2337
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @2372
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2372
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @2372
[SHOTS] tur_oc_1:     דרכי משה => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2388
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @2418
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2577
[SHOTS] tur_oc_1:   line 14 anchors=0
[SHOTS] tur_oc_1:   line 15 anchors=27
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @1
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @29
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @119
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @186
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @186
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @291
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @367
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @422
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @422
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @518
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @529
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @687
[SHOTS] tur_oc_1:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @772
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @796
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @796
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @796
[SHOTS] tur_oc_1:     דרכי משה => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @802
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @881
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @881
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @941
[SHOTS] tur_oc_1:   line 16 anchors=0
[SHOTS] tur_oc_1:   line 17 anchors=58
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @10
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @10
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @19
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @34
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @172
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @192
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @223
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @223
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @258
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @258
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @258
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @291
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @333
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @333
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @333
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @377
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @412
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @412
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @412
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @508
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @508
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @584
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @609
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @609
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @649
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @649
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @684
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @684
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @684
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @709
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @727
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @761
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @807
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @948
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @954
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @976
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @988
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[יט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1013
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1013
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1039
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[כ]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1039
[SHOTS] tur_oc_1:   line 18 anchors=0
[SHOTS] tur_oc_1:   line 19 anchors=15
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @10
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @10
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @28
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @73
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @73
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @73
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @220
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @282
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @282
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @331
[SHOTS] tur_oc_1:   line 20 anchors=0
[SHOTS] tur_oc_1:   overlay paragraph rect=L44.0 T130.9 R1161.0 B1118.9 (w1117.0) link-anchor markers(58): ["[א]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-32 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טו]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-32 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.76 raised=no(baseline)]
[SHOTS] tur_oc_1: on-screen paragraphs with link-anchor overlay markers=1
[SHOTS] tur_oc_1: GAPS markers measured=54 asymmetric(>1px)=28 maxDiff=5.6px
[SHOTS] tur_oc_1:   gap "[א] {א} יהודה " {א} gapBefore=5.7 gapAfter=8.1
[SHOTS] tur_oc_1:   gap " שבשמים (א) פרט (א" (א) gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "(א) פרט (א) ארבעה " (א) gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "א יתברך [ג] והתחיל" [ג] gapBefore=8.7 gapAfter=8.7
[SHOTS] tur_oc_1:   gap "עז כנמר (ב) לפי שה" (ב) gapBefore=8.7 gapAfter=8.7
[SHOTS] tur_oc_1:   gap "מלעיגין (ג) ואל תמ" (ג) gapBefore=8.6 gapAfter=8.6
[SHOTS] tur_oc_1:   gap "ת המצוה {ב} (ד) וכ" {ב} gapBefore=8.6 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "צוה {ב} (ד) וכן א"" (ד) gapBefore=5.7 gapAfter=8.6
[SHOTS] tur_oc_1:   gap "בשר ודם (ה) וכן (ב" (ה) gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "(ה) וכן (ב) הוא או" (ב) gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "א יתברך [ד] {ג} על" [ד] gapBefore=8.6 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ברך [ד] {ג} על כן " {ג} gapBefore=5.7 gapAfter=8.6
[SHOTS] tur_oc_1:   gap "ן העו"ג [ה] היה מח" [ה] gapBefore=10.8 gapAfter=10.8
[SHOTS] tur_oc_1:   gap "ים עליו {ד} (ו) וא" {ד} gapBefore=10.0 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ליו {ד} (ו) ואמר [" (ו) gapBefore=5.7 gapAfter=10.0
[SHOTS] tur_oc_1:   gap " גומרין [ח] (ג) וא" [ח] gapBefore=8.2 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "רין [ח] (ג) ואמר (" (ג) gapBefore=5.7 gapAfter=8.2
[SHOTS] tur_oc_1:   gap "בעבודתו [י] (ד) וא" [י] gapBefore=8.8 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "דתו [י] (ד) ואמר ר" (ד) gapBefore=5.7 gapAfter=8.8
[SHOTS] tur_oc_1:   gap " הרגלים {ה} (ח) שר" {ה} gapBefore=8.8 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "לים {ה} (ח) שרגליך" (ח) gapBefore=5.7 gapAfter=8.8
[SHOTS] tur_oc_1:   gap "ב ירוצו (ט) [יא] {" (ט) gapBefore=8.8 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "ט) [יא] {ו} וכן (ה" {ו} gapBefore=5.7 gapAfter=8.8
[SHOTS] tur_oc_1:   gap "סעיף א] [יב] {ח} לכ" [יב] gapBefore=9.4 gapAfter=5.7
[SHOTS] after/tur_oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot tur_oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready tur_oc_1 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] dark=true
[SHOTS] yd_91_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה]
[SHOTS] yd_91_dark: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
[SHOTS] yd_91_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=8738
[SHOTS] yd_91_dark: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=8738
[SHOTS] yd_91_dark:   line 858 anchors=6
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @35
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @39
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @39
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @39
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @45
[SHOTS] yd_91_dark:   line 859 anchors=13
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @67
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @99
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @99
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @191
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @191
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91_dark:   line 860 anchors=4
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @32
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @43
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @57
[SHOTS] yd_91_dark:   line 861 anchors=28
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @20
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @78
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @87
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-27 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @87
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @87
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @96
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @101
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @107
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @172
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @182
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @192
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @197
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @197
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @197
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @197
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @197
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @244
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @249
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @272
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @315
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @348
[SHOTS] yd_91_dark:   line 862 anchors=54
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @36
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @36
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @68
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @68
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @68
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @68
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @68
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @138
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @138
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @227
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @227
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @227
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @227
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @337
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @455
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @513
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @622
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @736
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @736
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @736
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @756
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ט]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @835
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[י]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @873
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @878
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @902
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @968
[SHOTS] yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1084
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @1111
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[יא]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @1111
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1120
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1142
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @1175
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1269
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @1273
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1284
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1518
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-28 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1578
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1618
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1702
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1724
[SHOTS] yd_91_dark:   line 863 anchors=7
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @70
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @155
[SHOTS] yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:   line 864 anchors=17
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @73
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @113
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @118
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @118
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @166
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @208
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @213
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @269
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[יב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @269
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @274
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-27 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @291
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @296
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @353
[SHOTS] yd_91_dark:   line 865 anchors=4
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T130.9 R1161.0 B206.9 (w1117.0) link-anchor markers(6): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T210.9 R1161.0 B362.9 (w1117.0) link-anchor markers(13): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T366.9 R1161.0 B442.9 (w1117.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T446.9 R1161.0 B598.9 (w1117.0) link-anchor markers(28): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ו}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.5277777777777779 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T602.9 R1161.0 B1210.9 (w1117.0) link-anchor markers(53): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-28 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "[ח]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.76 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ט" class=link-anchor-4 scale=0.68 raised=yes, "[יא]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-1 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "[יב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{י}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{יא}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{יב}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "[יג]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-28 scale=0.6333333333333334 raised=no(baseline), "{טו}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] yd_91_dark: on-screen paragraphs with link-anchor overlay markers=5
[SHOTS] yd_91_dark: GAPS markers measured=88 asymmetric(>1px)=30 maxDiff=6.3px
[SHOTS] yd_91_dark:   gap " מותרים (א) אלא {א" (א) gapBefore=9.3 gapAfter=9.3
[SHOTS] yd_91_dark:   gap "(א) אלא {א} [א] [א" {א} gapBefore=9.3 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "אלא {א} [א] [א] שצ" [א] gapBefore=5.6 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "{א} [א] [א] שצריך " [א] gapBefore=5.6 gapAfter=9.3
[SHOTS] yd_91_dark:   gap "] שצריך (א) להדיח " (א) gapBefore=9.3 gapAfter=9.3
[SHOTS] yd_91_dark:   gap "(ב) ב {א} [א] כל" {א} gapBefore=5.2 gapAfter=5.7
[SHOTS] yd_91_dark:   gap ") ב {א} [א] כל מיד" [א] gapBefore=5.7 gapAfter=10.0
[SHOTS] yd_91_dark:   gap "חה כגון (ב) להניח " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91_dark:   gap "ור צונן [ב] אסור ל" [ב] gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91_dark:   gap " לכתחלה (ב) דילמא " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91_dark:   gap "לא הדחה {ב} [ב] [א" {ב} gapBefore=12.1 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "דחה {ב} [ב] [א] וד" [ב] gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "{ב} [ב] [א] ודוקא " [א] gapBefore=5.7 gapAfter=12.1
[SHOTS] yd_91_dark:   gap "הגה (ג) {ג} [ג] (ג" {ג} gapBefore=4.8 gapAfter=4.8
[SHOTS] yd_91_dark:   gap "{ג} [ג] (ג) ודוקא " (ג) gapBefore=5.5 gapAfter=7.7
[SHOTS] yd_91_dark:   gap "שר רותח {ה} [ז] [ה" {ה} gapBefore=8.0 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "[ז] [ה] (ה) הכל אס" (ה) gapBefore=6.6 gapAfter=8.0
[SHOTS] yd_91_dark:   gap "לב צונן (ו) [ו] [ה" (ו) gapBefore=8.8 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "[ו] [ה] (ז) קולף ה" (ז) gapBefore=5.7 gapAfter=8.8
[SHOTS] yd_91_dark:   gap "ו] מותר {ד} {ח} [ז" {ד} gapBefore=8.3 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "לל כ"ט) [ז] (ט) וה" [ז] gapBefore=8.3 gapAfter=5.5
[SHOTS] yd_91_dark:   gap ""ט) [ז] (ט) והחלב " (ט) gapBefore=5.5 gapAfter=8.3
[SHOTS] yd_91_dark:   gap "מת מלחו {ה} (יא) ד" {ה} gapBefore=9.0 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "לחו {ה} (יא) דהיינו" (יא) gapBefore=5.7 gapAfter=9.0
[SHOTS] after/yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_91_dark window=1280x800 view=1280x800 dpr=1.0
[SHOTS] yd_127_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה]
[SHOTS] yd_127_dark: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
[SHOTS] yd_127_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=5690
[SHOTS] yd_127_dark: book="שולחן ערוך, יורה דעה" top line index=1253 anchor=ReadingAnchor(1253+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5690
[SHOTS] yd_127_dark:   line 1253 anchors=59
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @28
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @28
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @28
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @40
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @45
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @125
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @130
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @130
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @143
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @150
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @150
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @212
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @222
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @237
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @270
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @270
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @278
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @288
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @288
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @299
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @305
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @322
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @322
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @322
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @360
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @429
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @429
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @446
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @523
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @523
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @535
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @535
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @623
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @647
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @713
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @788
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @788
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @831
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @848
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @848
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @856
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @862
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @874
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @907
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @958
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1075
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1256
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @1338
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1338
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1471
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1477
[SHOTS] yd_127_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1518
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1622
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1622
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1664
[SHOTS] yd_127_dark:   line 1254 anchors=10
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @90
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @149
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @215
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @235
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @252
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @252
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @357
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @357
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @357
[SHOTS] yd_127_dark:   line 1255 anchors=42
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כ}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @25
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @31
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @38
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @50
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @50
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @102
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @105
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @168
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @206
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @223
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @229
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @275
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @311
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @320
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @330
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @362
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @453
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @456
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @498
[SHOTS] yd_127_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @540
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @586
[SHOTS] yd_127_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @591
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @615
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @649
[SHOTS] yd_127_dark:     שולחן ערוך, אבן העזר => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @654
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @718
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @718
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @723
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ל)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @897
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @913
[SHOTS] yd_127_dark:     חוות דעת ביאורים => class=link-anchor-31 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @967
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{כט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @967
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @967
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(לא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @967
[SHOTS] yd_127_dark:     תשובות הריב"ש => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1006
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ל}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1023
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(לב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1023
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1113
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1212
[SHOTS] yd_127_dark:   line 1256 anchors=2
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{לג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:   line 1257 anchors=0
[SHOTS] yd_127_dark:   line 1258 anchors=0
[SHOTS] yd_127_dark:   line 1259 anchors=17
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @62
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @73
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @90
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @90
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @114
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @142
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @152
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @212
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @237
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @245
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @268
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @320
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @320
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @392
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @396
[SHOTS] yd_127_dark:   line 1260 anchors=24
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @61
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @61
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @61
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @80
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @105
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @105
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @105
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @105
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @121
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @163
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @202
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @223
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @223
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @248
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @276
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @276
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @295
[SHOTS] yd_127_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @360
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @457
[SHOTS] yd_127_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @507
[SHOTS] yd_127_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @537
[SHOTS] yd_127_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @636
[SHOTS] yd_127_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @653
[SHOTS] yd_127_dark:   overlay paragraph rect=L44.0 T131.0 R1161.0 B739.0 (w1117.0) link-anchor markers(58): ["א" class=link-anchor-4 scale=0.68 raised=yes, "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "ד" class=link-anchor-4 scale=0.68 raised=yes, "(יז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{יד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{טו}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "{טז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(כ)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{יז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] yd_127_dark:   overlay paragraph rect=L44.0 T743.0 R1161.0 B895.0 (w1117.0) link-anchor markers(10): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "{יח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(כא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(כב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] yd_127_dark: on-screen paragraphs with link-anchor overlay markers=2
[SHOTS] yd_127_dark: GAPS markers measured=60 asymmetric(>1px)=30 maxDiff=5.0px
[SHOTS] yd_127_dark:   gap "סך יינך {א} {א} (א" {א} gapBefore=9.6 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "ינך {א} {א} (א) אם" {א} gapBefore=5.7 gapAfter=5.6
[SHOTS] yd_127_dark:   gap "{א} {א} (א) אם הוא" (א) gapBefore=5.6 gapAfter=9.6
[SHOTS] yd_127_dark:   gap "וא בידו (א) {ב} (ב" (א) gapBefore=9.6 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "ידו (א) {ב} (ב) נא" {ב} gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "(א) {ב} (ב) נאמן ב" (ב) gapBefore=5.7 gapAfter=9.6
[SHOTS] yd_127_dark:   gap " לבעלים (ג) אם בפע" (ג) gapBefore=9.6 gapAfter=9.6
[SHOTS] yd_127_dark:   gap "סך יינך (ד) נאמן ג" (ד) gapBefore=10.1 gapAfter=10.1
[SHOTS] yd_127_dark:   gap " נאמן ג {ג} אפי' א" {ג} gapBefore=5.2 gapAfter=10.1
[SHOTS] yd_127_dark:   gap "אם הבעל (ב) מכחישו" (ב) gapBefore=10.1 gapAfter=10.1
[SHOTS] yd_127_dark:   gap " מכחישו {ד} (ה) אב" {ד} gapBefore=10.1 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "ישו {ד} (ה) אבל אם" (ה) gapBefore=5.7 gapAfter=10.1
[SHOTS] yd_127_dark:   gap " אחר כך (ג) אינו נ" (ג) gapBefore=8.6 gapAfter=8.6
[SHOTS] yd_127_dark:   gap "נו נאמן (ו) אם הבע" (ו) gapBefore=8.6 gapAfter=8.6
[SHOTS] yd_127_dark:   gap " מכחישו {ה} (תוך כ" {ה} gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_127_dark:   gap " האומר) {ו} (ז) או" {ו} gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_127_dark:   gap "מר) {ו} (ז) או אומ" (ז) gapBefore=5.7 gapAfter=8.6
[SHOTS] yd_127_dark:   gap "ודע {ז} (ט) אבל אם" (ט) gapBefore=5.7 gapAfter=7.4
[SHOTS] yd_127_dark:   gap "יא: הגה (יא) (ה) {ח" (יא) gapBefore=7.4 gapAfter=5.5
[SHOTS] yd_127_dark:   gap "יא) (ה) {ח} ומלמדי" {ח} gapBefore=4.8 gapAfter=7.4
[SHOTS] yd_127_dark:   gap "ין אותו {ג} (יב) א" {ג} gapBefore=8.4 gapAfter=4.7
[SHOTS] yd_127_dark:   gap "ותו {ג} (יב) אף על " (יב) gapBefore=4.7 gapAfter=8.4
[SHOTS] yd_127_dark:   gap "עלים שם (יג) (ז) מה" (יג) gapBefore=6.8 gapAfter=5.5
[SHOTS] yd_127_dark:   gap "שם (יג) (ז) מהני (" (ז) gapBefore=5.5 gapAfter=6.8
[SHOTS] after/yd_127_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_127_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_127_dark window=1280x800 view=1280x800 dpr=1.0
[SHOTS] finished
```
## watch.log after
```
19:17:33 watching /root/shots_after
19:19:20 captured yd_91 wid=8388611 size=1280x800
19:19:34 captured yd_127 wid=8388611 size=1280x800
19:19:47 captured tur_oc_1 wid=8388611 size=1280x800
19:20:04 captured yd_91_dark wid=8388611 size=1280x800
19:20:17 captured yd_127_dark wid=8388611 size=1280x800
19:20:20 finished
```
## Test file (local only)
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

final _markerRe = RegExp(r'[\(\[\{][\u05d0-\u05ea]{1,3}[\)\]\}]');

/// Gap (px) between each on-screen commentary marker glyph and the visible
/// character before / after it, from the laid-out RenderParagraph boxes.
final _overlayTexts = <String>{};

void _measureGaps(String name) {
  _overlayTexts.clear();
  final rows = <String>[];
  var count = 0;
  var maxDiff = 0.0;
  var asym = 0;
  void visit(RenderObject o) {
    if (o is RenderParagraph && o.attached && o.hasSize) {
      final origin = o.localToGlobal(Offset.zero);
      if (origin.dy > 800 || origin.dy + o.size.height < 90) {
        o.visitChildren(visit);
        return;
      }
      final text = o.text.toPlainText(includeSemanticsLabels: false, includePlaceholders: true);
      for (final m in _markerRe.allMatches(text)) {
        if (!_overlayTexts.contains(m[0])) continue;
        var prev = m.start - 1;
        while (prev >= 0 && text[prev].trim().isEmpty) prev--;
        var next = m.end;
        while (next < text.length && text[next].trim().isEmpty) next++;
        if (prev < 0 || next >= text.length) continue;
        // skip neighbours that are themselves part of another marker
        List<TextBox> b(int s, int e) => o.getBoxesForSelection(TextSelection(baseOffset: s, extentOffset: e));
        final pb = b(prev, prev + 1), nb = b(next, next + 1), gb = b(m.start, m.end);
        if (pb.isEmpty || nb.isEmpty || gb.isEmpty) continue;
        if ((pb.first.top - gb.first.top).abs() > 2 || (nb.first.top - gb.first.top).abs() > 2) continue;
        final gl = gb.map((x) => x.left).reduce((a, c) => a < c ? a : c);
        final gr = gb.map((x) => x.right).reduce((a, c) => a > c ? a : c);
        final before = pb.first.left - gr;
        final after = gl - nb.first.right;
        final diff = (before - after).abs();
        count++;
        if (diff > maxDiff) maxDiff = diff;
        if (diff > 1.0) asym++;
        if (rows.length < 14 || diff > 1.0 && rows.length < 24) {
          final ctx = text.substring(prev < 6 ? 0 : prev - 6, next + 6 > text.length ? text.length : next + 6);
          rows.add('"${ctx.replaceAll('\u2009', '⟨thin⟩')}" ${m[0]} gapBefore=${before.toStringAsFixed(1)} gapAfter=${after.toStringAsFixed(1)}');
        }
      }
    }
    o.visitChildren(visit);
  }
  for (final e in find.byType(RaisedMarkerOverlay).evaluate()) {
    for (final m in (e.widget as RaisedMarkerOverlay).markers) {
      if (m.useLinkColor) _overlayTexts.add(m.text.trim());
    }
  }
  for (final view in WidgetsBinding.instance.renderViews) {
    visit(view);
  }
  _note('$name: GAPS markers measured=$count asymmetric(>1px)=$asym maxDiff=${maxDiff.toStringAsFixed(1)}px');
  for (final r in rows) {
    _note('$name:   gap $r');
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('commentary marker tiers (#4394 round 5) $_phase', timeout: Timeout.none, (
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
      final tab = TextBookTab(book: book, index: index);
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

    Future<void> capture(String name, TextBook book, int index, [List<String> prefixes = const []]) async {
      final tab = await open(book, index);
      if (prefixes.isNotEmpty) await ensureCommentators(name, tab, prefixes);
      logMarkers(name, tab);
      _measureGaps(name);
      _uiCheck('$_phase/$name');
      await _shot(tester, name);
    }

    const ydPrefixes = ['באר הגולה', 'ביאור הגר"א', 'שפתי כהן', 'באר היטב', 'טורי זהב', 'נקודות הכסף', 'חוות דעת', 'כרתי', 'פלתי'];
    const turPrefixes = ['בית יוסף', 'ב"ח', 'פרישה', 'דרישה', 'דרכי משה'];
    final yd = pick('שולחן ערוך, יורה דעה', 383);
    final tur = pick('טור', 380);
    // Y-PLONI's lines (PR #7346, v42): YD 91:1 (lineId 6337257) and 127:1 (6337580)
    await capture('yd_91', yd, 858, ydPrefixes);
    await capture('yd_127', yd, 1253, ydPrefixes);
    await capture('tur_oc_1', tur, 13, turPrefixes);
    settings.add(const UpdateThemeMode(ThemeMode.dark));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('dark=${settings.state.isDarkMode}');
    await capture('yd_91_dark', yd, 858, ydPrefixes);
    await capture('yd_127_dark', yd, 1253, ydPrefixes);
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
