DONE

# Real-app shots #4394 round 3 — Linux, Xvfb, library v42-20261206004418, 1280x800 DPR 1, Hebrew UI, font 25
dev=24756171f r2=4e28f47ce after=46868eecc; Flutter 3.50.1, rustc 1.100.1, clang-14, WPE 2.48.7 + lunar libs + libjpeg62; index v42 extracted.
PNGs: qa-shots/4394d3-real 1b4317c2e263deb53b3eafdd19b40f19b801bb1b

## [SHOTS] log — dev
```
phase=dev lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
dev/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
sa_oc: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: availableCommentators=31 matching=[באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2859
sa_oc: book="שולחן ערוך, אורח חיים" top line index=3 anchor=ReadingAnchor(3+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2859
sa_oc:   line 3 anchors=0
sa_oc:   line 4 anchors=25
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[א]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(א)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(א)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @10
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{א}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @10
sa_oc:     משנה ברורה => class=link-anchor-12 text="{א}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @27
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ב]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @40
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ב)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @40
sa_oc:     מגן אברהם => class=link-anchor-6 text="[א]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @40
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(ב)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @55
sa_oc:     משנה ברורה => class=link-anchor-12 text="{ב}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @55
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ב}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @55
sa_oc:     משנה ברורה => class=link-anchor-12 text="{ג}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @89
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(ג)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @115
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ג}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @115
sa_oc:     משנה ברורה => class=link-anchor-12 text="{ד}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @162
sa_oc:     מגן אברהם => class=link-anchor-6 text="[ב]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @589
sa_oc:     משנה ברורה => class=link-anchor-12 text="{ה}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @589
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(ד)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @602
sa_oc:     משנה ברורה => class=link-anchor-12 text="{ו}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @602
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ד}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @602
sa_oc:     משנה ברורה => class=link-anchor-12 text="{ז}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @628
sa_oc:     מגן אברהם => class=link-anchor-6 text="[ג]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @678
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(ה)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @701
sa_oc:     משנה ברורה => class=link-anchor-12 text="{ח}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @701
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ה}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @701
sa_oc:   line 5 anchors=4
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ג]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc:     מגן אברהם => class=link-anchor-6 text="[ד]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(ו)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @95
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ו}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @95
sa_oc:   line 6 anchors=6
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ד]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc:     משנה ברורה => class=link-anchor-12 text="{ט}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(ז)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @22
sa_oc:     משנה ברורה => class=link-anchor-12 text="{י}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @22
sa_oc:     מגן אברהם => class=link-anchor-6 text="[ה]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @41
sa_oc:     משנה ברורה => class=link-anchor-12 text="{יא}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @41
sa_oc:   line 7 anchors=6
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ה]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ג)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc:     מגן אברהם => class=link-anchor-6 text="[ו]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @8
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(ח)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @20
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ח}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @20
sa_oc:     משנה ברורה => class=link-anchor-12 text="{יב}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @34
sa_oc:   line 8 anchors=17
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ו]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(ט)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @13
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ד)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @13
sa_oc:     משנה ברורה => class=link-anchor-12 text="{יג}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @13
sa_oc:     מגן אברהם => class=link-anchor-6 text="[ז]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @16
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ז]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @30
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ח]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @43
sa_oc:     מגן אברהם => class=link-anchor-6 text="[ח]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @49
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(י)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @60
sa_oc:     משנה ברורה => class=link-anchor-12 text="{יד}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @60
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{י}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @60
sa_oc:     משנה ברורה => class=link-anchor-12 text="{טו}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @67
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ה)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @83
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(יא)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @139
sa_oc:     מגן אברהם => class=link-anchor-6 text="[ט]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @139
sa_oc:     משנה ברורה => class=link-anchor-12 text="{טז}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @139
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{יא}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @139
sa_oc:   line 9 anchors=5
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ט]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ו)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @27
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(יב)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @31
sa_oc:     מגן אברהם => class=link-anchor-6 text="[י]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @31
sa_oc:     משנה ברורה => class=link-anchor-12 text="{יז}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @31
sa_oc:   line 10 anchors=5
sa_oc:     מגן אברהם => class=link-anchor-6 text="[יא]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @28
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ז)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @106
sa_oc:     משנה ברורה => class=link-anchor-12 text="{יח}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @110
sa_oc:     באר היטב אורח חיים => class=link-anchor-4 text="(יג)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @115
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{יג}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @115
sa_oc:   overlay paragraph rect=L44.0 T172.9 R1161.0 B438.9 (w1117.0) link-anchor markers(25): ["[א]" class=link-anchor-8 scale=0.7 raised=yes, "(א)" class=link-anchor-1 scale=0.7 raised=yes, "(א)" class=link-anchor-4 scale=0.7 raised=yes, "{א}" class=link-anchor-13 scale=0.7 raised=yes, "{א}" class=link-anchor-12 scale=0.7 raised=yes, "[ב]" class=link-anchor-8 scale=0.7 raised=yes, "(ב)" class=link-anchor-1 scale=0.7 raised=yes, "[א]" class=link-anchor-6 scale=0.7 raised=yes, "(ב)" class=link-anchor-4 scale=0.7 raised=yes, "{ב}" class=link-anchor-12 scale=0.7 raised=yes, "{ב}" class=link-anchor-13 scale=0.7 raised=yes, "{ג}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "(ג)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "{ג}" class=link-anchor-13 scale=0.5833333333333334 raised=yes, "{ד}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "[ב]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "{ה}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "(ד)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "{ו}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "{ד}" class=link-anchor-13 scale=0.5833333333333334 raised=yes, "{ז}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "[ג]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "(ה)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "{ח}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "{ה}" class=link-anchor-13 scale=0.5833333333333334 raised=yes]
sa_oc:   overlay paragraph rect=L44.0 T442.9 R1161.0 B519.0 (w1117.0) link-anchor markers(4): ["[ג]" class=link-anchor-8 scale=0.7 raised=yes, "[ד]" class=link-anchor-6 scale=0.7 raised=yes, "(ו)" class=link-anchor-4 scale=0.7 raised=yes, "{ו}" class=link-anchor-13 scale=0.7 raised=yes]
sa_oc:   overlay paragraph rect=L44.0 T523.0 R1161.0 B561.0 (w1117.0) link-anchor markers(6): ["[ד]" class=link-anchor-8 scale=0.7 raised=yes, "{ט}" class=link-anchor-12 scale=0.7 raised=yes, "(ז)" class=link-anchor-4 scale=0.7 raised=yes, "{י}" class=link-anchor-12 scale=0.7 raised=yes, "[ה]" class=link-anchor-6 scale=0.7 raised=yes, "{יא}" class=link-anchor-12 scale=0.7 raised=yes]
sa_oc:   overlay paragraph rect=L44.0 T565.0 R1161.0 B603.0 (w1117.0) link-anchor markers(6): ["[ה]" class=link-anchor-8 scale=0.7 raised=yes, "(ג)" class=link-anchor-1 scale=0.7 raised=yes, "[ו]" class=link-anchor-6 scale=0.7 raised=yes, "(ח)" class=link-anchor-4 scale=0.7 raised=yes, "{ח}" class=link-anchor-13 scale=0.7 raised=yes, "{יב}" class=link-anchor-12 scale=0.7 raised=yes]
sa_oc:   overlay paragraph rect=L44.0 T607.0 R1161.0 B683.0 (w1117.0) link-anchor markers(17): ["[ו]" class=link-anchor-8 scale=0.7 raised=yes, "(ט)" class=link-anchor-4 scale=0.7 raised=yes, "(ד)" class=link-anchor-1 scale=0.7 raised=yes, "{יג}" class=link-anchor-12 scale=0.7 raised=yes, "[ז]" class=link-anchor-6 scale=0.7 raised=yes, "[ז]" class=link-anchor-8 scale=0.7 raised=yes, "[ח]" class=link-anchor-8 scale=0.7 raised=yes, "[ח]" class=link-anchor-6 scale=0.7 raised=yes, "(י)" class=link-anchor-4 scale=0.7 raised=yes, "{יד}" class=link-anchor-12 scale=0.7 raised=yes, "{י}" class=link-anchor-13 scale=0.7 raised=yes, "{טו}" class=link-anchor-12 scale=0.7 raised=yes, "(ה)" class=link-anchor-1 scale=0.5833333333333334 raised=yes, "(יא)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "[ט]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "{טז}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "{יא}" class=link-anchor-13 scale=0.5833333333333334 raised=yes]
sa_oc:   overlay paragraph rect=L44.0 T687.0 R1161.0 B725.0 (w1117.0) link-anchor markers(5): ["[ט]" class=link-anchor-8 scale=0.7 raised=yes, "(ו)" class=link-anchor-1 scale=0.7 raised=yes, "(יב)" class=link-anchor-4 scale=0.7 raised=yes, "[י]" class=link-anchor-6 scale=0.7 raised=yes, "{יז}" class=link-anchor-12 scale=0.7 raised=yes]
sa_oc:   overlay paragraph rect=L44.0 T729.0 R1161.0 B805.0 (w1117.0) link-anchor markers(5): ["[יא]" class=link-anchor-6 scale=0.7 raised=yes, "(ז)" class=link-anchor-1 scale=0.7 raised=yes, "{יח}" class=link-anchor-12 scale=0.7 raised=yes, "(יג)" class=link-anchor-4 scale=0.7 raised=yes, "{יג}" class=link-anchor-13 scale=0.7 raised=yes]
sa_oc: on-screen paragraphs with link-anchor overlay markers=7
dev/sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc window=1280x800 view=1280x800 dpr=1.0
book "שולחן ערוך, חושן משפט": matches=1 ids=[385]
sa_cm: activeCommentators(before)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט]
sa_cm: availableCommentators=33 matching=[אורים ותומים, אורים, אורים ותומים, תומים, באר הגולה על שולחן ערוך חושן משפט, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט, שפתי כהן על שולחן ערוך חושן משפט]
sa_cm: activeCommentators(now)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט] links loaded=5598
sa_cm: book="שולחן ערוך, חושן משפט" top line index=3 anchor=ReadingAnchor(3+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5598
sa_cm:   line 3 anchors=0
sa_cm:   line 4 anchors=56
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{א}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(א)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{א}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[א]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(א)" (bold=true italic=false rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[א]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{א}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(א)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @13
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-3 text="(א)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @26
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[ב]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @26
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(ב)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @31
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[•]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @31
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ב]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @47
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ב}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @47
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{ב}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @59
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ג}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @74
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ד}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @102
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(ג)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @115
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ב}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @115
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[ג]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @115
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ג]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @133
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[ד]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @179
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(ד)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @179
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ג}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @179
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-3 text="(ב)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @184
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(ב)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @184
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{ג}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @189
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(ג)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @247
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[ה]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @247
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ה}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @252
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{ד}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @259
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(ה)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @263
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ד]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @263
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ד}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @263
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[ו]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @289
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{ה}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @289
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ה]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @372
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ו}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @372
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{ו}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @385
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[ז]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @385
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ז}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @400
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ו]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @403
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ח}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @431
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[ח]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @435
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{ז}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @435
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{ח}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @442
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(ד)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @442
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ט}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @442
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ז]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @442
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(ו)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @442
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ה}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @442
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[ט]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @442
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ח]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @455
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{י}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @464
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[•]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @468
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{ט}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @485
sa_cm:   line 5 anchors=21
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ט]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[י]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @55
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(ה)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @55
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(ז)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @63
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{י}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @63
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יא}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @63
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ו}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @63
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(ו)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @63
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יב}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @68
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יג}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @74
sa_cm:     אורים ותומים, תומים => class=link-anchor-3 text="(א)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @80
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[י]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @80
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יד}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @80
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[יא]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @80
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(ז)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @80
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{יא}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @95
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{טו}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @106
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[יב]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @151
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(ח)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @193
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{יב}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @193
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ז}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @193
sa_cm:   line 6 anchors=18
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[כ]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{טז}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[יג]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יז}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @244
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ב)" (bold=true italic=false rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @244
sa_cm:     אורים ותומים, תומים => class=link-anchor-3 text="(ב)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @248
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ל]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @251
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יח}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @256
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ח}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @256
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(ט)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @259
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[מ]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @259
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(ח)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @263
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יט}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @289
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[יד]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @289
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-3 text="(ג)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @289
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(ט)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @289
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{יג}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @299
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[•]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @347
sa_cm:   line 7 anchors=15
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[נ]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{כ}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-3 text="(ד)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(י)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ס]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @19
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{כא}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @69
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[טו]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @69
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ג)" (bold=true italic=false rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @69
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(יא)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @69
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(י)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @90
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[טז]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @90
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{יד}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @97
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ט}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @97
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(יב)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @144
sa_cm:     שולחן ערוך, חושן משפט => class=link-anchor-9 text="[ב]" (bold=false italic=false rashi=true delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @189
sa_cm:   line 8 anchors=50
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ע]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{כב}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(יג)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(יד)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @52
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(יא)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @83
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[יז]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @83
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{י}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @83
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{טו}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @97
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[•]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @150
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(יב)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @158
sa_cm:     אורים ותומים, תומים => class=link-anchor-3 text="(ג)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @158
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[פ]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @158
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{כג}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @158
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ד)" (bold=true italic=false rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @158
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-3 text="(ה)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @158
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(טו)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @158
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יא}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @162
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{טז}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @165
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-3 text="(ו)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @199
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[צ]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @199
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(טז)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @199
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[יח]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @199
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ה)" (bold=true italic=false rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @199
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{יז}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @211
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יב}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @211
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-3 text="(ז)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @221
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(יז)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @221
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{כד}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @221
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{יח}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @225
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יג}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @267
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(יג)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @267
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(יד)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @315
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(יח)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @315
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-3 text="(ח)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @315
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[יט]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @326
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יד}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @326
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{יט}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @332
sa_cm:     אורים ותומים, תומים => class=link-anchor-3 text="(ד)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @332
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(טו)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @386
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[כ]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @386
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{כ}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @386
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{טו}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @386
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{כה}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @401
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[כא]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @401
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(טז)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @401
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{טז}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @401
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ו)" (bold=true italic=false rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @401
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{כא}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @444
sa_cm:     אורים ותומים, תומים => class=link-anchor-3 text="(ה)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @444
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ק]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @490
sa_cm:   line 9 anchors=12
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-7 text="[ר]" (bold=false italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-10 text="{כו}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[כב]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{כב}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @11
sa_cm:     אורים ותומים, אורים => class=link-anchor-3 text="(יז)" (bold=false italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @47
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-6 text="[כג]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @47
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-10 text="{יז}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @47
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(יט)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @47
sa_cm:     באר היטב חשן משפט => class=link-anchor-10 text="{כג}" (bold=true italic=false rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @51
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-1 text="(כ)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @62
sa_cm:     שולחן ערוך, חושן משפט => class=link-anchor-9 text="[לח]" (bold=false italic=false rashi=true delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @66
sa_cm:     שולחן ערוך, חושן משפט => class=link-anchor-9 text="[א]" (bold=false italic=false rashi=true delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @92
sa_cm:   line 10 anchors=0
sa_cm:   overlay paragraph rect=L44.0 T172.9 R1161.0 B400.9 (w1117.0) link-anchor markers(56): ["{א}" class=link-anchor-10 scale=0.7 raised=yes, "(א)" class=link-anchor-1 scale=0.7 raised=yes, "{א}" class=link-anchor-10 scale=0.7 raised=yes, "[א]" class=link-anchor-7 scale=0.7 raised=yes, "(א)" class=link-anchor-0 scale=0.7 raised=yes, "[א]" class=link-anchor-6 scale=0.7 raised=yes, "{א}" class=link-anchor-10 scale=0.7 raised=yes, "(א)" class=link-anchor-3 scale=0.7 raised=yes, "(א)" class=link-anchor-3 scale=0.7 raised=yes, "[ב]" class=link-anchor-6 scale=0.7 raised=yes, "(ב)" class=link-anchor-3 scale=0.7 raised=yes, "[•]" class=link-anchor-7 scale=0.7 raised=yes, "[ב]" class=link-anchor-7 scale=0.7 raised=yes, "{ב}" class=link-anchor-10 scale=0.7 raised=yes, "{ב}" class=link-anchor-10 scale=0.7 raised=yes, "{ג}" class=link-anchor-10 scale=0.7 raised=yes, "{ד}" class=link-anchor-10 scale=0.7 raised=yes, "(ג)" class=link-anchor-3 scale=0.7 raised=yes, "{ב}" class=link-anchor-10 scale=0.7 raised=yes, "[ג]" class=link-anchor-6 scale=0.7 raised=yes, "[ג]" class=link-anchor-7 scale=0.7 raised=yes, "[ד]" class=link-anchor-6 scale=0.7 raised=yes, "(ד)" class=link-anchor-3 scale=0.7 raised=yes, "{ג}" class=link-anchor-10 scale=0.7 raised=yes, "(ב)" class=link-anchor-3 scale=0.7 raised=yes, "(ב)" class=link-anchor-1 scale=0.7 raised=yes, "{ג}" class=link-anchor-10 scale=0.7 raised=yes, "(ג)" class=link-anchor-1 scale=0.7 raised=yes, "[ה]" class=link-anchor-6 scale=0.7 raised=yes, "{ה}" class=link-anchor-10 scale=0.7 raised=yes, "{ד}" class=link-anchor-10 scale=0.7 raised=yes, "(ה)" class=link-anchor-3 scale=0.7 raised=yes, "[ד]" class=link-anchor-7 scale=0.7 raised=yes, "{ד}" class=link-anchor-10 scale=0.7 raised=yes, "[ו]" class=link-anchor-6 scale=0.7 raised=yes, "{ה}" class=link-anchor-10 scale=0.7 raised=yes, "[ה]" class=link-anchor-7 scale=0.5833333333333334 raised=yes, "{ו}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "{ו}" class=link-anchor-10 scale=0.7 raised=yes, "[ז]" class=link-anchor-6 scale=0.7 raised=yes, "{ז}" class=link-anchor-10 scale=0.7 raised=yes, "[ו]" class=link-anchor-7 scale=0.7 raised=yes, "{ח}" class=link-anchor-10 scale=0.7 raised=yes, "[ח]" class=link-anchor-6 scale=0.7 raised=yes, "{ז}" class=link-anchor-10 scale=0.7 raised=yes, "{ח}" class=link-anchor-10 scale=0.7 raised=yes, "(ד)" class=link-anchor-1 scale=0.7 raised=yes, "{ט}" class=link-anchor-10 scale=0.7 raised=yes, "[ז]" class=link-anchor-7 scale=0.7 raised=yes, "(ו)" class=link-anchor-3 scale=0.7 raised=yes, "{ה}" class=link-anchor-10 scale=0.7 raised=yes, "[ט]" class=link-anchor-6 scale=0.7 raised=yes, "[ח]" class=link-anchor-7 scale=0.7 raised=yes, "{י}" class=link-anchor-10 scale=0.7 raised=yes, "[•]" class=link-anchor-7 scale=0.7 raised=yes, "{ט}" class=link-anchor-10 scale=0.7 raised=yes]
sa_cm:   overlay paragraph rect=L44.0 T404.9 R1161.0 B519.0 (w1117.0) link-anchor markers(21): ["[ט]" class=link-anchor-7 scale=0.7 raised=yes, "[י]" class=link-anchor-6 scale=0.7 raised=yes, "(ה)" class=link-anchor-1 scale=0.7 raised=yes, "(ז)" class=link-anchor-3 scale=0.7 raised=yes, "{י}" class=link-anchor-10 scale=0.7 raised=yes, "{יא}" class=link-anchor-10 scale=0.7 raised=yes, "{ו}" class=link-anchor-10 scale=0.7 raised=yes, "(ו)" class=link-anchor-1 scale=0.7 raised=yes, "{יב}" class=link-anchor-10 scale=0.7 raised=yes, "{יג}" class=link-anchor-10 scale=0.7 raised=yes, "(א)" class=link-anchor-3 scale=0.7 raised=yes, "[י]" class=link-anchor-7 scale=0.7 raised=yes, "{יד}" class=link-anchor-10 scale=0.7 raised=yes, "[יא]" class=link-anchor-6 scale=0.7 raised=yes, "(ז)" class=link-anchor-1 scale=0.7 raised=yes, "{יא}" class=link-anchor-10 scale=0.7 raised=yes, "{טו}" class=link-anchor-10 scale=0.7 raised=yes, "[יב]" class=link-anchor-6 scale=0.7 raised=yes, "(ח)" class=link-anchor-3 scale=0.7 raised=yes, "{יב}" class=link-anchor-10 scale=0.7 raised=yes, "{ז}" class=link-anchor-10 scale=0.7 raised=yes]
sa_cm:   overlay paragraph rect=L44.0 T523.0 R1161.0 B675.0 (w1117.0) link-anchor markers(18): ["[כ]" class=link-anchor-7 scale=0.7 raised=yes, "{טז}" class=link-anchor-10 scale=0.7 raised=yes, "[יג]" class=link-anchor-6 scale=0.7 raised=yes, "{יז}" class=link-anchor-10 scale=0.7 raised=yes, "(ב)" class=link-anchor-0 scale=0.7 raised=yes, "(ב)" class=link-anchor-3 scale=0.7 raised=yes, "[ל]" class=link-anchor-7 scale=0.7 raised=yes, "{יח}" class=link-anchor-10 scale=0.7 raised=yes, "{ח}" class=link-anchor-10 scale=0.7 raised=yes, "(ט)" class=link-anchor-3 scale=0.7 raised=yes, "[מ]" class=link-anchor-7 scale=0.7 raised=yes, "(ח)" class=link-anchor-1 scale=0.7 raised=yes, "{יט}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "[יד]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "(ג)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "(ט)" class=link-anchor-1 scale=0.5833333333333334 raised=yes, "{יג}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "[•]" class=link-anchor-7 scale=0.5833333333333334 raised=yes]
sa_cm:   overlay paragraph rect=L44.0 T679.0 R1161.0 B755.0 (w1117.0) link-anchor markers(14): ["[נ]" class=link-anchor-7 scale=0.7 raised=yes, "{כ}" class=link-anchor-10 scale=0.7 raised=yes, "(ד)" class=link-anchor-3 scale=0.7 raised=yes, "(י)" class=link-anchor-1 scale=0.7 raised=yes, "[ס]" class=link-anchor-7 scale=0.7 raised=yes, "{כא}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "[טו]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "(ג)" class=link-anchor-0 scale=0.5833333333333334 raised=yes, "(יא)" class=link-anchor-1 scale=0.5833333333333334 raised=yes, "(י)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "[טז]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "{יד}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "{ט}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "(יב)" class=link-anchor-1 scale=0.5833333333333334 raised=yes]
sa_cm:   overlay paragraph rect=L44.0 T759.0 R1161.0 B949.0 (w1117.0) link-anchor markers(50): ["[ע]" class=link-anchor-7 scale=0.7 raised=yes, "{כב}" class=link-anchor-10 scale=0.7 raised=yes, "(יג)" class=link-anchor-1 scale=0.7 raised=yes, "(יד)" class=link-anchor-1 scale=0.7 raised=yes, "(יא)" class=link-anchor-3 scale=0.7 raised=yes, "[יז]" class=link-anchor-6 scale=0.7 raised=yes, "{י}" class=link-anchor-10 scale=0.7 raised=yes, "{טו}" class=link-anchor-10 scale=0.7 raised=yes, "[•]" class=link-anchor-7 scale=0.48611111111111116 raised=yes, "(יב)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "(ג)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "[פ]" class=link-anchor-7 scale=0.5833333333333334 raised=yes, "{כג}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "(ד)" class=link-anchor-0 scale=0.5833333333333334 raised=yes, "(ה)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "(טו)" class=link-anchor-1 scale=0.5833333333333334 raised=yes, "{יא}" class=link-anchor-10 scale=0.7 raised=yes, "{טז}" class=link-anchor-10 scale=0.7 raised=yes, "(ו)" class=link-anchor-3 scale=0.7 raised=yes, "[צ]" class=link-anchor-7 scale=0.7 raised=yes, "(טז)" class=link-anchor-1 scale=0.7 raised=yes, "[יח]" class=link-anchor-6 scale=0.7 raised=yes, "(ה)" class=link-anchor-0 scale=0.7 raised=yes, "{יז}" class=link-anchor-10 scale=0.7 raised=yes, "{יב}" class=link-anchor-10 scale=0.7 raised=yes, "(ז)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "(יז)" class=link-anchor-1 scale=0.5833333333333334 raised=yes, "{כד}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "{יח}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "{יג}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "(יג)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "(יד)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "(יח)" class=link-anchor-1 scale=0.5833333333333334 raised=yes, "(ח)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "[יט]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "{יד}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "{יט}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "(ד)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "(טו)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "[כ]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "{כ}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "{טו}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "{כה}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "[כא]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "(טז)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "{טז}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "(ו)" class=link-anchor-0 scale=0.5833333333333334 raised=yes, "{כא}" class=link-anchor-10 scale=0.5833333333333334 raised=yes, "(ה)" class=link-anchor-3 scale=0.5833333333333334 raised=yes, "[ק]" class=link-anchor-7 scale=0.48611111111111116 raised=yes]
sa_cm: on-screen paragraphs with link-anchor overlay markers=5
dev/sa_cm navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_cm navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_cm window=1280x800 view=1280x800 dpr=1.0
book "משנה ברורה": matches=1 ids=[3860]
mb: activeCommentators(before)=[שער הציון]
mb: availableCommentators=1 matching=[שער הציון]
mb: activeCommentators(now)=[שער הציון] links loaded=645
mb: book="משנה ברורה" top line index=28 anchor=ReadingAnchor(28+0.0 @ 0.05065123010130246) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=645
mb:   line 28 anchors=0
mb:   line 29 anchors=2
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="(א)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @0
mb:     שער הציון => class=link-anchor-1 text="(א)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @94
mb:   line 30 anchors=5
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="(ב)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @0
mb:     שער הציון => class=link-anchor-1 text="(ב)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @217
mb:     שער הציון => class=link-anchor-1 text="(ג)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @276
mb:     שער הציון => class=link-anchor-1 text="(ד)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @699
mb:     שער הציון => class=link-anchor-1 text="(ה)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @825
mb:   line 31 anchors=3
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="(ג)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @0
mb:     שער הציון => class=link-anchor-1 text="(ו)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @37
mb:     משנה ברורה => class=link-anchor-12 text="{ט}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @90
mb:   line 32 anchors=1
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="(ד)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @0
mb:   line 33 anchors=1
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="(ה)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @0
mb:   line 34 anchors=3
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="(ו)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @0
mb:     שער הציון => class=link-anchor-1 text="(ז)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @24
mb:     שער הציון => class=link-anchor-1 text="(ח)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @145
mb:   line 35 anchors=2
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="(ז)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @0
mb:     שער הציון => class=link-anchor-1 text="(ט)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @33
mb:   overlay paragraph rect=L456.0 T194.5 R1157.0 B460.5 (w701.0) link-anchor markers(1): ["(א)" class=link-anchor-1 scale=0.7 raised=yes]
mb:   overlay paragraph rect=L456.0 T464.5 R1157.0 B996.5 (w701.0) link-anchor markers(4): ["(ב)" class=link-anchor-1 scale=0.7 raised=yes, "(ג)" class=link-anchor-1 scale=0.7 raised=yes, "(ד)" class=link-anchor-1 scale=0.7 raised=yes, "(ה)" class=link-anchor-1 scale=0.7 raised=yes]
mb: on-screen paragraphs with link-anchor overlay markers=2
dev/mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mb window=1280x800 view=1280x800 dpr=1.0
finished
16:20:13 watching /tmp/shots_dev
16:21:06 captured sa_oc wid=8388611 size=1280x800
16:21:28 captured sa_cm wid=8388611 size=1280x800
16:21:42 captured mb wid=8388611 size=1280x800
16:21:43 finished
```

