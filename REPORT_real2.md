DONE

# 4394f QA real2 shots — AFTER only re-shot (QA swap), BEFORE reused from qa-shots/4394f-real @ 0e11288f8 (same upstream/dev 389c137e4, same v42 library, same test, same window 1280x800 DPR1)
Env: Ubuntu 24.04 native, Xvfb 1920x1080 + openbox, Flutter 3.50.1, WPE 2.48.7 (+lunar libicu72/libavif15/libdav1d6, libjpeg62 from libjpeg-turbo 2.1.5), library v42-20261206004418 (no search index).
AFTER = feat/commentary-marker-spacing-4394f + QA commits 2e4f5fff5, c7a1d5b04 (worktree at c7a1d5b04). PNGs: qa-shots/4394f-real2 @ cb1c622ea. cmp_* = before top / after bottom (convert -append). Images not opened; state from log.
First AFTER run aborted (indexing toast on first launch, same as the author's first run); second run clean (indexingTexts=[] before every shot).
Pixel diff vs previous after (eee79591b): oc_1 62867, yd_91 56911, cm_1 88030, tur_oc_1 0 (Tur not affected).

## [SHOTS] log — after (QA)
```
phase=after lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
book "שולחן ערוך, יורה דעה": matches=1 ids=[383]
book "שולחן ערוך, חושן משפט": matches=1 ids=[385]
book "טור": matches=1 ids=[380]
oc_1: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
oc_1: availableCommentators=31 matching=[אשל אברהם על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
oc_1: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2965
oc_1: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2965
oc_1:   line 4 anchors=26
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @10
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
oc_1:     משנה ברורה => class=link-anchor-16 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @27
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @40
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
oc_1:     מגן אברהם => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @40
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @55
oc_1:     משנה ברורה => class=link-anchor-16 text="{ב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @55
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @55
oc_1:     משנה ברורה => class=link-anchor-16 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @89
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
oc_1:     משנה ברורה => class=link-anchor-16 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @162
oc_1:     מגן אברהם => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @589
oc_1:     משנה ברורה => class=link-anchor-16 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @589
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @602
oc_1:     משנה ברורה => class=link-anchor-16 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @602
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @602
oc_1:     משנה ברורה => class=link-anchor-16 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @628
oc_1:     מגן אברהם => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @678
oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @678
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @701
oc_1:     משנה ברורה => class=link-anchor-16 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @701
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @701
oc_1:   line 5 anchors=6
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     מגן אברהם => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @95
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @95
oc_1:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @107
oc_1:   line 6 anchors=7
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     משנה ברורה => class=link-anchor-16 text="{ט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @4
oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @22
oc_1:     משנה ברורה => class=link-anchor-16 text="{י}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @22
oc_1:     מגן אברהם => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @41
oc_1:     משנה ברורה => class=link-anchor-16 text="{יא}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @41
oc_1:   line 7 anchors=6
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1:     מגן אברהם => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @8
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @20
oc_1:     משנה ברורה => class=link-anchor-16 text="{יב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @34
oc_1:   line 8 anchors=19
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1:     משנה ברורה => class=link-anchor-16 text="{יג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @13
oc_1:     מגן אברהם => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @30
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
oc_1:     מגן אברהם => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @49
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @60
oc_1:     משנה ברורה => class=link-anchor-16 text="{יד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @60
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @60
oc_1:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @67
oc_1:     משנה ברורה => class=link-anchor-16 text="{טו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @67
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @83
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @139
oc_1:     מגן אברהם => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @139
oc_1:     משנה ברורה => class=link-anchor-16 text="{טז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @139
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @139
oc_1:   line 9 anchors=5
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @31
oc_1:     מגן אברהם => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @31
oc_1:     משנה ברורה => class=link-anchor-16 text="{יז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @31
oc_1:   line 10 anchors=7
oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
oc_1:     מגן אברהם => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @28
oc_1:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @101
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @106
oc_1:     משנה ברורה => class=link-anchor-16 text="{יח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @110
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
oc_1:   line 11 anchors=6
oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1:     משנה ברורה => class=link-anchor-16 text="{יט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @9
oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @23
oc_1:     משנה ברורה => class=link-anchor-16 text="{כ}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @23
oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @23
oc_1:   overlay paragraph rect=L44.0 T130.9 R1161.0 B396.9 (w1117.0) link-anchor markers(26): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-16 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{ה}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ו}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
oc_1:   overlay paragraph rect=L44.0 T400.9 R1161.0 B476.9 (w1117.0) link-anchor markers(6): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline)]
oc_1:   overlay paragraph rect=L44.0 T480.9 R1161.0 B519.0 (w1117.0) link-anchor markers(7): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "{ט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{יא}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L44.0 T523.0 R1161.0 B561.0 (w1117.0) link-anchor markers(6): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L44.0 T565.0 R1161.0 B641.0 (w1117.0) link-anchor markers(19): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{טז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
oc_1:   overlay paragraph rect=L44.0 T645.0 R1161.0 B683.0 (w1117.0) link-anchor markers(5): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
oc_1:   overlay paragraph rect=L44.0 T687.0 R1161.0 B763.0 (w1117.0) link-anchor markers(7): ["{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יח}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
oc_1:   overlay paragraph rect=L44.0 T767.0 R1161.0 B805.0 (w1117.0) link-anchor markers(6): ["י" class=link-anchor-4 scale=0.68 raised=yes, "{יט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{כ}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
oc_1: on-screen paragraphs with link-anchor overlay markers=8
oc_1: GAPS markers measured=63 asymmetric(>1px)=36 maxDiff=6.9px
oc_1:   gap "(א) א⟨nbsp⟩(א)⟨nbsp⟩יתגבר " (א) gapBefore=5.2 gapAfter=6.6
oc_1:   gap ")⟨nbsp⟩יתגבר (א)⟨nbsp⟩[א]⟨nbsp⟩כא" (א) gapBefore=8.1 gapAfter=5.7
oc_1:   gap "גבר (א)⟨nbsp⟩[א]⟨nbsp⟩כארי ל" [א] gapBefore=5.7 gapAfter=5.7
oc_1:   gap "ד בבוקר {א}⟨nbsp⟩לעבודת" {א} gapBefore=8.1 gapAfter=6.6
oc_1:   gap "בוראו ב⟨nbsp⟩(ב)⟨nbsp⟩(א)⟨nbsp⟩שי" (ב) gapBefore=5.2 gapAfter=6.6
oc_1:   gap "ו ב⟨nbsp⟩(ב)⟨nbsp⟩(א)⟨nbsp⟩שיהא ה" (א) gapBefore=6.6 gapAfter=6.5
oc_1:   gap "א מעורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב" (ב) gapBefore=8.1 gapAfter=5.7
oc_1:   gap "ורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב]⟨nbsp⟩הש" {ב} gapBefore=5.7 gapAfter=6.6
oc_1:   gap "(ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב]⟨nbsp⟩השחר: " [ב] gapBefore=6.6 gapAfter=5.7
oc_1:   gap "ר). הגה (ג)⟨nbsp⟩[ג]⟨nbsp⟩שו" (ג) gapBefore=8.0 gapAfter=4.8
oc_1:   gap "הגה (ג)⟨nbsp⟩[ג]⟨nbsp⟩שויתי " [ג] gapBefore=4.8 gapAfter=4.8
oc_1:   gap "ובמעלות {ד}⟨nbsp⟩הצדיקי" {ד} gapBefore=8.0 gapAfter=5.5
oc_1:   gap " יתבייש (ב)⟨nbsp⟩{ה}⟨nbsp⟩מפ" (ב) gapBefore=10.4 gapAfter=5.4
oc_1:   gap "ייש (ב)⟨nbsp⟩{ה}⟨nbsp⟩מפני ב" {ה} gapBefore=5.4 gapAfter=5.5
oc_1:   gap "דת הש"י {ז}⟨nbsp⟩גם בהצ" {ז} gapBefore=9.0 gapAfter=5.5
oc_1:   gap "וא שוכב (ג)⟨nbsp⟩{◆}⟨nbsp⟩ומ" (ג) gapBefore=9.0 gapAfter=5.4
oc_1:   gap "תו יקום (ה)⟨nbsp⟩{ח}⟨nbsp⟩[ה" (ה) gapBefore=9.0 gapAfter=4.8
oc_1:   gap "(ב) ג⟨nbsp⟩(ד)⟨nbsp⟩{◆}⟨nbsp⟩המ" (ד) gapBefore=5.2 gapAfter=6.5
oc_1:   gap "ף הלילה [א]⟨nbsp⟩שהתפלה" [א] gapBefore=8.0 gapAfter=5.6
oc_1:   gap "(ג) ד⟨nbsp⟩{ט}⟨nbsp⟩{◆}⟨nbsp⟩רא" {ט} gapBefore=5.2 gapAfter=6.6
oc_1:   gap "רא שמים (ז)⟨nbsp⟩{י}⟨nbsp⟩שי" (ז) gapBefore=8.0 gapAfter=5.7
oc_1:   gap "דואג על (ה)⟨nbsp⟩{יא}⟨nbsp⟩ח" (ה) gapBefore=8.0 gapAfter=6.5
oc_1:   gap "(ד) ה⟨nbsp⟩(ג)⟨nbsp⟩טוב (ו" (ג) gapBefore=5.2 gapAfter=6.6
oc_1:   gap "(ג)⟨nbsp⟩טוב (ו)⟨nbsp⟩מעט תח" (ו) gapBefore=8.0 gapAfter=6.5
after/oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_1 window=1280x800 view=1280x800 dpr=1.0
yd_91: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה]
yd_91: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
yd_91: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=8738
yd_91: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=8738
yd_91:   line 858 anchors=6
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @35
yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @39
yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @39
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @39
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @45
yd_91:   line 859 anchors=13
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @27
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @67
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @99
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @99
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @191
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
yd_91:   line 860 anchors=4
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @32
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @43
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @57
yd_91:   line 861 anchors=28
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @78
yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @87
yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @87
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @101
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @107
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @172
yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @182
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @192
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @197
yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @197
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @197
yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @197
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @197
yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @244
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @249
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @272
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @315
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @348
yd_91:   line 862 anchors=54
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @36
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @36
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @68
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @68
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @68
yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @68
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @68
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @138
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @138
yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @227
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @227
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @227
yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @227
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @337
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @455
yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @508
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @513
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @622
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @736
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @736
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @736
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @756
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @835
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @835
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @873
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @878
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @902
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @968
yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1084
yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1111
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1111
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1120
yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1142
yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1175
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1175
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1175
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1269
yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1273
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1284
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1518
yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1578
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1618
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1702
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1724
yd_91:   line 863 anchors=7
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @70
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @155
yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
yd_91:   line 864 anchors=17
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @73
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @97
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @113
yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @118
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @118
yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @166
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @208
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @213
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @274
yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{כב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @291
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @296
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @353
yd_91:   line 865 anchors=4
yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
yd_91:   overlay paragraph rect=L44.0 T130.9 R1161.0 B206.9 (w1117.0) link-anchor markers(6): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
yd_91:   overlay paragraph rect=L44.0 T210.9 R1161.0 B362.9 (w1117.0) link-anchor markers(13): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
yd_91:   overlay paragraph rect=L44.0 T366.9 R1161.0 B442.9 (w1117.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
yd_91:   overlay paragraph rect=L44.0 T446.9 R1161.0 B598.9 (w1117.0) link-anchor markers(28): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{ט}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{י}" class=link-anchor-31 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
yd_91:   overlay paragraph rect=L44.0 T602.9 R1161.0 B1210.9 (w1117.0) link-anchor markers(53): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{יא}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ט" class=link-anchor-4 scale=0.68 raised=yes, "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[יב]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "[יג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
yd_91: on-screen paragraphs with link-anchor overlay markers=5
yd_91: GAPS markers measured=88 asymmetric(>1px)=50 maxDiff=6.8px
yd_91:   gap " מותרים (א)⟨nbsp⟩אלא [א" (א) gapBefore=10.0 gapAfter=6.5
yd_91:   gap "(א)⟨nbsp⟩אלא [א]⟨nbsp⟩{א}⟨nbsp⟩[א" [א] gapBefore=10.0 gapAfter=5.6
yd_91:   gap "אלא [א]⟨nbsp⟩{א}⟨nbsp⟩[א]⟨nbsp⟩שצ" {א} gapBefore=5.6 gapAfter=5.6
yd_91:   gap "[א]⟨nbsp⟩{א}⟨nbsp⟩[א]⟨nbsp⟩שצריך " [א] gapBefore=5.6 gapAfter=5.7
yd_91:   gap "]⟨nbsp⟩שצריך (א)⟨nbsp⟩להדיח " (א) gapBefore=10.0 gapAfter=5.7
yd_91:   gap "(ב) ב⟨nbsp⟩(א)⟨nbsp⟩(א)⟨nbsp⟩כל" (א) gapBefore=5.2 gapAfter=5.6
yd_91:   gap ") ב⟨nbsp⟩(א)⟨nbsp⟩(א)⟨nbsp⟩כל מיד" (א) gapBefore=5.6 gapAfter=6.6
yd_91:   gap "חה כגון (ב)⟨nbsp⟩להניח " (ב) gapBefore=10.5 gapAfter=6.5
yd_91:   gap "ור צונן (ב)⟨nbsp⟩אסור ל" (ב) gapBefore=10.5 gapAfter=6.6
yd_91:   gap " לכתחלה (ב)⟨nbsp⟩דילמא " (ב) gapBefore=10.5 gapAfter=5.7
yd_91:   gap "לא הדחה (ב)⟨nbsp⟩[ב]⟨nbsp⟩{א" (ב) gapBefore=12.4 gapAfter=5.6
yd_91:   gap "דחה (ב)⟨nbsp⟩[ב]⟨nbsp⟩{א}⟨nbsp⟩וד" [ב] gapBefore=5.6 gapAfter=5.7
yd_91:   gap "(ב)⟨nbsp⟩[ב]⟨nbsp⟩{א}⟨nbsp⟩ודוקא " {א} gapBefore=5.7 gapAfter=5.7
yd_91:   gap "הגה (ג)⟨nbsp⟩(ג)⟨nbsp⟩(ג)⟨nbsp⟩(ג" (ג) gapBefore=4.8 gapAfter=4.7
yd_91:   gap "שר בלחם (ד)⟨nbsp⟩שאם יג" (ד) gapBefore=8.5 gapAfter=6.5
yd_91:   gap " יגע בו [ג]⟨nbsp⟩אסור ל" [ג] gapBefore=8.5 gapAfter=5.7
yd_91:   gap "אכלו עם (ד)⟨nbsp⟩גבינה " (ד) gapBefore=8.5 gapAfter=5.7
yd_91:   gap " רותחין (ד)⟨nbsp⟩שנתערב" (ד) gapBefore=8.4 gapAfter=6.6
yd_91:   gap "נן לתוך [ד]⟨nbsp⟩בשר רו" [ד] gapBefore=8.4 gapAfter=5.7
yd_91:   gap "שר רותח [ה]⟨nbsp⟩{ז}⟨nbsp⟩(ה" [ה] gapBefore=8.4 gapAfter=5.6
yd_91:   gap "ו)⟨nbsp⟩משום [ו]⟨nbsp⟩דתתאה " [ו] gapBefore=10.9 gapAfter=5.6
yd_91:   gap "]⟨nbsp⟩דתתאה (ה)⟨nbsp⟩גבר ה⟨nbsp⟩" (ה) gapBefore=10.9 gapAfter=5.7
yd_91:   gap "לב צונן (ו)⟨nbsp⟩(ו)⟨nbsp⟩[ה" (ו) gapBefore=10.9 gapAfter=5.7
yd_91:   gap "אר הבשר [ו]⟨nbsp⟩מותר (" [ו] gapBefore=7.5 gapAfter=5.7
after/yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready yd_91 window=1280x800 view=1280x800 dpr=1.0
cm_1: activeCommentators(before)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט]
cm_1: availableCommentators=33 matching=[אורים ותומים, אורים, אורים ותומים, תומים, באר הגולה על שולחן ערוך חושן משפט, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט, שפתי כהן על שולחן ערוך חושן משפט]
cm_1: activeCommentators(now)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט] links loaded=5747
cm_1: book="שולחן ערוך, חושן משפט" top line index=6 anchor=ReadingAnchor(6+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5747
cm_1:   line 6 anchors=18
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="כ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @244
cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @244
cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @248
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ל" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @251
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @256
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @256
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @259
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="מ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @259
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @263
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @289
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @289
cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @289
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @289
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @299
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @347
cm_1:   line 7 anchors=15
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="נ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @4
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ס" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @19
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @69
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @69
cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @69
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @69
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @90
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @90
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @97
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @144
cm_1:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @189
cm_1:   line 8 anchors=50
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ע" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @52
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @83
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @83
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @83
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @150
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @158
cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="פ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @158
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @158
cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @158
cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @158
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @162
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @165
cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @199
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="צ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @199
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @199
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @199
cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @199
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @211
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @211
cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @221
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @221
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @221
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @225
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @267
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @267
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @315
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @315
cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @315
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @326
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @326
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @332
cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @332
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @386
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @386
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @386
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @386
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @401
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @401
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @401
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @444
cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @444
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ק" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @490
cm_1:   line 9 anchors=12
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ר" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @11
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @47
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @47
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @47
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @47
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @51
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @62
cm_1:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{לח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @66
cm_1:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @92
cm_1:   line 10 anchors=0
cm_1:   line 11 anchors=0
cm_1:   line 12 anchors=71
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @0
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @0
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @0
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @0
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @7
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @13
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @39
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @39
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @39
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @39
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @39
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @82
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @82
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @87
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @91
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @105
cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @105
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @122
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @122
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @122
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @138
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @138
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @138
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @138
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @149
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @161
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @161
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @161
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @161
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @183
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @183
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @195
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @195
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @255
cm_1:     משנה תורה, הלכות סנהדרין והעונשין המסורין להם => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @255
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @281
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @281
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @306
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @306
cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @312
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @322
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @335
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @335
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @335
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @335
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @357
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @357
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @399
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @431
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @431
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @441
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @525
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @545
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @550
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @593
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @598
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @598
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @598
cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @662
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @687
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @707
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @707
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @764
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @807
cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @807
cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @807
cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @910
cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @954
cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @971
cm_1:   line 13 anchors=0
cm_1:   overlay paragraph rect=L44.0 T13.0 R1161.0 B127.0 (w1117.0) link-anchor markers(21): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
cm_1:   overlay paragraph rect=L44.0 T131.0 R1161.0 B283.0 (w1117.0) link-anchor markers(18): ["כ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "ל" class=link-anchor-4 scale=0.68 raised=yes, "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "מ" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ג}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "•" class=link-anchor-4 scale=0.5666666666666668 raised=yes]
cm_1:   overlay paragraph rect=L44.0 T287.0 R1161.0 B363.0 (w1117.0) link-anchor markers(14): ["נ" class=link-anchor-4 scale=0.68 raised=yes, "(כ)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-17 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ס" class=link-anchor-4 scale=0.68 raised=yes, "(כא)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
cm_1:   overlay paragraph rect=L44.0 T367.0 R1161.0 B557.0 (w1117.0) link-anchor markers(50): ["ע" class=link-anchor-4 scale=0.68 raised=yes, "(כב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "[יב]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "פ" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(כג)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-17 scale=0.88 raised=no(baseline), "צ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(כד)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{ח}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(יט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יט)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(כ)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(כ)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כה)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[טז]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "ק" class=link-anchor-4 scale=0.4722222222222223 raised=yes]
cm_1:   overlay paragraph rect=L44.0 T561.0 R1161.0 B637.0 (w1117.0) link-anchor markers(10): ["ר" class=link-anchor-4 scale=0.68 raised=yes, "(כו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(כב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(כב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(כג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[יז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(כג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(כ)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
cm_1:   overlay paragraph rect=L44.0 T743.0 R1161.0 B1123.0 (w1117.0) link-anchor markers(70): ["(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ד" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(ד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-17 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "ו" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-27 scale=0.5277777777777779 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.5277777777777779 raised=no(baseline), "ח" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "(ו)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "ט" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline)]
cm_1: on-screen paragraphs with link-anchor overlay markers=6
cm_1: GAPS markers measured=151 asymmetric(>1px)=66 maxDiff=11.1px
cm_1:   gap "ים בא"י (י)⟨nbsp⟩(ה)⟨nbsp⟩נז" (י) gapBefore=15.9 gapAfter=6.6
cm_1:   gap "א"י (י)⟨nbsp⟩(ה)⟨nbsp⟩נזק צע" (ה) gapBefore=6.6 gapAfter=6.5
cm_1:   gap "נזק צער [ז]⟨nbsp⟩(י)⟨nbsp⟩(י" [ז] gapBefore=15.9 gapAfter=5.6
cm_1:   gap "צער [ז]⟨nbsp⟩(י)⟨nbsp⟩(יא)⟨nbsp⟩[" (י) gapBefore=5.6 gapAfter=5.7
cm_1:   gap "[ז]⟨nbsp⟩(י)⟨nbsp⟩(יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו" (יא) gapBefore=5.7 gapAfter=5.6
cm_1:   gap "י)⟨nbsp⟩(יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו)⟨nbsp⟩ופ" [ו] gapBefore=5.6 gapAfter=5.7
cm_1:   gap "יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו)⟨nbsp⟩ופגם (" (ו) gapBefore=5.7 gapAfter=6.5
cm_1:   gap "ו)⟨nbsp⟩ופגם (יב)⟨nbsp⟩ובושת " (יב) gapBefore=15.9 gapAfter=5.6
cm_1:   gap ")⟨nbsp⟩ובושת (יג)⟨nbsp⟩וכופר " (יג) gapBefore=15.9 gapAfter=5.6
cm_1:   gap "ר {א}⟨nbsp⟩י⟨nbsp⟩(יד)⟨nbsp⟩(יא)⟨nbsp⟩(" (יד) gapBefore=5.2 gapAfter=5.6
cm_1:   gap "⟨nbsp⟩י⟨nbsp⟩(יד)⟨nbsp⟩(יא)⟨nbsp⟩(ז)⟨nbsp⟩אב" (יא) gapBefore=5.6 gapAfter=6.6
cm_1:   gap "ד)⟨nbsp⟩(יא)⟨nbsp⟩(ז)⟨nbsp⟩אבל שב" (ז) gapBefore=6.6 gapAfter=6.5
cm_1:   gap " וריפוי (יא)⟨nbsp⟩מגבין:" (יא) gapBefore=9.0 gapAfter=5.7
cm_1:   gap "ין: הגה (טו)⟨nbsp⟩וי"א ש" (טו) gapBefore=9.0 gapAfter=5.6
cm_1:   gap " הרא"ש) (יב)⟨nbsp⟩ולא רא" (יב) gapBefore=9.0 gapAfter=6.6
cm_1:   gap "ן החובל [ח]⟨nbsp⟩(יב)⟨nbsp⟩[" [ח] gapBefore=8.0 gapAfter=5.6
cm_1:   gap "ין בא"י (יז)⟨nbsp⟩[ב]⟨nbsp⟩וכ" (יז) gapBefore=9.8 gapAfter=5.6
cm_1:   gap "[ב]⟨nbsp⟩וכן {ב}⟨nbsp⟩מי ל⟨nbsp⟩ש" {ב} gapBefore=9.8 gapAfter=5.6
cm_1:   gap " ל⟨nbsp⟩שגנב (יח)⟨nbsp⟩[ח]⟨nbsp⟩או" (יח) gapBefore=9.8 gapAfter=5.6
cm_1:   gap "⟨nbsp⟩[ח]⟨nbsp⟩או [ט]⟨nbsp⟩מ⟨nbsp⟩גזל " [ט] gapBefore=9.8 gapAfter=5.6
cm_1:   gap "]⟨nbsp⟩מ⟨nbsp⟩גזל (ח)⟨nbsp⟩מגבין " (ח) gapBefore=9.8 gapAfter=6.5
cm_1:   gap "בד: הגה (יט)⟨nbsp⟩(יד)⟨nbsp⟩{" (יט) gapBefore=9.8 gapAfter=4.7
cm_1:   gap ""י: הגה (כא)⟨nbsp⟩(טו)⟨nbsp⟩[" (כא) gapBefore=13.6 gapAfter=4.7
cm_1:   gap "⟨nbsp⟩והוזמו (יד)⟨nbsp⟩[ט]⟨nbsp⟩וה" (יד) gapBefore=6.7 gapAfter=4.8
after/cm_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot cm_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready cm_1 window=1280x800 view=1280x800 dpr=1.0
tur_oc_1: activeCommentators(before)=[בית יוסף, ב"ח, פרישה, דרישה]
tur_oc_1: availableCommentators=8 matching=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה]
tur_oc_1: activeCommentators(now)=[בית יוסף, ב"ח, פרישה, דרישה, דרכי משה] links loaded=3153
tur_oc_1: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3153
tur_oc_1:   line 13 anchors=64
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_oc_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
tur_oc_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @82
tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @118
tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @134
tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @280
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @302
tur_oc_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @302
tur_oc_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @377
tur_oc_1:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @381
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @464
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @464
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @590
tur_oc_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @636
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @636
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @746
tur_oc_1:     דרישה => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @804
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @804
tur_oc_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @809
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @828
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @888
tur_oc_1:     דרישה => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @888
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @913
tur_oc_1:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @913
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @931
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @931
tur_oc_1:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @931
tur_oc_1:     דרישה => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @935
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1065
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1317
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1317
tur_oc_1:     דרכי משה => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1349
tur_oc_1:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1498
tur_oc_1:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1553
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1703
tur_oc_1:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1703
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2050
tur_oc_1:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2050
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2050
tur_oc_1:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2071
tur_oc_1:     דרישה => class=link-anchor-31 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2081
tur_oc_1:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2087
tur_oc_1:     פרישה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2094
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2094
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2157
tur_oc_1:     ב"ח => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2157
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
tur_oc_1:     דרישה => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2258
tur_oc_1:     ב"ח => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2337
tur_oc_1:     פרישה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2337
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2372
tur_oc_1:     פרישה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2372
tur_oc_1:     ב"ח => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2372
tur_oc_1:     דרכי משה => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2388
tur_oc_1:     דרישה => class=link-anchor-31 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2418
tur_oc_1:     פרישה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2577
tur_oc_1:   line 14 anchors=0
tur_oc_1:   line 15 anchors=27
tur_oc_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @29
tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @119
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @186
tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @186
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @291
tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @367
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @422
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @422
tur_oc_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @518
tur_oc_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @529
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @687
tur_oc_1:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
tur_oc_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @772
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @796
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @796
tur_oc_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @796
tur_oc_1:     דרכי משה => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @802
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @881
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @881
tur_oc_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @941
tur_oc_1:   line 16 anchors=0
tur_oc_1:   line 17 anchors=58
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_oc_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @19
tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @34
tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @192
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @223
tur_oc_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @223
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
tur_oc_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @258
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @258
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @258
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @291
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @333
tur_oc_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @333
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @333
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @377
tur_oc_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @412
tur_oc_1:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @412
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @412
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @508
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
tur_oc_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @584
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
tur_oc_1:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @609
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @609
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @649
tur_oc_1:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @649
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
tur_oc_1:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @684
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @684
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @684
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @709
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @727
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @761
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
tur_oc_1:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @807
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @948
tur_oc_1:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @954
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @976
tur_oc_1:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @988
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1013
tur_oc_1:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1013
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
tur_oc_1:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1039
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[כ]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1039
tur_oc_1:   line 18 anchors=0
tur_oc_1:   line 19 anchors=15
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
tur_oc_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @28
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
tur_oc_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @73
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @73
tur_oc_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @73
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @220
tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @282
tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @282
tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @331
tur_oc_1:   line 20 anchors=0
tur_oc_1:   overlay paragraph rect=L44.0 T130.9 R1161.0 B1156.9 (w1117.0) link-anchor markers(58): ["[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.76 raised=no(baseline)]
tur_oc_1: on-screen paragraphs with link-anchor overlay markers=1
tur_oc_1: GAPS markers measured=54 asymmetric(>1px)=36 maxDiff=8.3px
tur_oc_1:   gap "[א]⟨nbsp⟩{א}⟨nbsp⟩יהודה " {א} gapBefore=5.7 gapAfter=5.7
tur_oc_1:   gap " שבשמים {א}⟨nbsp⟩פרט (א" {א} gapBefore=10.0 gapAfter=5.6
tur_oc_1:   gap "{א}⟨nbsp⟩פרט (א)⟨nbsp⟩ארבעה " (א) gapBefore=10.0 gapAfter=5.6
tur_oc_1:   gap "א יתברך [ג]⟨nbsp⟩והתחיל" [ג] gapBefore=10.9 gapAfter=5.7
tur_oc_1:   gap "עז כנמר (ב)⟨nbsp⟩לפי שה" (ב) gapBefore=10.9 gapAfter=5.6
tur_oc_1:   gap "מלעיגין (ג)⟨nbsp⟩ואל תמ" (ג) gapBefore=10.7 gapAfter=5.6
tur_oc_1:   gap "צוה {ב}⟨nbsp⟩(ד)⟨nbsp⟩וכן א"" (ד) gapBefore=5.7 gapAfter=5.6
tur_oc_1:   gap "בשר ודם (ה)⟨nbsp⟩וכן {ב" (ה) gapBefore=10.3 gapAfter=5.6
tur_oc_1:   gap "(ה)⟨nbsp⟩וכן {ב}⟨nbsp⟩הוא או" {ב} gapBefore=10.3 gapAfter=5.6
tur_oc_1:   gap "א יתברך [ד]⟨nbsp⟩{ג}⟨nbsp⟩על" [ד] gapBefore=9.6 gapAfter=5.7
tur_oc_1:   gap "ברך [ד]⟨nbsp⟩{ג}⟨nbsp⟩על כן " {ג} gapBefore=5.7 gapAfter=5.7
tur_oc_1:   gap "ן העו"ג [ה]⟨nbsp⟩היה מח" [ה] gapBefore=9.4 gapAfter=5.7
tur_oc_1:   gap "ים עליו {ד}⟨nbsp⟩(ו)⟨nbsp⟩וא" {ד} gapBefore=8.4 gapAfter=5.7
tur_oc_1:   gap "ליו {ד}⟨nbsp⟩(ו)⟨nbsp⟩ואמר [" (ו) gapBefore=5.7 gapAfter=5.6
tur_oc_1:   gap "ו)⟨nbsp⟩ואמר [ו]⟨nbsp⟩קל כנש" [ו] gapBefore=8.4 gapAfter=5.7
tur_oc_1:   gap "אות ברע [ז]⟨nbsp⟩כי היא" [ז] gapBefore=8.7 gapAfter=5.7
tur_oc_1:   gap " גומרין [ח]⟨nbsp⟩{ג}⟨nbsp⟩וא" [ח] gapBefore=8.7 gapAfter=5.7
tur_oc_1:   gap "ג}⟨nbsp⟩ואמר (ז)⟨nbsp⟩גבור כ" (ז) gapBefore=8.7 gapAfter=5.6
tur_oc_1:   gap "נגד הלב [ט]⟨nbsp⟩כי הגב" [ט] gapBefore=14.1 gapAfter=5.7
tur_oc_1:   gap "בעבודתו [י]⟨nbsp⟩{ד}⟨nbsp⟩וא" [י] gapBefore=14.1 gapAfter=5.7
tur_oc_1:   gap "ב ירוצו (ט)⟨nbsp⟩[יא]⟨nbsp⟩{" (ט) gapBefore=8.2 gapAfter=5.6
tur_oc_1:   gap "{ו}⟨nbsp⟩וכן {ה}⟨nbsp⟩דוד המ" {ה} gapBefore=8.2 gapAfter=5.6
tur_oc_1:   gap "אות שוא {ז}⟨nbsp⟩והזכיר" {ז} gapBefore=11.2 gapAfter=5.7
tur_oc_1:   gap "סעיף א] [יב]⟨nbsp⟩{ח}⟨nbsp⟩לכ" [יב] gapBefore=10.2 gapAfter=5.7
after/tur_oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot tur_oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready tur_oc_1 window=1280x800 view=1280x800 dpr=1.0
dark=true
oc_1_dark: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
oc_1_dark: availableCommentators=31 matching=[אשל אברהם על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
oc_1_dark: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2965
oc_1_dark: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2965
oc_1_dark:   line 4 anchors=26
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @10
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @27
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @40
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @40
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @55
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @55
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @55
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @89
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @162
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @589
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @589
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @602
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @602
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @602
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @628
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @678
oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @678
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @701
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @701
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @701
oc_1_dark:   line 5 anchors=6
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @95
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @95
oc_1_dark:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @107
oc_1_dark:   line 6 anchors=7
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @4
oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @22
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{י}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @22
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @41
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יא}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @41
oc_1_dark:   line 7 anchors=6
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @8
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @20
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @34
oc_1_dark:   line 8 anchors=19
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @13
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @13
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @30
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @49
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @60
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @60
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @60
oc_1_dark:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @67
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{טו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @67
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @83
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @139
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @139
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{טז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @139
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @139
oc_1_dark:   line 9 anchors=5
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @31
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @31
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @31
oc_1_dark:   line 10 anchors=7
oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
oc_1_dark:     מגן אברהם => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @28
oc_1_dark:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @101
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @106
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @110
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
oc_1_dark:   line 11 anchors=6
oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @9
oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @23
oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{כ}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @23
oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @23
oc_1_dark:   overlay paragraph rect=L44.0 T130.9 R1161.0 B396.9 (w1117.0) link-anchor markers(26): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-16 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{ה}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ו}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L44.0 T400.9 R1161.0 B476.9 (w1117.0) link-anchor markers(6): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L44.0 T480.9 R1161.0 B519.0 (w1117.0) link-anchor markers(7): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "{ט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{יא}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L44.0 T523.0 R1161.0 B561.0 (w1117.0) link-anchor markers(6): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L44.0 T565.0 R1161.0 B641.0 (w1117.0) link-anchor markers(19): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{טז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L44.0 T645.0 R1161.0 B683.0 (w1117.0) link-anchor markers(5): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L44.0 T687.0 R1161.0 B763.0 (w1117.0) link-anchor markers(7): ["{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יח}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
oc_1_dark:   overlay paragraph rect=L44.0 T767.0 R1161.0 B805.0 (w1117.0) link-anchor markers(6): ["י" class=link-anchor-4 scale=0.68 raised=yes, "{יט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{כ}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
oc_1_dark: on-screen paragraphs with link-anchor overlay markers=8
oc_1_dark: GAPS markers measured=63 asymmetric(>1px)=36 maxDiff=6.9px
oc_1_dark:   gap "(א) א⟨nbsp⟩(א)⟨nbsp⟩יתגבר " (א) gapBefore=5.2 gapAfter=6.6
oc_1_dark:   gap ")⟨nbsp⟩יתגבר (א)⟨nbsp⟩[א]⟨nbsp⟩כא" (א) gapBefore=8.1 gapAfter=5.7
oc_1_dark:   gap "גבר (א)⟨nbsp⟩[א]⟨nbsp⟩כארי ל" [א] gapBefore=5.7 gapAfter=5.7
oc_1_dark:   gap "ד בבוקר {א}⟨nbsp⟩לעבודת" {א} gapBefore=8.1 gapAfter=6.6
oc_1_dark:   gap "בוראו ב⟨nbsp⟩(ב)⟨nbsp⟩(א)⟨nbsp⟩שי" (ב) gapBefore=5.2 gapAfter=6.6
oc_1_dark:   gap "ו ב⟨nbsp⟩(ב)⟨nbsp⟩(א)⟨nbsp⟩שיהא ה" (א) gapBefore=6.6 gapAfter=6.5
oc_1_dark:   gap "א מעורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב" (ב) gapBefore=8.1 gapAfter=5.7
oc_1_dark:   gap "ורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב]⟨nbsp⟩הש" {ב} gapBefore=5.7 gapAfter=6.6
oc_1_dark:   gap "(ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב]⟨nbsp⟩השחר: " [ב] gapBefore=6.6 gapAfter=5.7
oc_1_dark:   gap "ר). הגה (ג)⟨nbsp⟩[ג]⟨nbsp⟩שו" (ג) gapBefore=8.0 gapAfter=4.8
oc_1_dark:   gap "הגה (ג)⟨nbsp⟩[ג]⟨nbsp⟩שויתי " [ג] gapBefore=4.8 gapAfter=4.8
oc_1_dark:   gap "ובמעלות {ד}⟨nbsp⟩הצדיקי" {ד} gapBefore=8.0 gapAfter=5.5
oc_1_dark:   gap " יתבייש (ב)⟨nbsp⟩{ה}⟨nbsp⟩מפ" (ב) gapBefore=10.4 gapAfter=5.4
oc_1_dark:   gap "ייש (ב)⟨nbsp⟩{ה}⟨nbsp⟩מפני ב" {ה} gapBefore=5.4 gapAfter=5.5
oc_1_dark:   gap "דת הש"י {ז}⟨nbsp⟩גם בהצ" {ז} gapBefore=9.0 gapAfter=5.5
oc_1_dark:   gap "וא שוכב (ג)⟨nbsp⟩{◆}⟨nbsp⟩ומ" (ג) gapBefore=9.0 gapAfter=5.4
oc_1_dark:   gap "תו יקום (ה)⟨nbsp⟩{ח}⟨nbsp⟩[ה" (ה) gapBefore=9.0 gapAfter=4.8
oc_1_dark:   gap "(ב) ג⟨nbsp⟩(ד)⟨nbsp⟩{◆}⟨nbsp⟩המ" (ד) gapBefore=5.2 gapAfter=6.5
oc_1_dark:   gap "ף הלילה [א]⟨nbsp⟩שהתפלה" [א] gapBefore=8.0 gapAfter=5.6
oc_1_dark:   gap "(ג) ד⟨nbsp⟩{ט}⟨nbsp⟩{◆}⟨nbsp⟩רא" {ט} gapBefore=5.2 gapAfter=6.6
oc_1_dark:   gap "רא שמים (ז)⟨nbsp⟩{י}⟨nbsp⟩שי" (ז) gapBefore=8.0 gapAfter=5.7
oc_1_dark:   gap "דואג על (ה)⟨nbsp⟩{יא}⟨nbsp⟩ח" (ה) gapBefore=8.0 gapAfter=6.5
oc_1_dark:   gap "(ד) ה⟨nbsp⟩(ג)⟨nbsp⟩טוב (ו" (ג) gapBefore=5.2 gapAfter=6.6
oc_1_dark:   gap "(ג)⟨nbsp⟩טוב (ו)⟨nbsp⟩מעט תח" (ו) gapBefore=8.0 gapAfter=6.5
after/oc_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot oc_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready oc_1_dark window=1280x800 view=1280x800 dpr=1.0
yd_91_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה]
yd_91_dark: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
yd_91_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=8738
yd_91_dark: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=8738
yd_91_dark:   line 858 anchors=6
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @35
yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @39
yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @39
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @39
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @45
yd_91_dark:   line 859 anchors=13
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @27
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @67
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @99
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @99
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @191
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
yd_91_dark:   line 860 anchors=4
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @32
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @43
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @57
yd_91_dark:   line 861 anchors=28
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @20
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @78
yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @87
yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @87
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @101
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @107
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @172
yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @182
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @192
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @197
yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @197
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @197
yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @197
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @197
yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @244
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @249
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @272
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @315
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @348
yd_91_dark:   line 862 anchors=54
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @36
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @36
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @68
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @68
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @68
yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @68
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @68
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @138
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @138
yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @227
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @227
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @227
yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @227
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @337
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @455
yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @508
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @513
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @622
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @736
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @736
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @736
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @756
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @835
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @835
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @873
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @878
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @902
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @968
yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1084
yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1111
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1111
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1120
yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1142
yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1175
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1175
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1175
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1269
yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1273
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1284
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1518
yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1578
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1618
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1702
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1724
yd_91_dark:   line 863 anchors=7
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @70
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @155
yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
yd_91_dark:   line 864 anchors=17
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @73
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @97
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @113
yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @118
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @118
yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @166
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @208
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @213
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @274
yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{כב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @291
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @296
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @353
yd_91_dark:   line 865 anchors=4
yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-10 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
yd_91_dark:   overlay paragraph rect=L44.0 T130.9 R1161.0 B206.9 (w1117.0) link-anchor markers(6): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L44.0 T210.9 R1161.0 B362.9 (w1117.0) link-anchor markers(13): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L44.0 T366.9 R1161.0 B442.9 (w1117.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L44.0 T446.9 R1161.0 B598.9 (w1117.0) link-anchor markers(28): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{ט}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{י}" class=link-anchor-31 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
yd_91_dark:   overlay paragraph rect=L44.0 T602.9 R1161.0 B1210.9 (w1117.0) link-anchor markers(53): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{יא}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ט" class=link-anchor-4 scale=0.68 raised=yes, "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[יב]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "[יג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
yd_91_dark: on-screen paragraphs with link-anchor overlay markers=5
yd_91_dark: GAPS markers measured=88 asymmetric(>1px)=50 maxDiff=6.8px
yd_91_dark:   gap " מותרים (א)⟨nbsp⟩אלא [א" (א) gapBefore=10.0 gapAfter=6.5
yd_91_dark:   gap "(א)⟨nbsp⟩אלא [א]⟨nbsp⟩{א}⟨nbsp⟩[א" [א] gapBefore=10.0 gapAfter=5.6
yd_91_dark:   gap "אלא [א]⟨nbsp⟩{א}⟨nbsp⟩[א]⟨nbsp⟩שצ" {א} gapBefore=5.6 gapAfter=5.6
yd_91_dark:   gap "[א]⟨nbsp⟩{א}⟨nbsp⟩[א]⟨nbsp⟩שצריך " [א] gapBefore=5.6 gapAfter=5.7
yd_91_dark:   gap "]⟨nbsp⟩שצריך (א)⟨nbsp⟩להדיח " (א) gapBefore=10.0 gapAfter=5.7
yd_91_dark:   gap "(ב) ב⟨nbsp⟩(א)⟨nbsp⟩(א)⟨nbsp⟩כל" (א) gapBefore=5.2 gapAfter=5.6
yd_91_dark:   gap ") ב⟨nbsp⟩(א)⟨nbsp⟩(א)⟨nbsp⟩כל מיד" (א) gapBefore=5.6 gapAfter=6.6
yd_91_dark:   gap "חה כגון (ב)⟨nbsp⟩להניח " (ב) gapBefore=10.5 gapAfter=6.5
yd_91_dark:   gap "ור צונן (ב)⟨nbsp⟩אסור ל" (ב) gapBefore=10.5 gapAfter=6.6
yd_91_dark:   gap " לכתחלה (ב)⟨nbsp⟩דילמא " (ב) gapBefore=10.5 gapAfter=5.7
yd_91_dark:   gap "לא הדחה (ב)⟨nbsp⟩[ב]⟨nbsp⟩{א" (ב) gapBefore=12.4 gapAfter=5.6
yd_91_dark:   gap "דחה (ב)⟨nbsp⟩[ב]⟨nbsp⟩{א}⟨nbsp⟩וד" [ב] gapBefore=5.6 gapAfter=5.7
yd_91_dark:   gap "(ב)⟨nbsp⟩[ב]⟨nbsp⟩{א}⟨nbsp⟩ודוקא " {א} gapBefore=5.7 gapAfter=5.7
yd_91_dark:   gap "הגה (ג)⟨nbsp⟩(ג)⟨nbsp⟩(ג)⟨nbsp⟩(ג" (ג) gapBefore=4.8 gapAfter=4.7
yd_91_dark:   gap "שר בלחם (ד)⟨nbsp⟩שאם יג" (ד) gapBefore=8.5 gapAfter=6.5
yd_91_dark:   gap " יגע בו [ג]⟨nbsp⟩אסור ל" [ג] gapBefore=8.5 gapAfter=5.7
yd_91_dark:   gap "אכלו עם (ד)⟨nbsp⟩גבינה " (ד) gapBefore=8.5 gapAfter=5.7
yd_91_dark:   gap " רותחין (ד)⟨nbsp⟩שנתערב" (ד) gapBefore=8.4 gapAfter=6.6
yd_91_dark:   gap "נן לתוך [ד]⟨nbsp⟩בשר רו" [ד] gapBefore=8.4 gapAfter=5.7
yd_91_dark:   gap "שר רותח [ה]⟨nbsp⟩{ז}⟨nbsp⟩(ה" [ה] gapBefore=8.4 gapAfter=5.6
yd_91_dark:   gap "ו)⟨nbsp⟩משום [ו]⟨nbsp⟩דתתאה " [ו] gapBefore=10.9 gapAfter=5.6
yd_91_dark:   gap "]⟨nbsp⟩דתתאה (ה)⟨nbsp⟩גבר ה⟨nbsp⟩" (ה) gapBefore=10.9 gapAfter=5.7
yd_91_dark:   gap "לב צונן (ו)⟨nbsp⟩(ו)⟨nbsp⟩[ה" (ו) gapBefore=10.9 gapAfter=5.7
yd_91_dark:   gap "אר הבשר [ו]⟨nbsp⟩מותר (" [ו] gapBefore=7.5 gapAfter=5.7
after/yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready yd_91_dark window=1280x800 view=1280x800 dpr=1.0
cm_1_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט]
cm_1_dark: availableCommentators=33 matching=[אורים ותומים, אורים, אורים ותומים, תומים, באר הגולה על שולחן ערוך חושן משפט, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט, שפתי כהן על שולחן ערוך חושן משפט]
cm_1_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט] links loaded=5747
cm_1_dark: book="שולחן ערוך, חושן משפט" top line index=6 anchor=ReadingAnchor(6+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5747
cm_1_dark:   line 6 anchors=18
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="כ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @244
cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @244
cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @248
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ל" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @251
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @256
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @256
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @259
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="מ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @259
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @263
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @289
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @289
cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @289
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @289
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @299
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @347
cm_1_dark:   line 7 anchors=15
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="נ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @4
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ס" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @19
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @69
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @69
cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @69
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @69
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @90
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @90
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @97
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @144
cm_1_dark:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @189
cm_1_dark:   line 8 anchors=50
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ע" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @52
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @83
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @83
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @83
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @150
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @158
cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="פ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @158
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @158
cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @158
cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @158
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @162
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @165
cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @199
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="צ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @199
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @199
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @199
cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @199
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @211
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @211
cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @221
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @221
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @221
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @225
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @267
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @267
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @315
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @315
cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @315
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @326
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @326
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @332
cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @332
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @386
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @386
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @386
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @386
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @401
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @401
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @401
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @444
cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @444
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ק" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @490
cm_1_dark:   line 9 anchors=12
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ר" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @11
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @47
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @47
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @47
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @47
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @51
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @62
cm_1_dark:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{לח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @66
cm_1_dark:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @92
cm_1_dark:   line 10 anchors=0
cm_1_dark:   line 11 anchors=0
cm_1_dark:   line 12 anchors=71
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @0
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @0
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @0
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @0
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @7
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @13
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @39
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @39
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @39
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @39
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @39
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @82
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @82
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @87
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @91
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @105
cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @105
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @122
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @122
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @122
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @138
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @138
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @138
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @138
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @149
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @161
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @161
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @161
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @161
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @183
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @183
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @195
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @195
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @255
cm_1_dark:     משנה תורה, הלכות סנהדרין והעונשין המסורין להם => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @255
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @281
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @281
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @306
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @306
cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @312
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @322
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @335
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @335
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @335
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @335
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @357
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @357
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @399
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @431
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @431
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @441
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @525
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @545
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @550
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @593
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @598
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @598
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @598
cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @662
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @687
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @707
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @707
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @764
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @807
cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @807
cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @807
cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @910
cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @954
cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @971
cm_1_dark:   line 13 anchors=0
cm_1_dark:   overlay paragraph rect=L44.0 T13.0 R1161.0 B127.0 (w1117.0) link-anchor markers(21): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
cm_1_dark:   overlay paragraph rect=L44.0 T131.0 R1161.0 B283.0 (w1117.0) link-anchor markers(18): ["כ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "ל" class=link-anchor-4 scale=0.68 raised=yes, "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "מ" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ג}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "•" class=link-anchor-4 scale=0.5666666666666668 raised=yes]
cm_1_dark:   overlay paragraph rect=L44.0 T287.0 R1161.0 B363.0 (w1117.0) link-anchor markers(14): ["נ" class=link-anchor-4 scale=0.68 raised=yes, "(כ)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-17 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ס" class=link-anchor-4 scale=0.68 raised=yes, "(כא)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
cm_1_dark:   overlay paragraph rect=L44.0 T367.0 R1161.0 B557.0 (w1117.0) link-anchor markers(50): ["ע" class=link-anchor-4 scale=0.68 raised=yes, "(כב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "[יב]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "פ" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(כג)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-17 scale=0.88 raised=no(baseline), "צ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(כד)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{ח}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(יט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יט)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(כ)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(כ)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כה)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[טז]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "ק" class=link-anchor-4 scale=0.4722222222222223 raised=yes]
cm_1_dark:   overlay paragraph rect=L44.0 T561.0 R1161.0 B637.0 (w1117.0) link-anchor markers(10): ["ר" class=link-anchor-4 scale=0.68 raised=yes, "(כו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(כב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(כב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(כג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[יז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(כג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(כ)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline)]
cm_1_dark:   overlay paragraph rect=L44.0 T743.0 R1161.0 B1123.0 (w1117.0) link-anchor markers(70): ["(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ד" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(ד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-17 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "ו" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-27 scale=0.5277777777777779 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.5277777777777779 raised=no(baseline), "ח" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "(ו)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "ט" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline)]
cm_1_dark: on-screen paragraphs with link-anchor overlay markers=6
cm_1_dark: GAPS markers measured=151 asymmetric(>1px)=66 maxDiff=11.1px
cm_1_dark:   gap "ים בא"י (י)⟨nbsp⟩(ה)⟨nbsp⟩נז" (י) gapBefore=15.9 gapAfter=6.6
cm_1_dark:   gap "א"י (י)⟨nbsp⟩(ה)⟨nbsp⟩נזק צע" (ה) gapBefore=6.6 gapAfter=6.5
cm_1_dark:   gap "נזק צער [ז]⟨nbsp⟩(י)⟨nbsp⟩(י" [ז] gapBefore=15.9 gapAfter=5.6
cm_1_dark:   gap "צער [ז]⟨nbsp⟩(י)⟨nbsp⟩(יא)⟨nbsp⟩[" (י) gapBefore=5.6 gapAfter=5.7
cm_1_dark:   gap "[ז]⟨nbsp⟩(י)⟨nbsp⟩(יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו" (יא) gapBefore=5.7 gapAfter=5.6
cm_1_dark:   gap "י)⟨nbsp⟩(יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו)⟨nbsp⟩ופ" [ו] gapBefore=5.6 gapAfter=5.7
cm_1_dark:   gap "יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו)⟨nbsp⟩ופגם (" (ו) gapBefore=5.7 gapAfter=6.5
cm_1_dark:   gap "ו)⟨nbsp⟩ופגם (יב)⟨nbsp⟩ובושת " (יב) gapBefore=15.9 gapAfter=5.6
cm_1_dark:   gap ")⟨nbsp⟩ובושת (יג)⟨nbsp⟩וכופר " (יג) gapBefore=15.9 gapAfter=5.6
cm_1_dark:   gap "ר {א}⟨nbsp⟩י⟨nbsp⟩(יד)⟨nbsp⟩(יא)⟨nbsp⟩(" (יד) gapBefore=5.2 gapAfter=5.6
cm_1_dark:   gap "⟨nbsp⟩י⟨nbsp⟩(יד)⟨nbsp⟩(יא)⟨nbsp⟩(ז)⟨nbsp⟩אב" (יא) gapBefore=5.6 gapAfter=6.6
cm_1_dark:   gap "ד)⟨nbsp⟩(יא)⟨nbsp⟩(ז)⟨nbsp⟩אבל שב" (ז) gapBefore=6.6 gapAfter=6.5
cm_1_dark:   gap " וריפוי (יא)⟨nbsp⟩מגבין:" (יא) gapBefore=9.0 gapAfter=5.7
cm_1_dark:   gap "ין: הגה (טו)⟨nbsp⟩וי"א ש" (טו) gapBefore=9.0 gapAfter=5.6
cm_1_dark:   gap " הרא"ש) (יב)⟨nbsp⟩ולא רא" (יב) gapBefore=9.0 gapAfter=6.6
cm_1_dark:   gap "ן החובל [ח]⟨nbsp⟩(יב)⟨nbsp⟩[" [ח] gapBefore=8.0 gapAfter=5.6
cm_1_dark:   gap "ין בא"י (יז)⟨nbsp⟩[ב]⟨nbsp⟩וכ" (יז) gapBefore=9.8 gapAfter=5.6
cm_1_dark:   gap "[ב]⟨nbsp⟩וכן {ב}⟨nbsp⟩מי ל⟨nbsp⟩ש" {ב} gapBefore=9.8 gapAfter=5.6
cm_1_dark:   gap " ל⟨nbsp⟩שגנב (יח)⟨nbsp⟩[ח]⟨nbsp⟩או" (יח) gapBefore=9.8 gapAfter=5.6
cm_1_dark:   gap "⟨nbsp⟩[ח]⟨nbsp⟩או [ט]⟨nbsp⟩מ⟨nbsp⟩גזל " [ט] gapBefore=9.8 gapAfter=5.6
cm_1_dark:   gap "]⟨nbsp⟩מ⟨nbsp⟩גזל (ח)⟨nbsp⟩מגבין " (ח) gapBefore=9.8 gapAfter=6.5
cm_1_dark:   gap "בד: הגה (יט)⟨nbsp⟩(יד)⟨nbsp⟩{" (יט) gapBefore=9.8 gapAfter=4.7
cm_1_dark:   gap ""י: הגה (כא)⟨nbsp⟩(טו)⟨nbsp⟩[" (כא) gapBefore=13.6 gapAfter=4.7
cm_1_dark:   gap "⟨nbsp⟩והוזמו (יד)⟨nbsp⟩[ט]⟨nbsp⟩וה" (יד) gapBefore=6.7 gapAfter=4.8
after/cm_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot cm_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready cm_1_dark window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log
```
09:49:21 watching /tmp/shots_after2
09:50:17 captured oc_1 wid=8388611 size=1280x800
09:50:40 captured yd_91 wid=8388611 size=1280x800
09:51:03 captured cm_1 wid=8388611 size=1280x800
09:51:25 captured tur_oc_1 wid=8388611 size=1280x800
09:51:43 captured oc_1_dark wid=8388611 size=1280x800
09:51:57 captured yd_91_dark wid=8388611 size=1280x800
09:52:12 captured cm_1_dark wid=8388611 size=1280x800
09:52:15 finished
```
