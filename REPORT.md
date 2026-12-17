DONE

# 4394g real-app shots — Ubuntu 24.04 native, Xvfb 1920x1080 + openbox, window 1280x800 DPR1, Flutter 3.50.1, WPE 2.48.7 (+lunar libicu72/libavif15/libdav1d6, libjpeg62 from libjpeg-turbo 2.1.5), library v42-20261206004418 (no search index), LANG he_IL.UTF-8, Hebrew UI

before = feat/commentary-marker-spacing-4394f @ c7a1d5b04 (PR #7669 head) lib files; after = same + 0126f7b16 (tests) + eefcaacf3 (fix) — lib identical to eefcaacf3. One worktree, lib/ swapped between phases. Images were NOT opened; state verified from the widget-tree log and a pixel diff.

States: או"ח א:א (book id 382, line index 4) and יו"ד צא:א (383, index 858), commentary side pane open (commentaryPaneOpen + UpdateSelectedIndex on that line), light + dark. cmp_* = before (top) / after (bottom); pane_* = commentary pane crop 360x560+0+240, before (left) / after (right).

## Head letters in the pane (after)
```
oc_1:   HEAD text="(א)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=19.36 color=f2805610 rect=L296.1 T306.1 R318.1 B325.1 (w22.0)
oc_1:   HEAD text="(ב)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ב)" font=FrankRuhlCLM size=19.36 color=f2805610 rect=L297.9 T449.1 R318.1 B468.1 (w20.2)
oc_1:   HEAD text="(ג)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ג)" font=FrankRuhlCLM size=19.36 color=f2805610 rect=L299.3 T559.1 R318.1 B578.1 (w18.8)
oc_1:   HEAD text="(א)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(א)" font=Mekorot size=19.36 color=f2805610 rect=L299.8 T721.0 R318.1 B740.0 (w18.3)
oc_1: HEAD markers on screen=4
oc_1:   item מגן אברהם idx2=10 anchorStart=40 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B396.0 (w290.0) content="(א) <b>שיהא הוא מעורר השחר</b>. בשל"ה כת" marked="<span class="link-anchor-head link-anchor-10">(א)</span> <b>"
oc_1:   item מגן אברהם idx2=11 anchorStart=589 anchorEnd=null label=ב spans=1 headLike=true rect=L28.0 T440.0 R318.0 B506.0 (w290.0) content="(ב) <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב" marked="<span class="link-anchor-head link-anchor-10">(ב)</span> <b>"
oc_1:   item מגן אברהם idx2=12 anchorStart=678 anchorEnd=null label=ג spans=1 headLike=true rect=L28.0 T550.0 R318.0 B616.0 (w290.0) content="(ג) <b>ומיד</b>. ל"ד אלא ישהא מעט כדאי' " marked="<span class="link-anchor-head link-anchor-10">(ג)</span> <b>"
oc_1:   item טורי זהב על שולחן ערוך אורח חיים idx2=4 anchorStart=4 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T712.0 R318.0 B910.0 (w290.0) content="(א) <b>יתגבר כארי. </b> עיקר גבורה כנגד " marked="<span class="link-anchor-head link-anchor-0">(א)</span> <b>י"
yd_91:   HEAD text="(א)" paintText=א variant=4 (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) painted="א" font=Mekorot size=14.96 color=b0805610 rect=L319.5 T497.9 R326.4 B512.9 (w6.9)
yd_91: HEAD markers on screen=1
yd_91:   item שפתי כהן על שולחן ערוך יורה דעה idx2=3303 anchorStart=35 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R330.0 B396.0 (w302.0) content="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדו" marked="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדוקא כשהאחד מהן לח אבל"
yd_91:   item באר הגולה על שולחן ערוך יורה דעה idx2=1485 anchorStart=4 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T492.0 R330.0 B558.0 (w302.0) content="(א) משנה חולין דף ק"ז וכדמפרש אביי שם רש" marked="<span class="link-anchor-head link-anchor-4" data-marker="א""
oc_1_dark:   HEAD text="(א)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=19.36 color=f2f4bd6f rect=L296.1 T306.1 R318.1 B325.1 (w22.0)
oc_1_dark:   HEAD text="(ב)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ב)" font=FrankRuhlCLM size=19.36 color=f2f4bd6f rect=L297.9 T449.1 R318.1 B468.1 (w20.2)
oc_1_dark:   HEAD text="(ג)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ג)" font=FrankRuhlCLM size=19.36 color=f2f4bd6f rect=L299.3 T559.1 R318.1 B578.1 (w18.8)
oc_1_dark:   HEAD text="(א)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(א)" font=Mekorot size=19.36 color=f2f4bd6f rect=L299.8 T721.0 R318.1 B740.0 (w18.3)
oc_1_dark: HEAD markers on screen=4
oc_1_dark:   item מגן אברהם idx2=10 anchorStart=40 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B396.0 (w290.0) content="(א) <b>שיהא הוא מעורר השחר</b>. בשל"ה כת" marked="<span class="link-anchor-head link-anchor-10">(א)</span> <b>"
oc_1_dark:   item מגן אברהם idx2=11 anchorStart=589 anchorEnd=null label=ב spans=1 headLike=true rect=L28.0 T440.0 R318.0 B506.0 (w290.0) content="(ב) <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב" marked="<span class="link-anchor-head link-anchor-10">(ב)</span> <b>"
oc_1_dark:   item מגן אברהם idx2=12 anchorStart=678 anchorEnd=null label=ג spans=1 headLike=true rect=L28.0 T550.0 R318.0 B616.0 (w290.0) content="(ג) <b>ומיד</b>. ל"ד אלא ישהא מעט כדאי' " marked="<span class="link-anchor-head link-anchor-10">(ג)</span> <b>"
oc_1_dark:   item טורי זהב על שולחן ערוך אורח חיים idx2=4 anchorStart=4 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T712.0 R318.0 B910.0 (w290.0) content="(א) <b>יתגבר כארי. </b> עיקר גבורה כנגד " marked="<span class="link-anchor-head link-anchor-0">(א)</span> <b>י"
yd_91_dark:   HEAD text="(א)" paintText=א variant=4 (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) painted="א" font=Mekorot size=14.96 color=b0f4bd6f rect=L319.5 T497.9 R326.4 B512.9 (w6.9)
yd_91_dark: HEAD markers on screen=1
yd_91_dark:   item שפתי כהן על שולחן ערוך יורה דעה idx2=3303 anchorStart=35 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R330.0 B396.0 (w302.0) content="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדו" marked="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדוקא כשהאחד מהן לח אבל"
yd_91_dark:   item באר הגולה על שולחן ערוך יורה דעה idx2=1485 anchorStart=4 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T492.0 R330.0 B558.0 (w302.0) content="(א) משנה חולין דף ק"ז וכדמפרש אביי שם רש" marked="<span class="link-anchor-head link-anchor-4" data-marker="א""
```

## Base-text markers of the same links (after, light)
```
oc_1:   base-marker text="(ב)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ב)" font=Mekorot size=22.00 color=f2805610 rect=L618.6 T140.6 R637.9 B162.6 (w19.3)
oc_1:   base-marker text="(א)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=22.00 color=f2805610 rect=L587.1 T140.7 R612.0 B162.7 (w24.9)
oc_1:   base-marker text="(ג)" paintText=null variant=2 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=15.83 color=cc805610 rect=L578.2 T183.0 R591.8 B199.0 (w13.5)
oc_1:   base-marker text="ח" paintText=null variant=4 (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) painted="ח" font=Mekorot size=17.00 color=b0805610 rect=L623.9 T685.5 R631.7 B702.5 (w7.8)
oc_1:   base-marker text="(ח)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ח)" font=FrankRuhlCLM size=22.00 color=f2805610 rect=L527.6 T688.7 R552.0 B710.7 (w24.4)
yd_91:   base-marker text="(ג)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=18.33 color=f2805610 rect=L564.2 T299.7 R579.8 B317.7 (w15.6)
yd_91:   base-marker text="(ג)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ג)" font=FrankRuhlCLM size=18.33 color=f2805610 rect=L540.8 T299.8 R558.7 B317.8 (w17.8)
yd_91:   base-marker text="(ז)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ז)" font=Mekorot size=18.33 color=f2805610 rect=L552.7 T611.7 R565.9 B629.7 (w13.1)
yd_91:   base-marker text="(ט)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ט)" font=FrankRuhlCLM size=18.33 color=f2805610 rect=L526.9 T611.8 R547.2 B629.8 (w20.3)
```

## Pixel diff before vs after (|Δ|>24 on grey), head boxes = painted head-marker rects from the log, ±6px
```
oc_1: changed pixels=19450, inside head-letter boxes(+6px)=568, outside=18882 bbox_outside=(13, 300, 359, 783); heads=4 [(296.1, 306.1, 318.1, 325.1), (297.9, 449.1, 318.1, 468.1), (299.3, 559.1, 318.1, 578.1), (299.8, 721.0, 318.1, 740.0)]
oc_1_dark: changed pixels=20504, inside head-letter boxes(+6px)=602, outside=19902 bbox_outside=(13, 300, 359, 783); heads=4 [(296.1, 306.1, 318.1, 325.1), (297.9, 449.1, 318.1, 468.1), (299.3, 559.1, 318.1, 578.1), (299.8, 721.0, 318.1, 740.0)]
yd_91: changed pixels=2677, inside head-letter boxes(+6px)=114, outside=2563 bbox_outside=(29, 495, 328, 548); heads=1 [(319.5, 497.9, 326.4, 512.9)]
yd_91_dark: changed pixels=2817, inside head-letter boxes(+6px)=127, outside=2690 bbox_outside=(29, 495, 329, 548); heads=1 [(319.5, 497.9, 326.4, 512.9)]
```
Every changed pixel is inside the commentary pane (x ≤ 359) and inside paragraphs that start with a matched head letter (oc: מג"א ×3, ט"ז; yd: באר הגולה). The base text and the ש"ך item (no head letter in the data) are pixel-identical. Changes outside the head boxes are the rest of those paragraphs re-flowing: in dev the head "(א)" was shrunk by the parentheses formatting (<small>), now its in-line (transparent) glyph has the marker size, so the following words on its line(s) move.

## [SHOTS] log — after
```
phase=after lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
book "שולחן ערוך, יורה דעה": matches=1 ids=[383]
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
yd_91: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה]
yd_91: availableCommentators=27 matching=[טורי זהב על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
yd_91: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה] links loaded=5441
yd_91: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5441
yd_91:   line 858 anchors=2
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @35
yd_91:   line 859 anchors=6
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @27
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @67
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
yd_91:   line 860 anchors=2
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @32
yd_91:   line 861 anchors=12
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @172
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @197
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @272
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @315
yd_91:   line 862 anchors=19
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @36
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @227
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @736
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @873
yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1084
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1111
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1120
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1175
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1269
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1702
yd_91:   line 863 anchors=4
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @70
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @155
yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
yd_91:   line 864 anchors=8
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @73
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @97
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @118
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @208
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @274
yd_91:   line 865 anchors=2
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91:   overlay paragraph rect=L416.0 T131.0 R1161.0 B207.0 (w745.0) link-anchor markers(2): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91:   overlay paragraph rect=L416.0 T211.0 R1161.0 B401.0 (w745.0) link-anchor markers(6): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
yd_91:   overlay paragraph rect=L416.0 T405.0 R1161.0 B481.0 (w745.0) link-anchor markers(2): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91:   overlay paragraph rect=L416.0 T485.0 R1161.0 B675.0 (w745.0) link-anchor markers(12): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91:   overlay paragraph rect=L416.0 T679.0 R1161.0 B1515.0 (w745.0) link-anchor markers(18): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(יא)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "ט" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(טז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "(יח)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
yd_91:   overlay paragraph rect=L28.0 T492.0 R330.0 B558.0 (w302.0) link-anchor markers(1): ["(א)" class=link-anchor-4 scale=0.68 raised=yes]
yd_91: on-screen paragraphs with link-anchor overlay markers=6
yd_91:   base-marker text="(ג)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=18.33 color=f2805610 rect=L564.2 T299.7 R579.8 B317.7 (w15.6)
yd_91:   base-marker text="(ג)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ג)" font=FrankRuhlCLM size=18.33 color=f2805610 rect=L540.8 T299.8 R558.7 B317.8 (w17.8)
yd_91:   base-marker text="(ז)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ז)" font=Mekorot size=18.33 color=f2805610 rect=L552.7 T611.7 R565.9 B629.7 (w13.1)
yd_91:   base-marker text="(ט)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ט)" font=FrankRuhlCLM size=18.33 color=f2805610 rect=L526.9 T611.8 R547.2 B629.8 (w20.3)
yd_91:   HEAD text="(א)" paintText=א variant=4 (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) painted="א" font=Mekorot size=14.96 color=b0805610 rect=L319.5 T497.9 R326.4 B512.9 (w6.9)
yd_91: HEAD markers on screen=1
yd_91:   PANE overlay rect=L28.0 T492.0 R330.0 B558.0 (w302.0) markers=[RaisedMarker("(א)"#1 scale:0.68 italic:false variant:4 paint:"א")]
yd_91:   PANE smartText="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדוקא כשהאחד מהן לח אבל אם שניהם יבשים אפילו הדחה א"צ:"
yd_91:   PANE smartText="<span class="link-anchor-range"><span class="link-anchor-head link-anchor-4" data-marker="א">(א)</span></span> משנה חולין דף ק"ז וכדמפרש אביי שם רשב"א:"
yd_91: CommentaryContent items=2
yd_91:   item שפתי כהן על שולחן ערוך יורה דעה idx2=3303 anchorStart=35 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R330.0 B396.0 (w302.0) content="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדו" marked="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדוקא כשהאחד מהן לח אבל"
yd_91:   item באר הגולה על שולחן ערוך יורה דעה idx2=1485 anchorStart=4 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T492.0 R330.0 B558.0 (w302.0) content="(א) משנה חולין דף ק"ז וכדמפרש אביי שם רש" marked="<span class="link-anchor-head link-anchor-4" data-marker="א""
after/yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready yd_91 window=1280x800 view=1280x800 dpr=1.0
dark=true
oc_1_dark: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים]
oc_1_dark: availableCommentators=31 matching=[באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם]
oc_1_dark: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים] links loaded=2232
oc_1_dark: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2232
oc_1_dark:   line 4 anchors=12
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @10
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @40
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @40
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @55
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @589
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @602
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @678
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @701
oc_1_dark:   line 5 anchors=3
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @95
oc_1_dark:   line 6 anchors=3
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @22
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @41
oc_1_dark:   line 7 anchors=4
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @8
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1_dark:   line 8 anchors=11
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @30
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @49
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @60
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @83
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @139
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @139
oc_1_dark:   line 9 anchors=4
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @31
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @31
oc_1_dark:   line 10 anchors=3
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @28
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @106
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1_dark:   line 11 anchors=3
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @23
oc_1_dark:   overlay paragraph rect=L416.0 T130.9 R1161.0 B472.9 (w745.0) link-anchor markers(12): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L416.0 T476.9 R1161.0 B591.0 (w745.0) link-anchor markers(3): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L416.0 T595.0 R1161.0 B633.0 (w745.0) link-anchor markers(3): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L416.0 T637.0 R1161.0 B675.0 (w745.0) link-anchor markers(4): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L416.0 T679.0 R1161.0 B793.0 (w745.0) link-anchor markers(11): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L416.0 T797.0 R1161.0 B835.0 (w745.0) link-anchor markers(4): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L28.0 T297.0 R318.0 B396.0 (w290.0) link-anchor markers(1): ["(א)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L28.0 T440.0 R318.0 B506.0 (w290.0) link-anchor markers(1): ["(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L28.0 T550.0 R318.0 B616.0 (w290.0) link-anchor markers(1): ["(ג)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L28.0 T712.0 R318.0 B910.0 (w290.0) link-anchor markers(1): ["(א)" class=link-anchor-0 scale=0.88 raised=no(baseline)]
oc_1_dark: on-screen paragraphs with link-anchor overlay markers=10
oc_1_dark:   base-marker text="(ב)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ב)" font=Mekorot size=22.00 color=f2f4bd6f rect=L618.6 T140.6 R637.9 B162.6 (w19.3)
oc_1_dark:   base-marker text="(א)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=22.00 color=f2f4bd6f rect=L587.1 T140.7 R612.0 B162.7 (w24.9)
oc_1_dark:   base-marker text="(ג)" paintText=null variant=2 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=15.83 color=ccf4bd6f rect=L578.2 T183.0 R591.8 B199.0 (w13.5)
oc_1_dark:   base-marker text="ח" paintText=null variant=4 (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) painted="ח" font=Mekorot size=17.00 color=b0f4bd6f rect=L623.9 T685.5 R631.7 B702.5 (w7.8)
oc_1_dark:   base-marker text="(ח)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ח)" font=FrankRuhlCLM size=22.00 color=f2f4bd6f rect=L527.6 T688.7 R552.0 B710.7 (w24.4)
oc_1_dark:   HEAD text="(א)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=19.36 color=f2f4bd6f rect=L296.1 T306.1 R318.1 B325.1 (w22.0)
oc_1_dark:   HEAD text="(ב)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ב)" font=FrankRuhlCLM size=19.36 color=f2f4bd6f rect=L297.9 T449.1 R318.1 B468.1 (w20.2)
oc_1_dark:   HEAD text="(ג)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ג)" font=FrankRuhlCLM size=19.36 color=f2f4bd6f rect=L299.3 T559.1 R318.1 B578.1 (w18.8)
oc_1_dark:   HEAD text="(א)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(א)" font=Mekorot size=19.36 color=f2f4bd6f rect=L299.8 T721.0 R318.1 B740.0 (w18.3)
oc_1_dark: HEAD markers on screen=4
oc_1_dark:   PANE overlay rect=L28.0 T297.0 R318.0 B396.0 (w290.0) markers=[RaisedMarker("(א)"#1 scale:0.88 italic:false variant:10)]
oc_1_dark:   PANE overlay rect=L28.0 T440.0 R318.0 B506.0 (w290.0) markers=[RaisedMarker("(ב)"#1 scale:0.88 italic:false variant:10)]
oc_1_dark:   PANE overlay rect=L28.0 T550.0 R318.0 B616.0 (w290.0) markers=[RaisedMarker("(ג)"#1 scale:0.88 italic:false variant:10)]
oc_1_dark:   PANE overlay rect=L28.0 T712.0 R318.0 B910.0 (w290.0) markers=[RaisedMarker("(א)"#1 scale:0.88 italic:false variant:0)]
oc_1_dark:   PANE smartText="<span class="link-anchor-range"><span class="link-anchor-head link-anchor-10">(א)</span></span> <b>שיהא הוא מעורר השחר</b>. בשל"ה כתוב סוד לחבר יום ולילה בתורה "
oc_1_dark:   PANE smartText="<span class="link-anchor-range"><span class="link-anchor-head link-anchor-10">(ב)</span></span> <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב"י): "
oc_1_dark: CommentaryContent items=4
oc_1_dark:   item מגן אברהם idx2=10 anchorStart=40 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R318.0 B396.0 (w290.0) content="(א) <b>שיהא הוא מעורר השחר</b>. בשל"ה כת" marked="<span class="link-anchor-head link-anchor-10">(א)</span> <b>"
oc_1_dark:   item מגן אברהם idx2=11 anchorStart=589 anchorEnd=null label=ב spans=1 headLike=true rect=L28.0 T440.0 R318.0 B506.0 (w290.0) content="(ב) <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב" marked="<span class="link-anchor-head link-anchor-10">(ב)</span> <b>"
oc_1_dark:   item מגן אברהם idx2=12 anchorStart=678 anchorEnd=null label=ג spans=1 headLike=true rect=L28.0 T550.0 R318.0 B616.0 (w290.0) content="(ג) <b>ומיד</b>. ל"ד אלא ישהא מעט כדאי' " marked="<span class="link-anchor-head link-anchor-10">(ג)</span> <b>"
oc_1_dark:   item טורי זהב על שולחן ערוך אורח חיים idx2=4 anchorStart=4 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T712.0 R318.0 B910.0 (w290.0) content="(א) <b>יתגבר כארי. </b> עיקר גבורה כנגד " marked="<span class="link-anchor-head link-anchor-0">(א)</span> <b>י"
after/oc_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_1_dark window=1280x800 view=1280x800 dpr=1.0
yd_91_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה]
yd_91_dark: availableCommentators=27 matching=[טורי זהב על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
yd_91_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה] links loaded=5441
yd_91_dark: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5441
yd_91_dark:   line 858 anchors=2
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @35
yd_91_dark:   line 859 anchors=6
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @27
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @67
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
yd_91_dark:   line 860 anchors=2
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @32
yd_91_dark:   line 861 anchors=12
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @172
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @197
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @272
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @315
yd_91_dark:   line 862 anchors=19
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @36
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @227
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @736
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @873
yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1084
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1111
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1120
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1175
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1269
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1702
yd_91_dark:   line 863 anchors=4
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @70
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @155
yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
yd_91_dark:   line 864 anchors=8
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @73
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @97
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @118
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @208
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @274
yd_91_dark:   line 865 anchors=2
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91_dark:   overlay paragraph rect=L416.0 T131.0 R1161.0 B207.0 (w745.0) link-anchor markers(2): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L416.0 T211.0 R1161.0 B401.0 (w745.0) link-anchor markers(6): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L416.0 T405.0 R1161.0 B481.0 (w745.0) link-anchor markers(2): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L416.0 T485.0 R1161.0 B675.0 (w745.0) link-anchor markers(12): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L416.0 T679.0 R1161.0 B1515.0 (w745.0) link-anchor markers(18): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(יא)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "ט" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(טז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "(יח)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L28.0 T492.0 R330.0 B558.0 (w302.0) link-anchor markers(1): ["(א)" class=link-anchor-4 scale=0.68 raised=yes]
yd_91_dark: on-screen paragraphs with link-anchor overlay markers=6
yd_91_dark:   base-marker text="(ג)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=18.33 color=f2f4bd6f rect=L564.2 T299.7 R579.8 B317.7 (w15.6)
yd_91_dark:   base-marker text="(ג)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ג)" font=FrankRuhlCLM size=18.33 color=f2f4bd6f rect=L540.8 T299.8 R558.7 B317.8 (w17.8)
yd_91_dark:   base-marker text="(ז)" paintText=null variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ז)" font=Mekorot size=18.33 color=f2f4bd6f rect=L552.7 T611.7 R565.9 B629.7 (w13.1)
yd_91_dark:   base-marker text="(ט)" paintText=null variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ט)" font=FrankRuhlCLM size=18.33 color=f2f4bd6f rect=L526.9 T611.8 R547.2 B629.8 (w20.3)
yd_91_dark:   HEAD text="(א)" paintText=א variant=4 (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) painted="א" font=Mekorot size=14.96 color=b0f4bd6f rect=L319.5 T497.9 R326.4 B512.9 (w6.9)
yd_91_dark: HEAD markers on screen=1
yd_91_dark:   PANE overlay rect=L28.0 T492.0 R330.0 B558.0 (w302.0) markers=[RaisedMarker("(א)"#1 scale:0.68 italic:false variant:4 paint:"א")]
yd_91_dark:   PANE smartText="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדוקא כשהאחד מהן לח אבל אם שניהם יבשים אפילו הדחה א"צ:"
yd_91_dark:   PANE smartText="<span class="link-anchor-range"><span class="link-anchor-head link-anchor-4" data-marker="א">(א)</span></span> משנה חולין דף ק"ז וכדמפרש אביי שם רשב"א:"
yd_91_dark: CommentaryContent items=2
yd_91_dark:   item שפתי כהן על שולחן ערוך יורה דעה idx2=3303 anchorStart=35 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T297.0 R330.0 B396.0 (w302.0) content="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדו" marked="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדוקא כשהאחד מהן לח אבל"
yd_91_dark:   item באר הגולה על שולחן ערוך יורה דעה idx2=1485 anchorStart=4 anchorEnd=null label=א spans=1 headLike=true rect=L28.0 T492.0 R330.0 B558.0 (w302.0) content="(א) משנה חולין דף ק"ז וכדמפרש אביי שם רש" marked="<span class="link-anchor-head link-anchor-4" data-marker="א""
after/yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready yd_91_dark window=1280x800 view=1280x800 dpr=1.0
finished
```

## [SHOTS] log — before
```
phase=before lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
book "שולחן ערוך, יורה דעה": matches=1 ids=[383]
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
oc_1: on-screen paragraphs with link-anchor overlay markers=6
oc_1:   base-marker text="(ב)" paintText=n/a variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ב)" font=Mekorot size=22.00 color=f2805610 rect=L618.6 T140.6 R637.9 B162.6 (w19.3)
oc_1:   base-marker text="(א)" paintText=n/a variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=22.00 color=f2805610 rect=L587.1 T140.7 R612.0 B162.7 (w24.9)
oc_1:   base-marker text="(ג)" paintText=n/a variant=2 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=15.83 color=cc805610 rect=L578.2 T183.0 R591.8 B199.0 (w13.5)
oc_1:   base-marker text="ח" paintText=n/a variant=4 (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) painted="ח" font=Mekorot size=17.00 color=b0805610 rect=L623.9 T685.5 R631.7 B702.5 (w7.8)
oc_1:   base-marker text="(ח)" paintText=n/a variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ח)" font=FrankRuhlCLM size=22.00 color=f2805610 rect=L527.6 T688.7 R552.0 B710.7 (w24.4)
oc_1: HEAD markers on screen=0
oc_1:   PANE smartText="<span class="link-anchor-range">(א)</span> <b>שיהא הוא מעורר השחר</b>. בשל"ה כתוב סוד לחבר יום ולילה בתורה או בתפל' הן בבקר הן בערב: "
oc_1:   PANE smartText="<span class="link-anchor-range">(ב)</span> <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב"י): "
oc_1: CommentaryContent items=4
oc_1:   item מגן אברהם idx2=10 anchorStart=40 anchorEnd=null label=א spans=1 headLike=n/a rect=L28.0 T297.0 R318.0 B429.0 (w290.0) content="(א) <b>שיהא הוא מעורר השחר</b>. בשל"ה כת" marked=n/a
oc_1:   item מגן אברהם idx2=11 anchorStart=589 anchorEnd=null label=ב spans=1 headLike=n/a rect=L28.0 T473.0 R318.0 B539.0 (w290.0) content="(ב) <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב" marked=n/a
oc_1:   item מגן אברהם idx2=12 anchorStart=678 anchorEnd=null label=ג spans=1 headLike=n/a rect=L28.0 T583.0 R318.0 B649.0 (w290.0) content="(ג) <b>ומיד</b>. ל"ד אלא ישהא מעט כדאי' " marked=n/a
oc_1:   item טורי זהב על שולחן ערוך אורח חיים idx2=4 anchorStart=4 anchorEnd=null label=א spans=1 headLike=n/a rect=L28.0 T745.0 R318.0 B943.0 (w290.0) content="(א) <b>יתגבר כארי. </b> עיקר גבורה כנגד " marked=n/a
before/oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_1 window=1280x800 view=1280x800 dpr=1.0
yd_91: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה]
yd_91: availableCommentators=27 matching=[טורי זהב על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
yd_91: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה] links loaded=5441
yd_91: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5441
yd_91:   line 858 anchors=2
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @35
yd_91:   line 859 anchors=6
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @27
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @67
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
yd_91:   line 860 anchors=2
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @32
yd_91:   line 861 anchors=12
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @172
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @197
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @272
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @315
yd_91:   line 862 anchors=19
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @36
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @227
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @736
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @873
yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1084
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1111
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1120
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1175
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1269
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1702
yd_91:   line 863 anchors=4
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @70
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @155
yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
yd_91:   line 864 anchors=8
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @73
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @97
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @118
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @208
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @274
yd_91:   line 865 anchors=2
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91:   overlay paragraph rect=L416.0 T131.0 R1161.0 B207.0 (w745.0) link-anchor markers(2): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91:   overlay paragraph rect=L416.0 T211.0 R1161.0 B401.0 (w745.0) link-anchor markers(6): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
yd_91:   overlay paragraph rect=L416.0 T405.0 R1161.0 B481.0 (w745.0) link-anchor markers(2): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91:   overlay paragraph rect=L416.0 T485.0 R1161.0 B675.0 (w745.0) link-anchor markers(12): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91:   overlay paragraph rect=L416.0 T679.0 R1161.0 B1515.0 (w745.0) link-anchor markers(18): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(יא)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "ט" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(טז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "(יח)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
yd_91: on-screen paragraphs with link-anchor overlay markers=5
yd_91:   base-marker text="(ג)" paintText=n/a variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=18.33 color=f2805610 rect=L564.2 T299.7 R579.8 B317.7 (w15.6)
yd_91:   base-marker text="(ג)" paintText=n/a variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ג)" font=FrankRuhlCLM size=18.33 color=f2805610 rect=L540.8 T299.8 R558.7 B317.8 (w17.8)
yd_91:   base-marker text="(ז)" paintText=n/a variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ז)" font=Mekorot size=18.33 color=f2805610 rect=L552.7 T611.7 R565.9 B629.7 (w13.1)
yd_91:   base-marker text="(ט)" paintText=n/a variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ט)" font=FrankRuhlCLM size=18.33 color=f2805610 rect=L526.9 T611.8 R547.2 B629.8 (w20.3)
yd_91: HEAD markers on screen=0
yd_91:   PANE smartText="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדוקא כשהאחד מהן לח אבל אם שניהם יבשים אפילו הדחה א"צ:"
yd_91:   PANE smartText="<span class="link-anchor-range">(א)</span> משנה חולין דף ק"ז וכדמפרש אביי שם רשב"א:"
yd_91: CommentaryContent items=2
yd_91:   item שפתי כהן על שולחן ערוך יורה דעה idx2=3303 anchorStart=35 anchorEnd=null label=א spans=1 headLike=n/a rect=L28.0 T297.0 R330.0 B396.0 (w302.0) content="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדו" marked=n/a
yd_91:   item באר הגולה על שולחן ערוך יורה דעה idx2=1485 anchorStart=4 anchorEnd=null label=א spans=1 headLike=n/a rect=L28.0 T492.0 R330.0 B558.0 (w302.0) content="(א) משנה חולין דף ק"ז וכדמפרש אביי שם רש" marked=n/a
before/yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready yd_91 window=1280x800 view=1280x800 dpr=1.0
dark=true
oc_1_dark: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים]
oc_1_dark: availableCommentators=31 matching=[באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם]
oc_1_dark: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים] links loaded=2232
oc_1_dark: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2232
oc_1_dark:   line 4 anchors=12
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @10
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @40
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @40
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @55
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @589
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @602
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @678
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @701
oc_1_dark:   line 5 anchors=3
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @95
oc_1_dark:   line 6 anchors=3
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @22
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @41
oc_1_dark:   line 7 anchors=4
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @8
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1_dark:   line 8 anchors=11
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @30
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @49
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @60
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @83
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @139
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @139
oc_1_dark:   line 9 anchors=4
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @31
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @31
oc_1_dark:   line 10 anchors=3
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @28
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @106
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1_dark:   line 11 anchors=3
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @23
oc_1_dark:   overlay paragraph rect=L416.0 T130.9 R1161.0 B472.9 (w745.0) link-anchor markers(12): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L416.0 T476.9 R1161.0 B591.0 (w745.0) link-anchor markers(3): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L416.0 T595.0 R1161.0 B633.0 (w745.0) link-anchor markers(3): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L416.0 T637.0 R1161.0 B675.0 (w745.0) link-anchor markers(4): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L416.0 T679.0 R1161.0 B793.0 (w745.0) link-anchor markers(11): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L416.0 T797.0 R1161.0 B835.0 (w745.0) link-anchor markers(4): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
oc_1_dark: on-screen paragraphs with link-anchor overlay markers=6
oc_1_dark:   base-marker text="(ב)" paintText=n/a variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ב)" font=Mekorot size=22.00 color=f2f4bd6f rect=L618.6 T140.6 R637.9 B162.6 (w19.3)
oc_1_dark:   base-marker text="(א)" paintText=n/a variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(א)" font=FrankRuhlCLM size=22.00 color=f2f4bd6f rect=L587.1 T140.7 R612.0 B162.7 (w24.9)
oc_1_dark:   base-marker text="(ג)" paintText=n/a variant=2 (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=15.83 color=ccf4bd6f rect=L578.2 T183.0 R591.8 B199.0 (w13.5)
oc_1_dark:   base-marker text="ח" paintText=n/a variant=4 (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) painted="ח" font=Mekorot size=17.00 color=b0f4bd6f rect=L623.9 T685.5 R631.7 B702.5 (w7.8)
oc_1_dark:   base-marker text="(ח)" paintText=n/a variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ח)" font=FrankRuhlCLM size=22.00 color=f2f4bd6f rect=L527.6 T688.7 R552.0 B710.7 (w24.4)
oc_1_dark: HEAD markers on screen=0
oc_1_dark:   PANE smartText="<span class="link-anchor-range">(א)</span> <b>שיהא הוא מעורר השחר</b>. בשל"ה כתוב סוד לחבר יום ולילה בתורה או בתפל' הן בבקר הן בערב: "
oc_1_dark:   PANE smartText="<span class="link-anchor-range">(ב)</span> <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב"י): "
oc_1_dark: CommentaryContent items=4
oc_1_dark:   item מגן אברהם idx2=10 anchorStart=40 anchorEnd=null label=א spans=1 headLike=n/a rect=L28.0 T297.0 R318.0 B429.0 (w290.0) content="(א) <b>שיהא הוא מעורר השחר</b>. בשל"ה כת" marked=n/a
oc_1_dark:   item מגן אברהם idx2=11 anchorStart=589 anchorEnd=null label=ב spans=1 headLike=n/a rect=L28.0 T473.0 R318.0 B539.0 (w290.0) content="(ב) <b>מפני</b>. ועכ"פ לא יתקוטט עמהם (ב" marked=n/a
oc_1_dark:   item מגן אברהם idx2=12 anchorStart=678 anchorEnd=null label=ג spans=1 headLike=n/a rect=L28.0 T583.0 R318.0 B649.0 (w290.0) content="(ג) <b>ומיד</b>. ל"ד אלא ישהא מעט כדאי' " marked=n/a
oc_1_dark:   item טורי זהב על שולחן ערוך אורח חיים idx2=4 anchorStart=4 anchorEnd=null label=א spans=1 headLike=n/a rect=L28.0 T745.0 R318.0 B943.0 (w290.0) content="(א) <b>יתגבר כארי. </b> עיקר גבורה כנגד " marked=n/a
before/oc_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_1_dark window=1280x800 view=1280x800 dpr=1.0
yd_91_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה]
yd_91_dark: availableCommentators=27 matching=[טורי זהב על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
yd_91_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה] links loaded=5441
yd_91_dark: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5441
yd_91_dark:   line 858 anchors=2
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @35
yd_91_dark:   line 859 anchors=6
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @27
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @67
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
yd_91_dark:   line 860 anchors=2
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @32
yd_91_dark:   line 861 anchors=12
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @172
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @197
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @272
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @315
yd_91_dark:   line 862 anchors=19
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @36
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @227
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @736
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @873
yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1084
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1111
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1120
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1175
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1269
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1702
yd_91_dark:   line 863 anchors=4
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @70
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @155
yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
yd_91_dark:   line 864 anchors=8
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @73
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @97
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @118
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @208
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @274
yd_91_dark:   line 865 anchors=2
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91_dark:   overlay paragraph rect=L416.0 T131.0 R1161.0 B207.0 (w745.0) link-anchor markers(2): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L416.0 T211.0 R1161.0 B401.0 (w745.0) link-anchor markers(6): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L416.0 T405.0 R1161.0 B481.0 (w745.0) link-anchor markers(2): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L416.0 T485.0 R1161.0 B675.0 (w745.0) link-anchor markers(12): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L416.0 T679.0 R1161.0 B1515.0 (w745.0) link-anchor markers(18): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(יא)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "ט" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(טז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "(יח)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
yd_91_dark: on-screen paragraphs with link-anchor overlay markers=5
yd_91_dark:   base-marker text="(ג)" paintText=n/a variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ג)" font=Mekorot size=18.33 color=f2f4bd6f rect=L564.2 T299.7 R579.8 B317.7 (w15.6)
yd_91_dark:   base-marker text="(ג)" paintText=n/a variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ג)" font=FrankRuhlCLM size=18.33 color=f2f4bd6f rect=L540.8 T299.8 R558.7 B317.8 (w17.8)
yd_91_dark:   base-marker text="(ז)" paintText=n/a variant=0 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) painted="(ז)" font=Mekorot size=18.33 color=f2f4bd6f rect=L552.7 T611.7 R565.9 B629.7 (w13.1)
yd_91_dark:   base-marker text="(ט)" paintText=n/a variant=10 (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) painted="(ט)" font=FrankRuhlCLM size=18.33 color=f2f4bd6f rect=L526.9 T611.8 R547.2 B629.8 (w20.3)
yd_91_dark: HEAD markers on screen=0
yd_91_dark:   PANE smartText="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדוקא כשהאחד מהן לח אבל אם שניהם יבשים אפילו הדחה א"צ:"
yd_91_dark:   PANE smartText="<span class="link-anchor-range">(א)</span> משנה חולין דף ק"ז וכדמפרש אביי שם רשב"א:"
yd_91_dark: CommentaryContent items=2
yd_91_dark:   item שפתי כהן על שולחן ערוך יורה דעה idx2=3303 anchorStart=35 anchorEnd=null label=א spans=1 headLike=n/a rect=L28.0 T297.0 R330.0 B396.0 (w302.0) content="<b>אלא שצריך להדיח כו'. </b>וכ' הב"ח דדו" marked=n/a
yd_91_dark:   item באר הגולה על שולחן ערוך יורה דעה idx2=1485 anchorStart=4 anchorEnd=null label=א spans=1 headLike=n/a rect=L28.0 T492.0 R330.0 B558.0 (w302.0) content="(א) משנה חולין דף ק"ז וכדמפרש אביי שם רש" marked=n/a
before/yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready yd_91_dark window=1280x800 view=1280x800 dpr=1.0
finished
```

## watch.log
```
12:38:38 watching /tmp/shots_after
12:39:41 captured oc_1 wid=8388611 size=1280x800
12:39:59 captured yd_91 wid=8388611 size=1280x800
12:40:19 captured oc_1_dark wid=8388611 size=1280x800
12:40:36 captured yd_91_dark wid=8388611 size=1280x800
12:40:39 finished
12:41:39 watching /tmp/shots_before
12:43:58 captured oc_1 wid=8388611 size=1280x800
12:44:15 captured yd_91 wid=8388611 size=1280x800
12:44:35 captured oc_1_dark wid=8388611 size=1280x800
12:44:53 captured yd_91_dark wid=8388611 size=1280x800
12:44:55 finished
```

## PNGs
after_oc_1.png 1280x800
after_oc_1_dark.png 1280x800
after_yd_91.png 1280x800
after_yd_91_dark.png 1280x800
before_oc_1.png 1280x800
before_oc_1_dark.png 1280x800
before_yd_91.png 1280x800
before_yd_91_dark.png 1280x800
cmp_oc_1.png 1280x1600
cmp_oc_1_dark.png 1280x1600
cmp_yd_91.png 1280x1600
cmp_yd_91_dark.png 1280x1600
pane_oc_1.png 720x560
pane_oc_1_dark.png 720x560
pane_yd_91.png 720x560
pane_yd_91_dark.png 720x560

## shots_4394g_test.dart (after variant; the before run used the same file with the 3 after-only fields replaced by n/a)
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

  testWidgets('commentary head letters (#4394g) $_phase', timeout: Timeout.none, (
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

    const ocPrefixes = ['מגן אברהם', 'טורי זהב', 'באר היטב'];
    const ydPrefixes = ['שפתי כהן', 'טורי זהב'];
    final oc = pick('שולחן ערוך, אורח חיים', 382);
    final yd = pick('שולחן ערוך, יורה דעה', 383);
    await capture('oc_1', oc, 4, ocPrefixes);
    await capture('yd_91', yd, 858, ydPrefixes);
    settings.add(const UpdateThemeMode(ThemeMode.dark));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('dark=${settings.state.isDarkMode}');
    await capture('oc_1_dark', oc, 4, ocPrefixes);
    await capture('yd_91_dark', yd, 858, ydPrefixes);
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