## [SHOTS] log — r2
```
phase=r2 lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
r2/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
sa_oc: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: availableCommentators=31 matching=[באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2859
sa_oc: book="שולחן ערוך, אורח חיים" top line index=3 anchor=ReadingAnchor(3+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2859
sa_oc:   line 3 anchors=0
sa_oc:   line 4 anchors=25
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @10
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @10
sa_oc:     משנה ברורה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @27
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @40
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @40
sa_oc:     מגן אברהם => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @40
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @55
sa_oc:     משנה ברורה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @55
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @55
sa_oc:     משנה ברורה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @89
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @115
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @115
sa_oc:     משנה ברורה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @162
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @589
sa_oc:     משנה ברורה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @589
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @602
sa_oc:     משנה ברורה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @602
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @602
sa_oc:     משנה ברורה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @628
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @678
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @701
sa_oc:     משנה ברורה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @701
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @701
sa_oc:   line 5 anchors=4
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @95
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @95
sa_oc:   line 6 anchors=6
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     משנה ברורה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @22
sa_oc:     משנה ברורה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @22
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @41
sa_oc:     משנה ברורה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @41
sa_oc:   line 7 anchors=6
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @8
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @20
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @20
sa_oc:     משנה ברורה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @34
sa_oc:   line 8 anchors=17
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @13
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @13
sa_oc:     משנה ברורה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @13
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @16
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @30
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @43
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @49
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @60
sa_oc:     משנה ברורה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @60
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @60
sa_oc:     משנה ברורה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @67
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @83
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @139
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @139
sa_oc:     משנה ברורה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @139
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @139
sa_oc:   line 9 anchors=5
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @27
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @31
sa_oc:     מגן אברהם => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @31
sa_oc:     משנה ברורה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @31
sa_oc:   line 10 anchors=5
sa_oc:     מגן אברהם => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @28
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @106
sa_oc:     משנה ברורה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @110
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @115
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @115
sa_oc:   overlay paragraph rect=L44.0 T172.9 R1161.0 B400.9 (w1117.0) link-anchor markers(17): ["א" class=link-anchor-4 scale=0.68 raised=yes, "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T404.9 R1161.0 B480.9 (w1117.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T484.9 R1161.0 B523.0 (w1117.0) link-anchor markers(3): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T527.0 R1161.0 B565.0 (w1117.0) link-anchor markers(5): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "[ג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T569.0 R1161.0 B645.0 (w1117.0) link-anchor markers(13): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T649.0 R1161.0 B687.0 (w1117.0) link-anchor markers(4): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T691.0 R1161.0 B767.0 (w1117.0) link-anchor markers(4): ["(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T771.0 R1161.0 B809.0 (w1117.0) link-anchor markers(4): ["י" class=link-anchor-4 scale=0.68 raised=yes, "[ח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc: on-screen paragraphs with link-anchor overlay markers=8
r2/sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc window=1280x800 view=1280x800 dpr=1.0
book "שולחן ערוך, חושן משפט": matches=1 ids=[385]
sa_cm: activeCommentators(before)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט]
sa_cm: availableCommentators=33 matching=[אורים ותומים, אורים, אורים ותומים, תומים, באר הגולה על שולחן ערוך חושן משפט, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט, שפתי כהן על שולחן ערוך חושן משפט]
sa_cm: activeCommentators(now)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט] links loaded=5598
sa_cm: book="שולחן ערוך, חושן משפט" top line index=3 anchor=ReadingAnchor(3+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5598
sa_cm:   line 3 anchors=0
sa_cm:   line 4 anchors=56
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{א}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{א}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{א}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @4
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[א]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @13
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{א}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @26
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @26
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ב]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @31
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @31
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @47
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @47
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @59
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @74
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @102
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @115
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @115
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @115
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @133
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @179
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @179
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @179
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @184
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @184
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @189
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @247
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @247
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ה}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @252
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @259
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ה]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @263
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @263
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @263
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @289
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @289
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @372
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @372
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @385
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @385
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @400
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @403
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ח}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @431
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @435
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @435
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @442
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @442
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ט}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @442
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @442
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ו]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @442
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ה}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @442
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ט]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @442
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @455
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{י}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @464
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @468
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @485
sa_cm:   line 5 anchors=21
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[י]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @55
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @55
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ז]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @63
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @63
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יא}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @63
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @63
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @63
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @68
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @74
sa_cm:     אורים ותומים, תומים => class=link-anchor-14 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @80
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @80
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @80
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יא]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @80
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @80
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @95
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{טו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @106
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יב]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @151
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ח]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @193
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @193
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @193
sa_cm:   line 6 anchors=18
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="כ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{טז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יג]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @244
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @244
sa_cm:     אורים ותומים, תומים => class=link-anchor-14 text="(ב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @248
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ל" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @251
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יח}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @256
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ח}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @256
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ט]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @259
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="מ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @259
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @263
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יט}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @289
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יד]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @289
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @289
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @289
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @299
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @347
sa_cm:   line 7 anchors=15
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="נ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כ}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ס" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @19
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כא}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @69
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טו]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @69
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @69
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @69
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[י]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @90
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טז]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @90
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @97
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ט}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @97
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @144
sa_cm:     שולחן ערוך, חושן משפט => class=link-anchor-17 text="{ב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @189
sa_cm:   line 8 anchors=50
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ע" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @52
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[יא]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @83
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יז]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @83
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{י}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @83
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @97
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @150
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[יב]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @158
sa_cm:     אורים ותומים, תומים => class=link-anchor-14 text="(ג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @158
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="פ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @158
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @158
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @158
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ה}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @158
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @158
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יא}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @162
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @165
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @199
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="צ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @199
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @199
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יח]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @199
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ה}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @199
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @211
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @211
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @221
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @221
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @221
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @225
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @267
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[יג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @267
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[יד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @315
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @315
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ח}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @315
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יט]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @326
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @326
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @332
sa_cm:     אורים ותומים, תומים => class=link-anchor-14 text="(ד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @332
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[טו]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @386
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כ]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @386
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @386
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{טו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @386
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כה}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @401
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כא]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @401
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[טז]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @401
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{טז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @401
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @401
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @444
sa_cm:     אורים ותומים, תומים => class=link-anchor-14 text="(ה)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @444
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ק" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @490
sa_cm:   line 9 anchors=12
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ר" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כב]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @11
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[יז]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @47
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כג]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @47
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @47
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @47
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(כג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @51
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @62
sa_cm:     שולחן ערוך, חושן משפט => class=link-anchor-17 text="{לח}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @66
sa_cm:     שולחן ערוך, חושן משפט => class=link-anchor-17 text="{א}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @92
sa_cm:   line 10 anchors=0
sa_cm:   overlay paragraph rect=L44.0 T172.9 R1161.0 B400.9 (w1117.0) link-anchor markers(48): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[א]" class=link-anchor-15 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-15 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.68 raised=yes, "ב" class=link-anchor-4 scale=0.68 raised=yes, "{ב}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-16 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-15 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-15 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ה}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-15 scale=0.76 raised=no(baseline), "ד" class=link-anchor-4 scale=0.68 raised=yes, "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{ו}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "ה" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{ז}" class=link-anchor-16 scale=0.76 raised=no(baseline), "ו" class=link-anchor-4 scale=0.68 raised=yes, "{ח}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "[ו]" class=link-anchor-15 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ט}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "{י}" class=link-anchor-16 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
sa_cm:   overlay paragraph rect=L44.0 T404.9 R1161.0 B519.0 (w1117.0) link-anchor markers(19): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "[י]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ז]" class=link-anchor-15 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יב}" class=link-anchor-16 scale=0.76 raised=no(baseline), "{יג}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-14 scale=0.76 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "{יד}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ח]" class=link-anchor-15 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
sa_cm:   overlay paragraph rect=L44.0 T523.0 R1161.0 B675.0 (w1117.0) link-anchor markers(15): ["כ" class=link-anchor-4 scale=0.68 raised=yes, "{טז}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-14 scale=0.76 raised=no(baseline), "ל" class=link-anchor-4 scale=0.68 raised=yes, "{יח}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-15 scale=0.76 raised=no(baseline), "מ" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יט}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "•" class=link-anchor-4 scale=0.5666666666666668 raised=yes]
sa_cm:   overlay paragraph rect=L44.0 T679.0 R1161.0 B755.0 (w1117.0) link-anchor markers(11): ["נ" class=link-anchor-4 scale=0.68 raised=yes, "{כ}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ס" class=link-anchor-4 scale=0.68 raised=yes, "{כא}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[י]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
sa_cm:   overlay paragraph rect=L44.0 T759.0 R1161.0 B949.0 (w1117.0) link-anchor markers(36): ["{כב}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ע" class=link-anchor-4 scale=0.68 raised=yes, "(יד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[יא]" class=link-anchor-15 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "פ" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יב]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-14 scale=0.6333333333333334 raised=no(baseline), "{כג}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "צ" class=link-anchor-4 scale=0.68 raised=yes, "[יח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{כד}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יד]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "[יט]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יט)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ד)" class=link-anchor-14 scale=0.6333333333333334 raised=no(baseline), "(כ)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[כ]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[טו]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "{כה}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "[כא]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[טז]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-14 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "ק" class=link-anchor-4 scale=0.4722222222222223 raised=yes]
sa_cm: on-screen paragraphs with link-anchor overlay markers=5
r2/sa_cm navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_cm navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_cm window=1280x800 view=1280x800 dpr=1.0
book "משנה ברורה": matches=1 ids=[3860]
mb: activeCommentators(before)=[שער הציון]
mb: availableCommentators=1 matching=[שער הציון]
mb: activeCommentators(now)=[שער הציון] links loaded=645
mb: book="משנה ברורה" top line index=28 anchor=ReadingAnchor(28+0.0 @ 0.05065123010130246) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=645
mb:   line 28 anchors=0
mb:   line 29 anchors=2
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:     שער הציון => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @94
mb:   line 30 anchors=5
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:     שער הציון => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @217
mb:     שער הציון => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @276
mb:     שער הציון => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @699
mb:     שער הציון => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @825
mb:   line 31 anchors=3
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:     שער הציון => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @37
mb:     משנה ברורה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @90
mb:   line 32 anchors=1
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:   line 33 anchors=1
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:   line 34 anchors=3
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:     שער הציון => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @24
mb:     שער הציון => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @145
mb:   line 35 anchors=2
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:     שער הציון => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @33
mb:   overlay paragraph rect=L456.0 T194.5 R1157.0 B460.5 (w701.0) link-anchor markers(1): ["(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
mb:   overlay paragraph rect=L456.0 T464.5 R1157.0 B996.5 (w701.0) link-anchor markers(4): ["(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
mb: on-screen paragraphs with link-anchor overlay markers=2
r2/mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mb window=1280x800 view=1280x800 dpr=1.0
finished
16:21:50 watching /tmp/shots_r2
16:24:16 captured sa_oc wid=8388611 size=1280x800
16:24:30 captured sa_cm wid=8388611 size=1280x800
16:24:45 captured mb wid=8388611 size=1280x800
16:24:46 finished
```

## [SHOTS] log — after
```
phase=after lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
sa_oc: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: availableCommentators=31 matching=[באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2859
sa_oc: book="שולחן ערוך, אורח חיים" top line index=3 anchor=ReadingAnchor(3+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2859
sa_oc:   line 3 anchors=0
sa_oc:   line 4 anchors=25
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @10
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @10
sa_oc:     משנה ברורה => class=link-anchor-10 text="{א}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @27
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @40
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @40
sa_oc:     מגן אברהם => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @40
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @55
sa_oc:     משנה ברורה => class=link-anchor-10 text="{ב}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @55
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @55
sa_oc:     משנה ברורה => class=link-anchor-10 text="{ג}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @89
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @115
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @115
sa_oc:     משנה ברורה => class=link-anchor-10 text="{ד}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @162
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @589
sa_oc:     משנה ברורה => class=link-anchor-10 text="{ה}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @589
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @602
sa_oc:     משנה ברורה => class=link-anchor-10 text="{ו}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @602
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @602
sa_oc:     משנה ברורה => class=link-anchor-10 text="{ז}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @628
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @678
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @701
sa_oc:     משנה ברורה => class=link-anchor-10 text="{ח}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @701
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @701
sa_oc:   line 5 anchors=4
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @95
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @95
sa_oc:   line 6 anchors=6
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     משנה ברורה => class=link-anchor-10 text="{ט}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @22
sa_oc:     משנה ברורה => class=link-anchor-10 text="{י}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @22
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @41
sa_oc:     משנה ברורה => class=link-anchor-10 text="{יא}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @41
sa_oc:   line 7 anchors=6
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @8
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @20
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @20
sa_oc:     משנה ברורה => class=link-anchor-10 text="{יב}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @34
sa_oc:   line 8 anchors=17
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @13
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @13
sa_oc:     משנה ברורה => class=link-anchor-10 text="{יג}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @13
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @16
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @30
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @43
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @49
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @60
sa_oc:     משנה ברורה => class=link-anchor-10 text="{יד}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @60
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @60
sa_oc:     משנה ברורה => class=link-anchor-10 text="{טו}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @67
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @83
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @139
sa_oc:     מגן אברהם => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @139
sa_oc:     משנה ברורה => class=link-anchor-10 text="{טז}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @139
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @139
sa_oc:   line 9 anchors=5
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @27
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @31
sa_oc:     מגן אברהם => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @31
sa_oc:     משנה ברורה => class=link-anchor-10 text="{יז}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @31
sa_oc:   line 10 anchors=5
sa_oc:     מגן אברהם => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @28
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @106
sa_oc:     משנה ברורה => class=link-anchor-10 text="{יח}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @110
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @115
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @115
sa_oc:   overlay paragraph rect=L44.0 T172.9 R1161.0 B438.9 (w1117.0) link-anchor markers(25): ["א" class=link-anchor-4 scale=0.68 raised=yes, "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-10 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ה}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ו}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T442.9 R1161.0 B519.0 (w1117.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T523.0 R1161.0 B561.0 (w1117.0) link-anchor markers(6): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "{ט}" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יא}" class=link-anchor-10 scale=0.88 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T565.0 R1161.0 B603.0 (w1117.0) link-anchor markers(6): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "[ג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-10 scale=0.88 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T607.0 R1161.0 B683.0 (w1117.0) link-anchor markers(17): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-10 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{טז}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T687.0 R1161.0 B725.0 (w1117.0) link-anchor markers(5): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-10 scale=0.88 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L44.0 T729.0 R1161.0 B805.0 (w1117.0) link-anchor markers(5): ["(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יח}" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc: on-screen paragraphs with link-anchor overlay markers=7
after/sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc window=1280x800 view=1280x800 dpr=1.0
book "שולחן ערוך, חושן משפט": matches=1 ids=[385]
sa_cm: activeCommentators(before)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט]
sa_cm: availableCommentators=33 matching=[אורים ותומים, אורים, אורים ותומים, תומים, באר הגולה על שולחן ערוך חושן משפט, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט, שפתי כהן על שולחן ערוך חושן משפט]
sa_cm: activeCommentators(now)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט] links loaded=5598
sa_cm: book="שולחן ערוך, חושן משפט" top line index=3 anchor=ReadingAnchor(3+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5598
sa_cm:   line 3 anchors=0
sa_cm:   line 4 anchors=56
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{א}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{א}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @4
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @4
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[א]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @13
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-10 text="{א}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @26
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @26
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ב]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @31
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @31
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @47
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @47
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @59
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @74
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @102
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @115
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @115
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @115
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @133
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @179
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @179
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @179
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ב}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @184
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @184
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @189
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @247
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @247
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ה}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @252
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @259
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ה]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @263
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @263
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @263
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @289
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @289
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @372
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @372
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @385
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @385
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @400
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @403
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ח}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @431
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @435
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @435
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @442
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @442
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{ט}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @442
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @442
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ו]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @442
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ה}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @442
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ט]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @442
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @455
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{י}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @464
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @468
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @485
sa_cm:   line 5 anchors=21
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[י]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @55
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @55
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ז]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @63
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @63
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יא}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @63
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @63
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @63
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @68
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @74
sa_cm:     אורים ותומים, תומים => class=link-anchor-14 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @80
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @80
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @80
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יא]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @80
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @80
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @95
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{טו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @106
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יב]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @151
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ח]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @193
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @193
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @193
sa_cm:   line 6 anchors=18
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="כ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{טז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יג]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @244
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @244
sa_cm:     אורים ותומים, תומים => class=link-anchor-14 text="(ב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @248
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ל" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @251
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יח}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @256
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ח}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @256
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[ט]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @259
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="מ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @259
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @263
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{יט}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @289
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יד]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @289
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ג}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @289
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @289
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @299
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @347
sa_cm:   line 7 anchors=15
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="נ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כ}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ד}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ס" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @19
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כא}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @69
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טו]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @69
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @69
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @69
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[י]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @90
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טז]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @90
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @97
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ט}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @97
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @144
sa_cm:     שולחן ערוך, חושן משפט => class=link-anchor-17 text="{ב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @189
sa_cm:   line 8 anchors=50
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ע" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @52
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[יא]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @83
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יז]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @83
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{י}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @83
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @97
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @150
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[יב]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @158
sa_cm:     אורים ותומים, תומים => class=link-anchor-14 text="(ג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @158
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="פ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @158
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @158
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @158
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ה}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @158
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @158
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{יא}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @162
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @165
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ו}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @199
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="צ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @199
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @199
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יח]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @199
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @199
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @211
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{יב}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @211
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ז}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @221
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @221
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @221
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @225
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{יג}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @267
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[יג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @267
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[יד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @315
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @315
sa_cm:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-10 text="{ח}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @315
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יט]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @326
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{יד}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @326
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @332
sa_cm:     אורים ותומים, תומים => class=link-anchor-14 text="(ד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @332
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[טו]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @386
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כ]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @386
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @386
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{טו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @386
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כה}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @401
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כא]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @401
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[טז]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @401
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{טז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @401
sa_cm:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @401
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @444
sa_cm:     אורים ותומים, תומים => class=link-anchor-14 text="(ה)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @444
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ק" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @490
sa_cm:   line 9 anchors=12
sa_cm:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ר" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_cm:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-16 text="{כו}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=false) @4
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כב]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @11
sa_cm:     אורים ותומים, אורים => class=link-anchor-15 text="[יז]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=true) @47
sa_cm:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כג]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @47
sa_cm:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-17 text="{יז}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @47
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @47
sa_cm:     באר היטב חשן משפט => class=link-anchor-2 text="(כג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @51
sa_cm:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @62
sa_cm:     שולחן ערוך, חושן משפט => class=link-anchor-17 text="{לח}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @66
sa_cm:     שולחן ערוך, חושן משפט => class=link-anchor-17 text="{א}" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter={x} bold=true) @92
sa_cm:   line 10 anchors=0
sa_cm:   overlay paragraph rect=L44.0 T172.9 R1161.0 B400.9 (w1117.0) link-anchor markers(56): ["{א}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{א}" class=link-anchor-17 scale=0.76 raised=no(baseline), "א" class=link-anchor-4 scale=0.68 raised=yes, "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-15 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-15 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.68 raised=yes, "ב" class=link-anchor-4 scale=0.68 raised=yes, "{ב}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-16 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-15 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-17 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-15 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-17 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{ה}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-15 scale=0.76 raised=no(baseline), "ד" class=link-anchor-4 scale=0.68 raised=yes, "{ד}" class=link-anchor-17 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "{ו}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{ז}" class=link-anchor-16 scale=0.76 raised=no(baseline), "ו" class=link-anchor-4 scale=0.68 raised=yes, "{ח}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ט}" class=link-anchor-16 scale=0.76 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "[ו]" class=link-anchor-15 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-17 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-1 scale=0.88 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "{י}" class=link-anchor-16 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
sa_cm:   overlay paragraph rect=L44.0 T404.9 R1161.0 B519.0 (w1117.0) link-anchor markers(21): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "[י]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ז]" class=link-anchor-15 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-16 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-17 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יב}" class=link-anchor-16 scale=0.76 raised=no(baseline), "{יג}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-14 scale=0.76 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "{יד}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ח]" class=link-anchor-15 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-17 scale=0.76 raised=no(baseline)]
sa_cm:   overlay paragraph rect=L44.0 T523.0 R1161.0 B675.0 (w1117.0) link-anchor markers(18): ["כ" class=link-anchor-4 scale=0.68 raised=yes, "{טז}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-16 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-14 scale=0.76 raised=no(baseline), "ל" class=link-anchor-4 scale=0.68 raised=yes, "{יח}" class=link-anchor-16 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-17 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-15 scale=0.76 raised=no(baseline), "מ" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יט}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "{ג}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "•" class=link-anchor-4 scale=0.5666666666666668 raised=yes]
sa_cm:   overlay paragraph rect=L44.0 T679.0 R1161.0 B755.0 (w1117.0) link-anchor markers(14): ["נ" class=link-anchor-4 scale=0.68 raised=yes, "{כ}" class=link-anchor-16 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ס" class=link-anchor-4 scale=0.68 raised=yes, "{כא}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[י]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ט}" class=link-anchor-17 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
sa_cm:   overlay paragraph rect=L44.0 T759.0 R1161.0 B949.0 (w1117.0) link-anchor markers(50): ["ע" class=link-anchor-4 scale=0.68 raised=yes, "{כב}" class=link-anchor-16 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[יא]" class=link-anchor-15 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{י}" class=link-anchor-17 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "[יב]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-14 scale=0.6333333333333334 raised=no(baseline), "פ" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "{כג}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{יא}" class=link-anchor-17 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-10 scale=0.88 raised=no(baseline), "צ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[יח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-17 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{כד}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{יג}" class=link-anchor-17 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ח}" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[יט]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "{יד}" class=link-anchor-17 scale=0.6333333333333334 raised=no(baseline), "(יט)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ד)" class=link-anchor-14 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "[כ]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(כ)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{טו}" class=link-anchor-17 scale=0.6333333333333334 raised=no(baseline), "{כה}" class=link-anchor-16 scale=0.6333333333333334 raised=no(baseline), "[כא]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[טז]" class=link-anchor-15 scale=0.6333333333333334 raised=no(baseline), "{טז}" class=link-anchor-17 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-14 scale=0.6333333333333334 raised=no(baseline), "ק" class=link-anchor-4 scale=0.4722222222222223 raised=yes]
sa_cm: on-screen paragraphs with link-anchor overlay markers=5
after/sa_cm navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_cm navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_cm window=1280x800 view=1280x800 dpr=1.0
book "משנה ברורה": matches=1 ids=[3860]
mb: activeCommentators(before)=[שער הציון]
mb: availableCommentators=1 matching=[שער הציון]
mb: activeCommentators(now)=[שער הציון] links loaded=648
mb: book="משנה ברורה" top line index=28 anchor=ReadingAnchor(28+0.0 @ 0.05065123010130246) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=648
mb:   line 28 anchors=0
mb:   line 29 anchors=2
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:     שער הציון => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @94
mb:   line 30 anchors=5
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:     שער הציון => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @217
mb:     שער הציון => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @276
mb:     שער הציון => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @699
mb:     שער הציון => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @825
mb:   line 31 anchors=3
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:     שער הציון => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @37
mb:     משנה ברורה => class=link-anchor-10 text="{ט}" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter={x} bold=false) @90
mb:   line 32 anchors=1
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:   line 33 anchors=1
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:   line 34 anchors=3
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:     שער הציון => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @24
mb:     שער הציון => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @145
mb:   line 35 anchors=2
mb:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @0
mb:     שער הציון => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @33
mb:   overlay paragraph rect=L456.0 T194.5 R1157.0 B460.5 (w701.0) link-anchor markers(1): ["(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
mb:   overlay paragraph rect=L456.0 T464.5 R1157.0 B996.5 (w701.0) link-anchor markers(4): ["(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
mb: on-screen paragraphs with link-anchor overlay markers=2
after/mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mb window=1280x800 view=1280x800 dpr=1.0
finished
16:24:46 watching /tmp/shots_after
16:27:09 captured sa_oc wid=8388611 size=1280x800
16:27:23 captured sa_cm wid=8388611 size=1280x800
16:27:37 captured mb wid=8388611 size=1280x800
16:27:37 finished
```

## Test file (local only)
```dart
// Local-only helper for the #4394 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_4394d3_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<dev|r2|after>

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
        'delimiter=${d.open}x${d.close} bold=${v.bold}';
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

  testWidgets('commentary marker tiers (#4394 round 3) $_phase', timeout: Timeout.none, (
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
      _uiCheck('$_phase/$name');
      await _shot(tester, name);
    }

    // a. שולחן ערוך אורח חיים סימן א — with משנה ברורה
    final sa = pick('שולחן ערוך, אורח חיים', 382);
    await capture('sa_oc', sa, 3, const ['מגן אברהם', 'טורי זהב', 'באר היטב', 'שערי תשובה', 'באר הגולה', 'משנה ברורה']);
    // b. שולחן ערוך חושן משפט סימן א — with קצות החושן and נתיבות המשפט
    final cm = pick('שולחן ערוך, חושן משפט', 385);
    await capture('sa_cm', cm, 3, const ['באר הגולה', 'ביאור הגר"א', 'מאירת עיניים', 'באר היטב', 'שפתי כהן', 'אורים ותומים', 'נתיבות המשפט', 'קצות החושן']);
    // c. unchanged since round 2: משנה ברורה סימן א with שער הציון
    await capture('mb', pick('משנה ברורה', 3860), 28, const ['שער הציון']);
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
