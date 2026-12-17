DONE

# 4394f real-app shots — Ubuntu 24.04 native, Xvfb 1920x1080 + openbox, window 1280x800 DPR1, Flutter 3.50.1, WPE 2.48.7 (+lunar libicu72 / libavif15 / libdav1d6 — the last two are in pool/universe, not main — and libjpeg62 from libjpeg-turbo 2.1.5), library v42-20261206004418 (no search index; auto-index off)
before = upstream/dev 389c137e4; after = feat/commentary-marker-spacing-4394f lib files (identical to eee79591b); PNGs: qa-shots/4394f-real @ 0e11288f860ad1b65da407c189eef613963db982
Method: one worktree; BEFORE = lib/book_common/utils/link_anchor_markers.dart + link_anchor_variants.dart from upstream/dev, AFTER = from the branch (the only lib files the branch changes). Test file at the end (local only, never committed). Images were not opened; state is verified from the log.

First BEFORE run aborted (an 'אינדוקס ספרים' toast: no index on this machine); the AFTER run and the second BEFORE run were clean (indexingTexts=[] before every shot).

## PNGs
after_cm_1.png 1280x800
after_cm_1_dark.png 1280x800
after_oc_1.png 1280x800
after_oc_1_dark.png 1280x800
after_tur_oc_1.png 1280x800
after_yd_91.png 1280x800
after_yd_91_dark.png 1280x800
before_cm_1.png 1280x800
before_cm_1_dark.png 1280x800
before_oc_1.png 1280x800
before_oc_1_dark.png 1280x800
before_tur_oc_1.png 1280x800
before_yd_91.png 1280x800
before_yd_91_dark.png 1280x800
cmp_cm_1.png 1280x1600
cmp_cm_1_dark.png 1280x1600
cmp_oc_1.png 1280x1600
cmp_oc_1_dark.png 1280x1600
cmp_tur_oc_1.png 1280x1600
cmp_yd_91.png 1280x1600
cmp_yd_91_dark.png 1280x1600

## [SHOTS] log — before
```
[SHOTS] phase=before lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
[SHOTS] before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
[SHOTS] book "שולחן ערוך, יורה דעה": matches=1 ids=[383]
[SHOTS] book "שולחן ערוך, חושן משפט": matches=1 ids=[385]
[SHOTS] book "טור": matches=1 ids=[380]
[SHOTS] oc_1: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
[SHOTS] oc_1: availableCommentators=31 matching=[אשל אברהם על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
[SHOTS] oc_1: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2965
[SHOTS] oc_1: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2965
[SHOTS] oc_1:   line 4 anchors=26
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @10
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @27
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @40
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @40
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @55
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @55
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @55
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @89
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @162
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @589
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @589
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @602
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @602
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @602
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @628
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @678
[SHOTS] oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @678
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @701
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @701
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @701
[SHOTS] oc_1:   line 5 anchors=6
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @95
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @95
[SHOTS] oc_1:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @107
[SHOTS] oc_1:   line 6 anchors=7
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @22
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{י}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @22
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @41
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יא}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @41
[SHOTS] oc_1:   line 7 anchors=6
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @8
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @20
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @20
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @34
[SHOTS] oc_1:   line 8 anchors=19
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @13
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @13
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @13
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @16
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @30
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @49
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @60
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @60
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @60
[SHOTS] oc_1:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @67
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{טו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @67
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @83
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @139
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @139
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{טז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @139
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @139
[SHOTS] oc_1:   line 9 anchors=5
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @27
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @31
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @31
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @31
[SHOTS] oc_1:   line 10 anchors=7
[SHOTS] oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @28
[SHOTS] oc_1:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @101
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @106
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @110
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
[SHOTS] oc_1:   line 11 anchors=6
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @9
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @20
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @23
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{כ}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @23
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @23
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T130.9 R1161.0 B396.9 (w1117.0) link-anchor markers(26): ["א" class=link-anchor-4 scale=0.68 raised=yes, "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-16 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ה}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ו}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T400.9 R1161.0 B476.9 (w1117.0) link-anchor markers(6): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-28 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T480.9 R1161.0 B519.0 (w1117.0) link-anchor markers(7): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "{ט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יא}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T523.0 R1161.0 B561.0 (w1117.0) link-anchor markers(6): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "[ג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T565.0 R1161.0 B641.0 (w1117.0) link-anchor markers(19): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{טז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T645.0 R1161.0 B683.0 (w1117.0) link-anchor markers(5): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T687.0 R1161.0 B763.0 (w1117.0) link-anchor markers(7): ["{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יח}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T767.0 R1161.0 B805.0 (w1117.0) link-anchor markers(6): ["י" class=link-anchor-4 scale=0.68 raised=yes, "{יט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[ח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{כ}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1: on-screen paragraphs with link-anchor overlay markers=8
[SHOTS] oc_1: GAPS markers measured=63 asymmetric(>1px)=39 maxDiff=4.8px
[SHOTS] oc_1:   gap "(א) א⟨nbsp⟩[א] יתגבר " [א] gapBefore=5.2 gapAfter=7.9
[SHOTS] oc_1:   gap "] יתגבר (א)⟨nbsp⟩[א] כא" (א) gapBefore=7.9 gapAfter=5.7
[SHOTS] oc_1:   gap "גבר (א)⟨nbsp⟩[א] כארי ל" [א] gapBefore=5.7 gapAfter=7.9
[SHOTS] oc_1:   gap "ד בבוקר {א} לעבודת" {א} gapBefore=7.9 gapAfter=7.9
[SHOTS] oc_1:   gap "בוראו ב⟨nbsp⟩[ב]⟨nbsp⟩(א) שי" [ב] gapBefore=5.2 gapAfter=6.6
[SHOTS] oc_1:   gap "ו ב⟨nbsp⟩[ב]⟨nbsp⟩(א) שיהא ה" (א) gapBefore=6.6 gapAfter=7.9
[SHOTS] oc_1:   gap "א מעורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב" (ב) gapBefore=7.9 gapAfter=5.7
[SHOTS] oc_1:   gap "ורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב] הש" {ב} gapBefore=5.7 gapAfter=6.6
[SHOTS] oc_1:   gap "(ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב] השחר: " [ב] gapBefore=6.6 gapAfter=7.9
[SHOTS] oc_1:   gap "ר). הגה (ג)⟨nbsp⟩[ג] שו" (ג) gapBefore=7.6 gapAfter=4.8
[SHOTS] oc_1:   gap "הגה (ג)⟨nbsp⟩[ג] שויתי " [ג] gapBefore=4.8 gapAfter=7.6
[SHOTS] oc_1:   gap "ובמעלות {ד} הצדיקי" {ד} gapBefore=7.6 gapAfter=7.6
[SHOTS] oc_1:   gap " יתבייש (ב)⟨nbsp⟩{ה} מפ" (ב) gapBefore=7.9 gapAfter=5.5
[SHOTS] oc_1:   gap "ייש (ב)⟨nbsp⟩{ה} מפני ב" {ה} gapBefore=5.5 gapAfter=7.9
[SHOTS] oc_1:   gap "בני אדם (ד)⟨nbsp⟩{ו}⟨nbsp⟩[ד" (ד) gapBefore=7.9 gapAfter=4.8
[SHOTS] oc_1:   gap "וא שוכב (ג)⟨nbsp⟩{◆} ומ" (ג) gapBefore=8.4 gapAfter=5.5
[SHOTS] oc_1:   gap "תו יקום (ה)⟨nbsp⟩{ח}⟨nbsp⟩[ה" (ה) gapBefore=8.4 gapAfter=4.8
[SHOTS] oc_1:   gap "(ה)⟨nbsp⟩{ח}⟨nbsp⟩[ה] בזריזו" [ה] gapBefore=5.5 gapAfter=8.4
[SHOTS] oc_1:   gap "(ב) ג⟨nbsp⟩(ד)⟨nbsp⟩{◆} המ" (ד) gapBefore=5.2 gapAfter=6.6
[SHOTS] oc_1:   gap "י הלילה (ו)⟨nbsp⟩[ו] ול" (ו) gapBefore=10.5 gapAfter=5.7
[SHOTS] oc_1:   gap "(ג) ד⟨nbsp⟩{ט}⟨nbsp⟩{◆} רא" {ט} gapBefore=5.2 gapAfter=6.6
[SHOTS] oc_1:   gap "רא שמים (ז)⟨nbsp⟩{י} שי" (ז) gapBefore=8.0 gapAfter=5.7
[SHOTS] oc_1:   gap "מים (ז)⟨nbsp⟩{י} שיהא מ" {י} gapBefore=5.7 gapAfter=8.0
[SHOTS] oc_1:   gap "דואג על (ה)⟨nbsp⟩{יא} ח" (ה) gapBefore=8.0 gapAfter=6.6
[SHOTS] before/oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready oc_1 window=1280x800 view=1280x800 dpr=1.0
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
[SHOTS] yd_91:   gap "(א) אלא {א}⟨nbsp⟩[א]⟨nbsp⟩[א" {א} gapBefore=9.3 gapAfter=5.6
[SHOTS] yd_91:   gap "אלא {א}⟨nbsp⟩[א]⟨nbsp⟩[א] שצ" [א] gapBefore=5.6 gapAfter=5.6
[SHOTS] yd_91:   gap "{א}⟨nbsp⟩[א]⟨nbsp⟩[א] שצריך " [א] gapBefore=5.6 gapAfter=9.3
[SHOTS] yd_91:   gap "] שצריך (א) להדיח " (א) gapBefore=9.3 gapAfter=9.3
[SHOTS] yd_91:   gap "(ב) ב⟨nbsp⟩{א}⟨nbsp⟩[א] כל" {א} gapBefore=5.2 gapAfter=5.7
[SHOTS] yd_91:   gap ") ב⟨nbsp⟩{א}⟨nbsp⟩[א] כל מיד" [א] gapBefore=5.7 gapAfter=10.0
[SHOTS] yd_91:   gap "חה כגון (ב) להניח " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91:   gap "ור צונן [ב] אסור ל" [ב] gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91:   gap " לכתחלה (ב) דילמא " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91:   gap "לא הדחה {ב}⟨nbsp⟩[ב]⟨nbsp⟩[א" {ב} gapBefore=12.1 gapAfter=5.7
[SHOTS] yd_91:   gap "דחה {ב}⟨nbsp⟩[ב]⟨nbsp⟩[א] וד" [ב] gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_91:   gap "{ב}⟨nbsp⟩[ב]⟨nbsp⟩[א] ודוקא " [א] gapBefore=5.7 gapAfter=12.1
[SHOTS] yd_91:   gap "הגה (ג)⟨nbsp⟩{ג}⟨nbsp⟩[ג]⟨nbsp⟩(ג" {ג} gapBefore=4.8 gapAfter=4.8
[SHOTS] yd_91:   gap "{ג}⟨nbsp⟩[ג]⟨nbsp⟩(ג) ודוקא " (ג) gapBefore=5.5 gapAfter=7.7
[SHOTS] yd_91:   gap "שר רותח {ה}⟨nbsp⟩[ז]⟨nbsp⟩[ה" {ה} gapBefore=8.0 gapAfter=5.6
[SHOTS] yd_91:   gap "[ז]⟨nbsp⟩[ה]⟨nbsp⟩(ה) הכל אס" (ה) gapBefore=6.6 gapAfter=8.0
[SHOTS] yd_91:   gap "לב צונן (ו)⟨nbsp⟩[ו]⟨nbsp⟩[ה" (ו) gapBefore=8.8 gapAfter=5.7
[SHOTS] yd_91:   gap "[ו]⟨nbsp⟩[ה]⟨nbsp⟩(ז) קולף ה" (ז) gapBefore=5.7 gapAfter=8.8
[SHOTS] yd_91:   gap "ו] מותר {ד}⟨nbsp⟩{ח}⟨nbsp⟩[ז" {ד} gapBefore=8.3 gapAfter=5.7
[SHOTS] yd_91:   gap "לל כ"ט) [ז]⟨nbsp⟩(ט) וה" [ז] gapBefore=8.3 gapAfter=5.5
[SHOTS] yd_91:   gap ""ט) [ז]⟨nbsp⟩(ט) והחלב " (ט) gapBefore=5.5 gapAfter=8.3
[SHOTS] yd_91:   gap "מת מלחו {ה}⟨nbsp⟩(יא) ד" {ה} gapBefore=9.0 gapAfter=5.7
[SHOTS] yd_91:   gap "לחו {ה}⟨nbsp⟩(יא) דהיינו" (יא) gapBefore=5.7 gapAfter=9.0
[SHOTS] before/yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_91: live tip card visible -> dismissed
[SHOTS] pre-shot yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_91 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] cm_1: activeCommentators(before)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט]
[SHOTS] cm_1: availableCommentators=33 matching=[אורים ותומים, אורים, אורים ותומים, תומים, באר הגולה על שולחן ערוך חושן משפט, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט, שפתי כהן על שולחן ערוך חושן משפט]
[SHOTS] cm_1: activeCommentators(now)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט] links loaded=5747
[SHOTS] cm_1: book="שולחן ערוך, חושן משפט" top line index=6 anchor=ReadingAnchor(6+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5747
[SHOTS] cm_1:   line 6 anchors=18
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="כ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @244
[SHOTS] cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @244
[SHOTS] cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @248
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ל" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @251
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{יח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @256
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @256
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @259
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="מ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @259
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @263
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{יט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @289
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @289
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @289
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @289
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @299
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @347
[SHOTS] cm_1:   line 7 anchors=15
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="נ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כ}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ס" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @19
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @69
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @69
[SHOTS] cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @69
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @69
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @90
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @90
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @97
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @144
[SHOTS] cm_1:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @189
[SHOTS] cm_1:   line 8 anchors=50
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ע" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @52
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @83
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @83
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @83
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @150
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="פ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @158
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @158
[SHOTS] cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @158
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @158
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @162
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @165
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @199
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="צ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @199
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @199
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יח]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @199
[SHOTS] cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @199
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @211
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @211
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @221
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @221
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @221
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @225
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @267
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @267
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @315
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @315
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @315
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יט]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @326
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @326
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @332
[SHOTS] cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @332
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כ]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @386
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @386
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @386
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @401
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כא]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @401
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @401
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
[SHOTS] cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @444
[SHOTS] cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @444
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ק" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @490
[SHOTS] cm_1:   line 9 anchors=12
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ר" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @11
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @47
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @47
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @47
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @47
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @51
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @62
[SHOTS] cm_1:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{לח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @66
[SHOTS] cm_1:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @92
[SHOTS] cm_1:   line 10 anchors=0
[SHOTS] cm_1:   line 11 anchors=0
[SHOTS] cm_1:   line 12 anchors=71
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @0
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @0
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @0
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @0
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @7
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @13
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @39
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @39
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @39
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @39
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @82
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @82
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @91
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @96
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @105
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @105
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @122
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @122
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @122
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @138
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @138
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @138
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @138
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @149
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @161
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @161
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @161
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @161
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @183
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @183
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @195
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @195
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @255
[SHOTS] cm_1:     משנה תורה, הלכות סנהדרין והעונשין המסורין להם => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @255
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @281
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @281
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @306
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @306
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @312
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @322
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @335
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ט]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @335
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @335
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @335
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[י]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @357
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @357
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @399
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @431
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @431
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יא]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @441
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @525
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @545
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @550
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @593
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @598
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @598
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @598
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @662
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @687
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @707
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @707
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @764
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @807
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @807
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @910
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @954
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @971
[SHOTS] cm_1:   line 13 anchors=0
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T13.0 R1161.0 B127.0 (w1117.0) link-anchor markers(21): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "[י]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{יג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "{יד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T131.0 R1161.0 B283.0 (w1117.0) link-anchor markers(18): ["כ" class=link-anchor-4 scale=0.68 raised=yes, "{טז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "ל" class=link-anchor-4 scale=0.68 raised=yes, "{יח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.76 raised=no(baseline), "מ" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "{ג}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "•" class=link-anchor-4 scale=0.5666666666666668 raised=yes]
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T287.0 R1161.0 B363.0 (w1117.0) link-anchor markers(14): ["נ" class=link-anchor-4 scale=0.68 raised=yes, "{כ}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-17 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ס" class=link-anchor-4 scale=0.68 raised=yes, "{כא}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T367.0 R1161.0 B557.0 (w1117.0) link-anchor markers(50): ["ע" class=link-anchor-4 scale=0.68 raised=yes, "{כב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "(יב)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "פ" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "{כג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-17 scale=0.88 raised=no(baseline), "צ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[יח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{כד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ח}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "[יט]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יט)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[כ]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(כ)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{כה}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[כא]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(טז)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "ק" class=link-anchor-4 scale=0.4722222222222223 raised=yes]
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T561.0 R1161.0 B637.0 (w1117.0) link-anchor markers(10): ["ר" class=link-anchor-4 scale=0.68 raised=yes, "{כו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[כב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(כב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[כג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[יז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(כג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(כ)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T743.0 R1161.0 B1123.0 (w1117.0) link-anchor markers(70): ["(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "א" class=link-anchor-4 scale=0.68 raised=yes, "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "ד" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "[ד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-17 scale=0.88 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "ו" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "[ז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.5277777777777779 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.5277777777777779 raised=no(baseline), "ח" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "{ו}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "ט" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "{ח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[יב]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] cm_1: on-screen paragraphs with link-anchor overlay markers=6
[SHOTS] cm_1: GAPS markers measured=152 asymmetric(>1px)=76 maxDiff=8.5px
[SHOTS] cm_1:   gap "ים בא"י [י]⟨nbsp⟩(ה) נז" [י] gapBefore=14.1 gapAfter=6.6
[SHOTS] cm_1:   gap "א"י [י]⟨nbsp⟩(ה) נזק צע" (ה) gapBefore=6.6 gapAfter=14.1
[SHOTS] cm_1:   gap "נזק צער (ז)⟨nbsp⟩(י)⟨nbsp⟩{י" (ז) gapBefore=14.1 gapAfter=5.6
[SHOTS] cm_1:   gap "צער (ז)⟨nbsp⟩(י)⟨nbsp⟩{יא}⟨nbsp⟩[" (י) gapBefore=5.6 gapAfter=5.7
[SHOTS] cm_1:   gap "(ז)⟨nbsp⟩(י)⟨nbsp⟩{יא}⟨nbsp⟩[ו]⟨nbsp⟩(ו" {יא} gapBefore=5.7 gapAfter=5.7
[SHOTS] cm_1:   gap "י)⟨nbsp⟩{יא}⟨nbsp⟩[ו]⟨nbsp⟩(ו) ופ" [ו] gapBefore=5.7 gapAfter=5.7
[SHOTS] cm_1:   gap "יא}⟨nbsp⟩[ו]⟨nbsp⟩(ו) ופגם {" (ו) gapBefore=5.7 gapAfter=14.1
[SHOTS] cm_1:   gap "ו) ופגם {יב} ובושת " {יב} gapBefore=14.1 gapAfter=14.1
[SHOTS] cm_1:   gap "} ובושת {יג} וכופר " {יג} gapBefore=14.1 gapAfter=14.1
[SHOTS] cm_1:   gap "ר {א}⟨nbsp⟩י⟨nbsp⟩{יד}⟨nbsp⟩[יא]⟨nbsp⟩(" {יד} gapBefore=5.2 gapAfter=5.7
[SHOTS] cm_1:   gap "⟨nbsp⟩י⟨nbsp⟩{יד}⟨nbsp⟩[יא]⟨nbsp⟩(ז) אב" [יא] gapBefore=5.7 gapAfter=6.6
[SHOTS] cm_1:   gap "ד}⟨nbsp⟩[יא]⟨nbsp⟩(ז) אבל שב" (ז) gapBefore=6.6 gapAfter=9.0
[SHOTS] cm_1:   gap " וריפוי (יא) מגבין:" (יא) gapBefore=9.0 gapAfter=9.0
[SHOTS] cm_1:   gap "ין: הגה {טו} וי"א ש" {טו} gapBefore=9.0 gapAfter=9.0
[SHOTS] cm_1:   gap "ן החובל (ח)⟨nbsp⟩(יב)⟨nbsp⟩[" (ח) gapBefore=8.0 gapAfter=5.6
[SHOTS] cm_1:   gap "ח)⟨nbsp⟩(יב)⟨nbsp⟩[ז] לפייס " [ז] gapBefore=5.7 gapAfter=8.0
[SHOTS] cm_1:   gap " כ⟨nbsp⟩{טז}⟨nbsp⟩[יג] בהמה ש" [יג] gapBefore=5.7 gapAfter=10.2
[SHOTS] cm_1:   gap "ין בא"י {יז}⟨nbsp⟩[ב] וכ" {יז} gapBefore=8.1 gapAfter=5.7
[SHOTS] cm_1:   gap ""י {יז}⟨nbsp⟩[ב] וכן {ב" [ב] gapBefore=5.7 gapAfter=8.1
[SHOTS] cm_1:   gap " ל שגנב {יח}⟨nbsp⟩[ח] או" {יח} gapBefore=8.1 gapAfter=5.7
[SHOTS] cm_1:   gap "נב {יח}⟨nbsp⟩[ח] או (ט)" [ח] gapBefore=5.7 gapAfter=8.1
[SHOTS] cm_1:   gap "⟨nbsp⟩[ח] או (ט)⟨nbsp⟩מ גזל " (ט) gapBefore=8.1 gapAfter=5.6
[SHOTS] cm_1:   gap "בד: הגה {יט}⟨nbsp⟩[יד]⟨nbsp⟩{" {יט} gapBefore=8.1 gapAfter=4.8
[SHOTS] cm_1:   gap "יד]⟨nbsp⟩{ג}⟨nbsp⟩(ט) וי"א ד" (ט) gapBefore=5.4 gapAfter=8.1
[SHOTS] before/cm_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot cm_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready cm_1 window=1280x800 view=1280x800 dpr=1.0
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
[SHOTS] tur_oc_1:   gap "[א]⟨nbsp⟩{א} יהודה " {א} gapBefore=5.7 gapAfter=8.1
[SHOTS] tur_oc_1:   gap " שבשמים (א) פרט (א" (א) gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "(א) פרט (א) ארבעה " (א) gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "א יתברך [ג] והתחיל" [ג] gapBefore=8.7 gapAfter=8.7
[SHOTS] tur_oc_1:   gap "עז כנמר (ב) לפי שה" (ב) gapBefore=8.7 gapAfter=8.7
[SHOTS] tur_oc_1:   gap "מלעיגין (ג) ואל תמ" (ג) gapBefore=8.6 gapAfter=8.6
[SHOTS] tur_oc_1:   gap "ת המצוה {ב}⟨nbsp⟩(ד) וכ" {ב} gapBefore=8.6 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "צוה {ב}⟨nbsp⟩(ד) וכן א"" (ד) gapBefore=5.7 gapAfter=8.6
[SHOTS] tur_oc_1:   gap "בשר ודם (ה) וכן (ב" (ה) gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "(ה) וכן (ב) הוא או" (ב) gapBefore=8.1 gapAfter=8.1
[SHOTS] tur_oc_1:   gap "א יתברך [ד]⟨nbsp⟩{ג} על" [ד] gapBefore=8.6 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ברך [ד]⟨nbsp⟩{ג} על כן " {ג} gapBefore=5.7 gapAfter=8.6
[SHOTS] tur_oc_1:   gap "ן העו"ג [ה] היה מח" [ה] gapBefore=10.8 gapAfter=10.8
[SHOTS] tur_oc_1:   gap "ים עליו {ד}⟨nbsp⟩(ו) וא" {ד} gapBefore=10.0 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ליו {ד}⟨nbsp⟩(ו) ואמר [" (ו) gapBefore=5.7 gapAfter=10.0
[SHOTS] tur_oc_1:   gap " גומרין [ח]⟨nbsp⟩(ג) וא" [ח] gapBefore=8.2 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "רין [ח]⟨nbsp⟩(ג) ואמר (" (ג) gapBefore=5.7 gapAfter=8.2
[SHOTS] tur_oc_1:   gap "בעבודתו [י]⟨nbsp⟩(ד) וא" [י] gapBefore=8.8 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "דתו [י]⟨nbsp⟩(ד) ואמר ר" (ד) gapBefore=5.7 gapAfter=8.8
[SHOTS] tur_oc_1:   gap " הרגלים {ה}⟨nbsp⟩(ח) שר" {ה} gapBefore=8.8 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "לים {ה}⟨nbsp⟩(ח) שרגליך" (ח) gapBefore=5.7 gapAfter=8.8
[SHOTS] tur_oc_1:   gap "ב ירוצו (ט)⟨nbsp⟩[יא]⟨nbsp⟩{" (ט) gapBefore=8.8 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "ט)⟨nbsp⟩[יא]⟨nbsp⟩{ו} וכן (ה" {ו} gapBefore=5.7 gapAfter=8.8
[SHOTS] tur_oc_1:   gap "סעיף א] [יב]⟨nbsp⟩{ח} לכ" [יב] gapBefore=9.4 gapAfter=5.7
[SHOTS] before/tur_oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot tur_oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready tur_oc_1 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] dark=true
[SHOTS] oc_1_dark: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
[SHOTS] oc_1_dark: availableCommentators=31 matching=[אשל אברהם על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
[SHOTS] oc_1_dark: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2965
[SHOTS] oc_1_dark: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2965
[SHOTS] oc_1_dark:   line 4 anchors=26
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @10
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @27
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @40
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @40
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @55
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @55
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @55
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @89
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @162
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @589
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @589
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @602
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @602
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @602
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @628
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @678
[SHOTS] oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @678
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @701
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @701
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @701
[SHOTS] oc_1_dark:   line 5 anchors=6
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @95
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @95
[SHOTS] oc_1_dark:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @107
[SHOTS] oc_1_dark:   line 6 anchors=7
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @22
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{י}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @22
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @41
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יא}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @41
[SHOTS] oc_1_dark:   line 7 anchors=6
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @8
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @20
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @20
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @34
[SHOTS] oc_1_dark:   line 8 anchors=19
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @13
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @13
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @13
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @16
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @30
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @49
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @60
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @60
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @60
[SHOTS] oc_1_dark:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-28 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @67
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{טו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @67
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @83
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @139
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @139
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{טז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @139
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @139
[SHOTS] oc_1_dark:   line 9 anchors=5
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @27
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @31
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @31
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @31
[SHOTS] oc_1_dark:   line 10 anchors=7
[SHOTS] oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @28
[SHOTS] oc_1_dark:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-28 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @101
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @106
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @110
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
[SHOTS] oc_1_dark:   line 11 anchors=6
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @9
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @20
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @23
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{כ}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @23
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @23
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T130.9 R1161.0 B396.9 (w1117.0) link-anchor markers(26): ["א" class=link-anchor-4 scale=0.68 raised=yes, "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-16 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ה}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ו}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T400.9 R1161.0 B476.9 (w1117.0) link-anchor markers(6): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-28 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T480.9 R1161.0 B519.0 (w1117.0) link-anchor markers(7): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "{ט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יא}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T523.0 R1161.0 B561.0 (w1117.0) link-anchor markers(6): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "[ג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T565.0 R1161.0 B641.0 (w1117.0) link-anchor markers(19): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-28 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{טז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T645.0 R1161.0 B683.0 (w1117.0) link-anchor markers(5): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T687.0 R1161.0 B763.0 (w1117.0) link-anchor markers(7): ["{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-28 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יח}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T767.0 R1161.0 B805.0 (w1117.0) link-anchor markers(6): ["י" class=link-anchor-4 scale=0.68 raised=yes, "{יט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[ח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{כ}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1_dark: on-screen paragraphs with link-anchor overlay markers=8
[SHOTS] oc_1_dark: GAPS markers measured=63 asymmetric(>1px)=39 maxDiff=4.8px
[SHOTS] oc_1_dark:   gap "(א) א⟨nbsp⟩[א] יתגבר " [א] gapBefore=5.2 gapAfter=7.9
[SHOTS] oc_1_dark:   gap "] יתגבר (א)⟨nbsp⟩[א] כא" (א) gapBefore=7.9 gapAfter=5.7
[SHOTS] oc_1_dark:   gap "גבר (א)⟨nbsp⟩[א] כארי ל" [א] gapBefore=5.7 gapAfter=7.9
[SHOTS] oc_1_dark:   gap "ד בבוקר {א} לעבודת" {א} gapBefore=7.9 gapAfter=7.9
[SHOTS] oc_1_dark:   gap "בוראו ב⟨nbsp⟩[ב]⟨nbsp⟩(א) שי" [ב] gapBefore=5.2 gapAfter=6.6
[SHOTS] oc_1_dark:   gap "ו ב⟨nbsp⟩[ב]⟨nbsp⟩(א) שיהא ה" (א) gapBefore=6.6 gapAfter=7.9
[SHOTS] oc_1_dark:   gap "א מעורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב" (ב) gapBefore=7.9 gapAfter=5.7
[SHOTS] oc_1_dark:   gap "ורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב] הש" {ב} gapBefore=5.7 gapAfter=6.6
[SHOTS] oc_1_dark:   gap "(ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב] השחר: " [ב] gapBefore=6.6 gapAfter=7.9
[SHOTS] oc_1_dark:   gap "ר). הגה (ג)⟨nbsp⟩[ג] שו" (ג) gapBefore=7.6 gapAfter=4.8
[SHOTS] oc_1_dark:   gap "הגה (ג)⟨nbsp⟩[ג] שויתי " [ג] gapBefore=4.8 gapAfter=7.6
[SHOTS] oc_1_dark:   gap "ובמעלות {ד} הצדיקי" {ד} gapBefore=7.6 gapAfter=7.6
[SHOTS] oc_1_dark:   gap " יתבייש (ב)⟨nbsp⟩{ה} מפ" (ב) gapBefore=7.9 gapAfter=5.5
[SHOTS] oc_1_dark:   gap "ייש (ב)⟨nbsp⟩{ה} מפני ב" {ה} gapBefore=5.5 gapAfter=7.9
[SHOTS] oc_1_dark:   gap "בני אדם (ד)⟨nbsp⟩{ו}⟨nbsp⟩[ד" (ד) gapBefore=7.9 gapAfter=4.8
[SHOTS] oc_1_dark:   gap "וא שוכב (ג)⟨nbsp⟩{◆} ומ" (ג) gapBefore=8.4 gapAfter=5.5
[SHOTS] oc_1_dark:   gap "תו יקום (ה)⟨nbsp⟩{ח}⟨nbsp⟩[ה" (ה) gapBefore=8.4 gapAfter=4.8
[SHOTS] oc_1_dark:   gap "(ה)⟨nbsp⟩{ח}⟨nbsp⟩[ה] בזריזו" [ה] gapBefore=5.5 gapAfter=8.4
[SHOTS] oc_1_dark:   gap "(ב) ג⟨nbsp⟩(ד)⟨nbsp⟩{◆} המ" (ד) gapBefore=5.2 gapAfter=6.6
[SHOTS] oc_1_dark:   gap "י הלילה (ו)⟨nbsp⟩[ו] ול" (ו) gapBefore=10.5 gapAfter=5.7
[SHOTS] oc_1_dark:   gap "(ג) ד⟨nbsp⟩{ט}⟨nbsp⟩{◆} רא" {ט} gapBefore=5.2 gapAfter=6.6
[SHOTS] oc_1_dark:   gap "רא שמים (ז)⟨nbsp⟩{י} שי" (ז) gapBefore=8.0 gapAfter=5.7
[SHOTS] oc_1_dark:   gap "מים (ז)⟨nbsp⟩{י} שיהא מ" {י} gapBefore=5.7 gapAfter=8.0
[SHOTS] oc_1_dark:   gap "דואג על (ה)⟨nbsp⟩{יא} ח" (ה) gapBefore=8.0 gapAfter=6.6
[SHOTS] before/oc_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot oc_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready oc_1_dark window=1280x800 view=1280x800 dpr=1.0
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
[SHOTS] yd_91_dark:   gap "(א) אלא {א}⟨nbsp⟩[א]⟨nbsp⟩[א" {א} gapBefore=9.3 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "אלא {א}⟨nbsp⟩[א]⟨nbsp⟩[א] שצ" [א] gapBefore=5.6 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "{א}⟨nbsp⟩[א]⟨nbsp⟩[א] שצריך " [א] gapBefore=5.6 gapAfter=9.3
[SHOTS] yd_91_dark:   gap "] שצריך (א) להדיח " (א) gapBefore=9.3 gapAfter=9.3
[SHOTS] yd_91_dark:   gap "(ב) ב⟨nbsp⟩{א}⟨nbsp⟩[א] כל" {א} gapBefore=5.2 gapAfter=5.7
[SHOTS] yd_91_dark:   gap ") ב⟨nbsp⟩{א}⟨nbsp⟩[א] כל מיד" [א] gapBefore=5.7 gapAfter=10.0
[SHOTS] yd_91_dark:   gap "חה כגון (ב) להניח " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91_dark:   gap "ור צונן [ב] אסור ל" [ב] gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91_dark:   gap " לכתחלה (ב) דילמא " (ב) gapBefore=10.0 gapAfter=10.0
[SHOTS] yd_91_dark:   gap "לא הדחה {ב}⟨nbsp⟩[ב]⟨nbsp⟩[א" {ב} gapBefore=12.1 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "דחה {ב}⟨nbsp⟩[ב]⟨nbsp⟩[א] וד" [ב] gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "{ב}⟨nbsp⟩[ב]⟨nbsp⟩[א] ודוקא " [א] gapBefore=5.7 gapAfter=12.1
[SHOTS] yd_91_dark:   gap "הגה (ג)⟨nbsp⟩{ג}⟨nbsp⟩[ג]⟨nbsp⟩(ג" {ג} gapBefore=4.8 gapAfter=4.8
[SHOTS] yd_91_dark:   gap "{ג}⟨nbsp⟩[ג]⟨nbsp⟩(ג) ודוקא " (ג) gapBefore=5.5 gapAfter=7.7
[SHOTS] yd_91_dark:   gap "שר רותח {ה}⟨nbsp⟩[ז]⟨nbsp⟩[ה" {ה} gapBefore=8.0 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "[ז]⟨nbsp⟩[ה]⟨nbsp⟩(ה) הכל אס" (ה) gapBefore=6.6 gapAfter=8.0
[SHOTS] yd_91_dark:   gap "לב צונן (ו)⟨nbsp⟩[ו]⟨nbsp⟩[ה" (ו) gapBefore=8.8 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "[ו]⟨nbsp⟩[ה]⟨nbsp⟩(ז) קולף ה" (ז) gapBefore=5.7 gapAfter=8.8
[SHOTS] yd_91_dark:   gap "ו] מותר {ד}⟨nbsp⟩{ח}⟨nbsp⟩[ז" {ד} gapBefore=8.3 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "לל כ"ט) [ז]⟨nbsp⟩(ט) וה" [ז] gapBefore=8.3 gapAfter=5.5
[SHOTS] yd_91_dark:   gap ""ט) [ז]⟨nbsp⟩(ט) והחלב " (ט) gapBefore=5.5 gapAfter=8.3
[SHOTS] yd_91_dark:   gap "מת מלחו {ה}⟨nbsp⟩(יא) ד" {ה} gapBefore=9.0 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "לחו {ה}⟨nbsp⟩(יא) דהיינו" (יא) gapBefore=5.7 gapAfter=9.0
[SHOTS] before/yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_91_dark window=1280x800 view=1280x800 dpr=1.0
[SHOTS] cm_1_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט]
[SHOTS] cm_1_dark: availableCommentators=33 matching=[אורים ותומים, אורים, אורים ותומים, תומים, באר הגולה על שולחן ערוך חושן משפט, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט, שפתי כהן על שולחן ערוך חושן משפט]
[SHOTS] cm_1_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט] links loaded=5747
[SHOTS] cm_1_dark: book="שולחן ערוך, חושן משפט" top line index=6 anchor=ReadingAnchor(6+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5747
[SHOTS] cm_1_dark:   line 6 anchors=18
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="כ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{טז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{יז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @244
[SHOTS] cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @244
[SHOTS] cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @248
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ל" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @251
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{יח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @256
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @256
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @259
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="מ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @259
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @263
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{יט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @289
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @289
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @289
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @289
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @299
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @347
[SHOTS] cm_1_dark:   line 7 anchors=15
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="נ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כ}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ס" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @19
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @69
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @69
[SHOTS] cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @69
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @69
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @90
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @90
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @97
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @144
[SHOTS] cm_1_dark:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @189
[SHOTS] cm_1_dark:   line 8 anchors=50
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ע" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @52
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @83
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @83
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @83
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @150
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="פ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @158
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @158
[SHOTS] cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @158
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @158
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @162
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @165
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @199
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="צ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @199
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @199
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יח]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @199
[SHOTS] cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @199
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @211
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @211
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @221
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @221
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @221
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @225
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @267
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @267
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @315
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @315
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @315
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יט]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @326
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @326
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @332
[SHOTS] cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @332
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כ]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @386
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @386
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @386
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @401
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כא]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @401
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @401
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
[SHOTS] cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @444
[SHOTS] cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @444
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ק" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @490
[SHOTS] cm_1_dark:   line 9 anchors=12
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ר" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{כו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @11
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @47
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[כג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @47
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @47
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @47
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @51
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @62
[SHOTS] cm_1_dark:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{לח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @66
[SHOTS] cm_1_dark:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @92
[SHOTS] cm_1_dark:   line 10 anchors=0
[SHOTS] cm_1_dark:   line 11 anchors=0
[SHOTS] cm_1_dark:   line 12 anchors=71
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @0
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @0
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @0
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @0
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @7
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @13
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @39
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @39
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @39
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @39
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @82
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @82
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @91
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @96
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @105
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @105
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @122
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @122
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @122
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @138
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @138
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @138
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @138
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @149
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @161
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @161
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @161
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @161
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @183
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @183
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @195
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @195
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @255
[SHOTS] cm_1_dark:     משנה תורה, הלכות סנהדרין והעונשין המסורין להם => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @255
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @281
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @281
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @306
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @306
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @312
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @322
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @335
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[ט]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @335
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @335
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @335
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[י]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @357
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @357
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @399
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @431
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @431
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יא]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @441
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יב]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @525
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @545
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @550
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @593
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יג]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @598
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @598
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @598
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @662
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[יד]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @687
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @707
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @707
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @764
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טו]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @807
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @807
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-1 text="[טז]" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=[x] bold=false font=Mekorot) @910
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @954
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @971
[SHOTS] cm_1_dark:   line 13 anchors=0
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T13.0 R1161.0 B127.0 (w1117.0) link-anchor markers(21): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "[י]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{יג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "{יד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T131.0 R1161.0 B283.0 (w1117.0) link-anchor markers(18): ["כ" class=link-anchor-4 scale=0.68 raised=yes, "{טז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "ל" class=link-anchor-4 scale=0.68 raised=yes, "{יח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.76 raised=no(baseline), "מ" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "{ג}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "•" class=link-anchor-4 scale=0.5666666666666668 raised=yes]
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T287.0 R1161.0 B363.0 (w1117.0) link-anchor markers(14): ["נ" class=link-anchor-4 scale=0.68 raised=yes, "{כ}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-17 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ס" class=link-anchor-4 scale=0.68 raised=yes, "{כא}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T367.0 R1161.0 B557.0 (w1117.0) link-anchor markers(50): ["ע" class=link-anchor-4 scale=0.68 raised=yes, "{כב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "(יב)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "פ" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "{כג}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-17 scale=0.88 raised=no(baseline), "צ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[יח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{כד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ח}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "[יט]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יט)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[כ]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(כ)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{כה}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[כא]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(טז)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "ק" class=link-anchor-4 scale=0.4722222222222223 raised=yes]
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T561.0 R1161.0 B637.0 (w1117.0) link-anchor markers(10): ["ר" class=link-anchor-4 scale=0.68 raised=yes, "{כו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[כב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(כב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[כג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[יז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(כג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(כ)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T743.0 R1161.0 B1123.0 (w1117.0) link-anchor markers(70): ["(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "א" class=link-anchor-4 scale=0.68 raised=yes, "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "ד" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "[ד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-17 scale=0.88 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "ו" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "[ז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.5277777777777779 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.5277777777777779 raised=no(baseline), "ח" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "{ו}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "ט" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "{ח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[יב]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יד]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] cm_1_dark: on-screen paragraphs with link-anchor overlay markers=6
[SHOTS] cm_1_dark: GAPS markers measured=152 asymmetric(>1px)=76 maxDiff=8.5px
[SHOTS] cm_1_dark:   gap "ים בא"י [י]⟨nbsp⟩(ה) נז" [י] gapBefore=14.1 gapAfter=6.6
[SHOTS] cm_1_dark:   gap "א"י [י]⟨nbsp⟩(ה) נזק צע" (ה) gapBefore=6.6 gapAfter=14.1
[SHOTS] cm_1_dark:   gap "נזק צער (ז)⟨nbsp⟩(י)⟨nbsp⟩{י" (ז) gapBefore=14.1 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "צער (ז)⟨nbsp⟩(י)⟨nbsp⟩{יא}⟨nbsp⟩[" (י) gapBefore=5.6 gapAfter=5.7
[SHOTS] cm_1_dark:   gap "(ז)⟨nbsp⟩(י)⟨nbsp⟩{יא}⟨nbsp⟩[ו]⟨nbsp⟩(ו" {יא} gapBefore=5.7 gapAfter=5.7
[SHOTS] cm_1_dark:   gap "י)⟨nbsp⟩{יא}⟨nbsp⟩[ו]⟨nbsp⟩(ו) ופ" [ו] gapBefore=5.7 gapAfter=5.7
[SHOTS] cm_1_dark:   gap "יא}⟨nbsp⟩[ו]⟨nbsp⟩(ו) ופגם {" (ו) gapBefore=5.7 gapAfter=14.1
[SHOTS] cm_1_dark:   gap "ו) ופגם {יב} ובושת " {יב} gapBefore=14.1 gapAfter=14.1
[SHOTS] cm_1_dark:   gap "} ובושת {יג} וכופר " {יג} gapBefore=14.1 gapAfter=14.1
[SHOTS] cm_1_dark:   gap "ר {א}⟨nbsp⟩י⟨nbsp⟩{יד}⟨nbsp⟩[יא]⟨nbsp⟩(" {יד} gapBefore=5.2 gapAfter=5.7
[SHOTS] cm_1_dark:   gap "⟨nbsp⟩י⟨nbsp⟩{יד}⟨nbsp⟩[יא]⟨nbsp⟩(ז) אב" [יא] gapBefore=5.7 gapAfter=6.6
[SHOTS] cm_1_dark:   gap "ד}⟨nbsp⟩[יא]⟨nbsp⟩(ז) אבל שב" (ז) gapBefore=6.6 gapAfter=9.0
[SHOTS] cm_1_dark:   gap " וריפוי (יא) מגבין:" (יא) gapBefore=9.0 gapAfter=9.0
[SHOTS] cm_1_dark:   gap "ין: הגה {טו} וי"א ש" {טו} gapBefore=9.0 gapAfter=9.0
[SHOTS] cm_1_dark:   gap "ן החובל (ח)⟨nbsp⟩(יב)⟨nbsp⟩[" (ח) gapBefore=8.0 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "ח)⟨nbsp⟩(יב)⟨nbsp⟩[ז] לפייס " [ז] gapBefore=5.7 gapAfter=8.0
[SHOTS] cm_1_dark:   gap " כ⟨nbsp⟩{טז}⟨nbsp⟩[יג] בהמה ש" [יג] gapBefore=5.7 gapAfter=10.2
[SHOTS] cm_1_dark:   gap "ין בא"י {יז}⟨nbsp⟩[ב] וכ" {יז} gapBefore=8.1 gapAfter=5.7
[SHOTS] cm_1_dark:   gap ""י {יז}⟨nbsp⟩[ב] וכן {ב" [ב] gapBefore=5.7 gapAfter=8.1
[SHOTS] cm_1_dark:   gap " ל שגנב {יח}⟨nbsp⟩[ח] או" {יח} gapBefore=8.1 gapAfter=5.7
[SHOTS] cm_1_dark:   gap "נב {יח}⟨nbsp⟩[ח] או (ט)" [ח] gapBefore=5.7 gapAfter=8.1
[SHOTS] cm_1_dark:   gap "⟨nbsp⟩[ח] או (ט)⟨nbsp⟩מ גזל " (ט) gapBefore=8.1 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "בד: הגה {יט}⟨nbsp⟩[יד]⟨nbsp⟩{" {יט} gapBefore=8.1 gapAfter=4.8
[SHOTS] cm_1_dark:   gap "יד]⟨nbsp⟩{ג}⟨nbsp⟩(ט) וי"א ד" (ט) gapBefore=5.4 gapAfter=8.1
[SHOTS] before/cm_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot cm_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready cm_1_dark window=1280x800 view=1280x800 dpr=1.0
[SHOTS] finished
```

## [SHOTS] log — after
```
[SHOTS] phase=after lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
[SHOTS] after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
[SHOTS] book "שולחן ערוך, יורה דעה": matches=1 ids=[383]
[SHOTS] book "שולחן ערוך, חושן משפט": matches=1 ids=[385]
[SHOTS] book "טור": matches=1 ids=[380]
[SHOTS] oc_1: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
[SHOTS] oc_1: availableCommentators=31 matching=[אשל אברהם על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
[SHOTS] oc_1: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2965
[SHOTS] oc_1: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2965
[SHOTS] oc_1:   line 4 anchors=26
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @10
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @27
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @40
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @40
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @55
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @55
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @55
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @89
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @162
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @589
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @589
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @602
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @602
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @602
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @628
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @678
[SHOTS] oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @678
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @701
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @701
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @701
[SHOTS] oc_1:   line 5 anchors=6
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @95
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @95
[SHOTS] oc_1:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @107
[SHOTS] oc_1:   line 6 anchors=7
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{ט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @22
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{י}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @22
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @41
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יא}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @41
[SHOTS] oc_1:   line 7 anchors=6
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @8
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @20
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @20
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @34
[SHOTS] oc_1:   line 8 anchors=19
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @13
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @13
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @13
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @16
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @30
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @49
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @60
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @60
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @60
[SHOTS] oc_1:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @67
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{טו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @67
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @83
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @139
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @139
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{טז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @139
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @139
[SHOTS] oc_1:   line 9 anchors=5
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @27
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @31
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @31
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @31
[SHOTS] oc_1:   line 10 anchors=7
[SHOTS] oc_1:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1:     מגן אברהם => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @28
[SHOTS] oc_1:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @101
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @106
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @110
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
[SHOTS] oc_1:   line 11 anchors=6
[SHOTS] oc_1:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{יט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @9
[SHOTS] oc_1:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @20
[SHOTS] oc_1:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @23
[SHOTS] oc_1:     משנה ברורה => class=link-anchor-16 text="{כ}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @23
[SHOTS] oc_1:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @23
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T130.9 R1161.0 B396.9 (w1117.0) link-anchor markers(26): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-16 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ה}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ו}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T400.9 R1161.0 B476.9 (w1117.0) link-anchor markers(6): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T480.9 R1161.0 B519.0 (w1117.0) link-anchor markers(7): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "{ט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יא}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T523.0 R1161.0 B561.0 (w1117.0) link-anchor markers(6): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T565.0 R1161.0 B641.0 (w1117.0) link-anchor markers(19): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{טז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T645.0 R1161.0 B683.0 (w1117.0) link-anchor markers(5): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T687.0 R1161.0 B763.0 (w1117.0) link-anchor markers(7): ["{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{יח}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1:   overlay paragraph rect=L44.0 T767.0 R1161.0 B805.0 (w1117.0) link-anchor markers(6): ["י" class=link-anchor-4 scale=0.68 raised=yes, "{יט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{כ}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1: on-screen paragraphs with link-anchor overlay markers=8
[SHOTS] oc_1: GAPS markers measured=63 asymmetric(>1px)=36 maxDiff=5.0px
[SHOTS] oc_1:   gap "(א) א⟨nbsp⟩(א)⟨nbsp⟩יתגבר " (א) gapBefore=5.2 gapAfter=6.5
[SHOTS] oc_1:   gap ")⟨nbsp⟩יתגבר (א)⟨nbsp⟩[א]⟨nbsp⟩כא" (א) gapBefore=7.9 gapAfter=5.7
[SHOTS] oc_1:   gap "גבר (א)⟨nbsp⟩[א]⟨nbsp⟩כארי ל" [א] gapBefore=5.7 gapAfter=5.7
[SHOTS] oc_1:   gap "ד בבוקר {א}⟨nbsp⟩לעבודת" {א} gapBefore=7.9 gapAfter=6.6
[SHOTS] oc_1:   gap "בוראו ב⟨nbsp⟩(ב)⟨nbsp⟩(א)⟨nbsp⟩שי" (ב) gapBefore=5.2 gapAfter=6.5
[SHOTS] oc_1:   gap "ו ב⟨nbsp⟩(ב)⟨nbsp⟩(א)⟨nbsp⟩שיהא ה" (א) gapBefore=6.5 gapAfter=6.6
[SHOTS] oc_1:   gap "א מעורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב" (ב) gapBefore=7.9 gapAfter=5.7
[SHOTS] oc_1:   gap "ורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב]⟨nbsp⟩הש" {ב} gapBefore=5.7 gapAfter=6.6
[SHOTS] oc_1:   gap "(ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב]⟨nbsp⟩השחר: " [ב] gapBefore=6.6 gapAfter=5.7
[SHOTS] oc_1:   gap "ר). הגה (ג)⟨nbsp⟩[ג]⟨nbsp⟩שו" (ג) gapBefore=8.0 gapAfter=4.8
[SHOTS] oc_1:   gap "הגה (ג)⟨nbsp⟩[ג]⟨nbsp⟩שויתי " [ג] gapBefore=4.8 gapAfter=4.8
[SHOTS] oc_1:   gap "ובמעלות {ד}⟨nbsp⟩הצדיקי" {ד} gapBefore=8.0 gapAfter=5.5
[SHOTS] oc_1:   gap " יתבייש (ב)⟨nbsp⟩{ה}⟨nbsp⟩מפ" (ב) gapBefore=10.5 gapAfter=5.5
[SHOTS] oc_1:   gap "ייש (ב)⟨nbsp⟩{ה}⟨nbsp⟩מפני ב" {ה} gapBefore=5.5 gapAfter=5.5
[SHOTS] oc_1:   gap "דת הש"י {ז}⟨nbsp⟩גם בהצ" {ז} gapBefore=9.2 gapAfter=5.5
[SHOTS] oc_1:   gap "וא שוכב (ג)⟨nbsp⟩{◆}⟨nbsp⟩ומ" (ג) gapBefore=9.2 gapAfter=5.5
[SHOTS] oc_1:   gap "תו יקום (ה)⟨nbsp⟩{ח}⟨nbsp⟩[ה" (ה) gapBefore=9.2 gapAfter=4.8
[SHOTS] oc_1:   gap "(ב) ג⟨nbsp⟩(ד)⟨nbsp⟩{◆}⟨nbsp⟩המ" (ד) gapBefore=5.2 gapAfter=6.6
[SHOTS] oc_1:   gap "ף הלילה [א]⟨nbsp⟩שהתפלה" [א] gapBefore=8.0 gapAfter=5.6
[SHOTS] oc_1:   gap "(ג) ד⟨nbsp⟩{ט}⟨nbsp⟩{◆}⟨nbsp⟩רא" {ט} gapBefore=5.2 gapAfter=6.6
[SHOTS] oc_1:   gap "רא שמים (ז)⟨nbsp⟩{י}⟨nbsp⟩שי" (ז) gapBefore=8.0 gapAfter=5.7
[SHOTS] oc_1:   gap "דואג על (ה)⟨nbsp⟩{יא}⟨nbsp⟩ח" (ה) gapBefore=8.0 gapAfter=6.6
[SHOTS] oc_1:   gap "(ד) ה⟨nbsp⟩(ג)⟨nbsp⟩טוב (ו" (ג) gapBefore=5.2 gapAfter=6.5
[SHOTS] oc_1:   gap "(ג)⟨nbsp⟩טוב (ו)⟨nbsp⟩מעט תח" (ו) gapBefore=8.0 gapAfter=6.6
[SHOTS] after/oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready oc_1 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] yd_91: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה]
[SHOTS] yd_91: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
[SHOTS] yd_91: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=8738
[SHOTS] yd_91: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=8738
[SHOTS] yd_91:   line 858 anchors=6
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @35
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @39
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @39
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @39
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @45
[SHOTS] yd_91:   line 859 anchors=13
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @67
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @99
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @99
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91:   line 860 anchors=4
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @32
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @43
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @57
[SHOTS] yd_91:   line 861 anchors=28
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @20
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @78
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @87
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @87
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @96
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @101
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @107
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @172
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @182
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @192
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @197
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @197
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @197
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @197
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @197
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @244
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @249
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @272
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @315
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @348
[SHOTS] yd_91:   line 862 anchors=54
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @36
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @36
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @68
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @68
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @68
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @68
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @68
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @138
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @138
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @227
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @227
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @227
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @227
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @337
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @455
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @508
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @513
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @622
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @736
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @736
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @736
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @756
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @835
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @835
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @873
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @878
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @902
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @968
[SHOTS] yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1084
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1111
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1111
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1120
[SHOTS] yd_91:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1142
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1175
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1269
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1273
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1284
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1518
[SHOTS] yd_91:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1578
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1618
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1702
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1724
[SHOTS] yd_91:   line 863 anchors=7
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @70
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @155
[SHOTS] yd_91:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91:   line 864 anchors=17
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @73
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @113
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @118
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @118
[SHOTS] yd_91:     חוות דעת ביאורים => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @166
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @208
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @213
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
[SHOTS] yd_91:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @274
[SHOTS] yd_91:     חוות דעת חדושים => class=link-anchor-31 text="{כב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @291
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @296
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @353
[SHOTS] yd_91:   line 865 anchors=4
[SHOTS] yd_91:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] yd_91:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] yd_91:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T130.9 R1161.0 B206.9 (w1117.0) link-anchor markers(6): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T210.9 R1161.0 B362.9 (w1117.0) link-anchor markers(13): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T366.9 R1161.0 B442.9 (w1117.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T446.9 R1161.0 B598.9 (w1117.0) link-anchor markers(28): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ט}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{י}" class=link-anchor-31 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91:   overlay paragraph rect=L44.0 T602.9 R1161.0 B1210.9 (w1117.0) link-anchor markers(53): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{יא}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ט" class=link-anchor-4 scale=0.68 raised=yes, "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יב]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "[יג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] yd_91: on-screen paragraphs with link-anchor overlay markers=5
[SHOTS] yd_91: GAPS markers measured=88 asymmetric(>1px)=50 maxDiff=6.8px
[SHOTS] yd_91:   gap " מותרים (א)⟨nbsp⟩אלא [א" (א) gapBefore=10.2 gapAfter=6.6
[SHOTS] yd_91:   gap "(א)⟨nbsp⟩אלא [א]⟨nbsp⟩{א}⟨nbsp⟩[א" [א] gapBefore=10.2 gapAfter=5.6
[SHOTS] yd_91:   gap "אלא [א]⟨nbsp⟩{א}⟨nbsp⟩[א]⟨nbsp⟩שצ" {א} gapBefore=5.6 gapAfter=5.6
[SHOTS] yd_91:   gap "[א]⟨nbsp⟩{א}⟨nbsp⟩[א]⟨nbsp⟩שצריך " [א] gapBefore=5.6 gapAfter=5.7
[SHOTS] yd_91:   gap "]⟨nbsp⟩שצריך (א)⟨nbsp⟩להדיח " (א) gapBefore=10.2 gapAfter=5.7
[SHOTS] yd_91:   gap "(ב) ב⟨nbsp⟩(א)⟨nbsp⟩(א)⟨nbsp⟩כל" (א) gapBefore=5.2 gapAfter=5.6
[SHOTS] yd_91:   gap ") ב⟨nbsp⟩(א)⟨nbsp⟩(א)⟨nbsp⟩כל מיד" (א) gapBefore=5.6 gapAfter=6.5
[SHOTS] yd_91:   gap "חה כגון (ב)⟨nbsp⟩להניח " (ב) gapBefore=10.2 gapAfter=6.6
[SHOTS] yd_91:   gap "ור צונן (ב)⟨nbsp⟩אסור ל" (ב) gapBefore=10.2 gapAfter=6.5
[SHOTS] yd_91:   gap " לכתחלה (ב)⟨nbsp⟩דילמא " (ב) gapBefore=10.2 gapAfter=5.7
[SHOTS] yd_91:   gap "לא הדחה (ב)⟨nbsp⟩[ב]⟨nbsp⟩{א" (ב) gapBefore=12.4 gapAfter=5.6
[SHOTS] yd_91:   gap "דחה (ב)⟨nbsp⟩[ב]⟨nbsp⟩{א}⟨nbsp⟩וד" [ב] gapBefore=5.6 gapAfter=5.7
[SHOTS] yd_91:   gap "(ב)⟨nbsp⟩[ב]⟨nbsp⟩{א}⟨nbsp⟩ודוקא " {א} gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_91:   gap "הגה (ג)⟨nbsp⟩(ג)⟨nbsp⟩(ג)⟨nbsp⟩(ג" (ג) gapBefore=4.8 gapAfter=4.7
[SHOTS] yd_91:   gap "שר בלחם (ד)⟨nbsp⟩שאם יג" (ד) gapBefore=8.6 gapAfter=6.6
[SHOTS] yd_91:   gap " יגע בו [ג]⟨nbsp⟩אסור ל" [ג] gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_91:   gap "אכלו עם (ד)⟨nbsp⟩גבינה " (ד) gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_91:   gap " רותחין (ד)⟨nbsp⟩שנתערב" (ד) gapBefore=8.3 gapAfter=6.5
[SHOTS] yd_91:   gap "נן לתוך [ד]⟨nbsp⟩בשר רו" [ד] gapBefore=8.3 gapAfter=5.7
[SHOTS] yd_91:   gap "שר רותח [ה]⟨nbsp⟩{ז}⟨nbsp⟩(ה" [ה] gapBefore=8.3 gapAfter=5.6
[SHOTS] yd_91:   gap "ו)⟨nbsp⟩משום [ו]⟨nbsp⟩דתתאה " [ו] gapBefore=11.1 gapAfter=5.6
[SHOTS] yd_91:   gap "]⟨nbsp⟩דתתאה (ה)⟨nbsp⟩גבר ה⟨nbsp⟩" (ה) gapBefore=11.1 gapAfter=5.7
[SHOTS] yd_91:   gap "לב צונן (ו)⟨nbsp⟩(ו)⟨nbsp⟩[ה" (ו) gapBefore=11.1 gapAfter=5.7
[SHOTS] yd_91:   gap "אר הבשר [ו]⟨nbsp⟩מותר (" [ו] gapBefore=7.6 gapAfter=5.7
[SHOTS] after/yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_91 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_91 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] cm_1: activeCommentators(before)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט]
[SHOTS] cm_1: availableCommentators=33 matching=[אורים ותומים, אורים, אורים ותומים, תומים, באר הגולה על שולחן ערוך חושן משפט, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט, שפתי כהן על שולחן ערוך חושן משפט]
[SHOTS] cm_1: activeCommentators(now)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט] links loaded=5747
[SHOTS] cm_1: book="שולחן ערוך, חושן משפט" top line index=6 anchor=ReadingAnchor(6+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5747
[SHOTS] cm_1:   line 6 anchors=18
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="כ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @244
[SHOTS] cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @244
[SHOTS] cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @248
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ל" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @251
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @256
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @256
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @259
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="מ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @259
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @263
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @289
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @289
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @289
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @289
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @299
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @347
[SHOTS] cm_1:   line 7 anchors=15
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="נ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ס" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @19
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @69
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @69
[SHOTS] cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @69
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @69
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @90
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @90
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @97
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @144
[SHOTS] cm_1:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @189
[SHOTS] cm_1:   line 8 anchors=50
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ע" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @52
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @83
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @83
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @83
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @150
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="פ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @158
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @158
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @158
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @162
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @165
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @199
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="צ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @199
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @199
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @199
[SHOTS] cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @199
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @211
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @211
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @221
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @221
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @221
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @225
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @267
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @267
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @315
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @315
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @315
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @326
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @326
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @332
[SHOTS] cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @332
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @386
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @386
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @386
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @401
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @401
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @401
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
[SHOTS] cm_1:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @444
[SHOTS] cm_1:     אורים ותומים, תומים => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @444
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ק" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @490
[SHOTS] cm_1:   line 9 anchors=12
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ר" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @11
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @47
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @47
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @47
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @47
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(כג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @51
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @62
[SHOTS] cm_1:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{לח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @66
[SHOTS] cm_1:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @92
[SHOTS] cm_1:   line 10 anchors=0
[SHOTS] cm_1:   line 11 anchors=0
[SHOTS] cm_1:   line 12 anchors=71
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @0
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @0
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @0
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @0
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @7
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @13
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @39
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @39
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @39
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @39
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @82
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @82
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @87
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @91
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @105
[SHOTS] cm_1:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @105
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @122
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @122
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @122
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @138
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @138
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @138
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @138
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @149
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @161
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @161
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @161
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @161
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @183
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @183
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @195
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @195
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @255
[SHOTS] cm_1:     משנה תורה, הלכות סנהדרין והעונשין המסורין להם => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @255
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @281
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @281
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @306
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @306
[SHOTS] cm_1:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @312
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @322
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @335
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @335
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @335
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @335
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @357
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @357
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @399
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @431
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @431
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @441
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @525
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @545
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @550
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @593
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @598
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @598
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @598
[SHOTS] cm_1:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @662
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @687
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @707
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @707
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @764
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
[SHOTS] cm_1:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @807
[SHOTS] cm_1:     אורים ותומים, אורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @807
[SHOTS] cm_1:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @910
[SHOTS] cm_1:     באר היטב חשן משפט => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @954
[SHOTS] cm_1:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @971
[SHOTS] cm_1:   line 13 anchors=0
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T13.0 R1161.0 B127.0 (w1117.0) link-anchor markers(21): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T131.0 R1161.0 B283.0 (w1117.0) link-anchor markers(18): ["כ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "ל" class=link-anchor-4 scale=0.68 raised=yes, "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "מ" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{ג}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "•" class=link-anchor-4 scale=0.5666666666666668 raised=yes]
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T287.0 R1161.0 B363.0 (w1117.0) link-anchor markers(14): ["נ" class=link-anchor-4 scale=0.68 raised=yes, "(כ)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-17 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ס" class=link-anchor-4 scale=0.68 raised=yes, "(כא)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T367.0 R1161.0 B557.0 (w1117.0) link-anchor markers(50): ["ע" class=link-anchor-4 scale=0.68 raised=yes, "(כב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "[יב]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "פ" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(כג)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-17 scale=0.88 raised=no(baseline), "צ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(כד)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ח}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(יט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יט)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(כ)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(כ)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כה)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[טז]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "ק" class=link-anchor-4 scale=0.4722222222222223 raised=yes]
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T561.0 R1161.0 B637.0 (w1117.0) link-anchor markers(10): ["ר" class=link-anchor-4 scale=0.68 raised=yes, "(כו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(כב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(כב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(כג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[יז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(כג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(כ)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] cm_1:   overlay paragraph rect=L44.0 T743.0 R1161.0 B1123.0 (w1117.0) link-anchor markers(70): ["(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ד" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(ד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-17 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "ו" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-27 scale=0.5277777777777779 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.5277777777777779 raised=no(baseline), "ח" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "(ו)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "ט" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יב)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] cm_1: on-screen paragraphs with link-anchor overlay markers=6
[SHOTS] cm_1: GAPS markers measured=147 asymmetric(>1px)=61 maxDiff=10.9px
[SHOTS] cm_1:   gap "ים בא"י (י)⟨nbsp⟩(ה)⟨nbsp⟩נז" (י) gapBefore=16.0 gapAfter=6.5
[SHOTS] cm_1:   gap "א"י (י)⟨nbsp⟩(ה)⟨nbsp⟩נזק צע" (ה) gapBefore=6.5 gapAfter=6.6
[SHOTS] cm_1:   gap "נזק צער [ז]⟨nbsp⟩(י)⟨nbsp⟩(י" [ז] gapBefore=16.0 gapAfter=5.6
[SHOTS] cm_1:   gap "צער [ז]⟨nbsp⟩(י)⟨nbsp⟩(יא)⟨nbsp⟩[" (י) gapBefore=5.6 gapAfter=5.7
[SHOTS] cm_1:   gap "[ז]⟨nbsp⟩(י)⟨nbsp⟩(יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו" (יא) gapBefore=5.7 gapAfter=5.6
[SHOTS] cm_1:   gap "י)⟨nbsp⟩(יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו)⟨nbsp⟩ופ" [ו] gapBefore=5.6 gapAfter=5.7
[SHOTS] cm_1:   gap "יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו)⟨nbsp⟩ופגם (" (ו) gapBefore=5.7 gapAfter=6.6
[SHOTS] cm_1:   gap "ו)⟨nbsp⟩ופגם (יב)⟨nbsp⟩ובושת " (יב) gapBefore=16.0 gapAfter=5.6
[SHOTS] cm_1:   gap ")⟨nbsp⟩ובושת (יג)⟨nbsp⟩וכופר " (יג) gapBefore=16.0 gapAfter=5.6
[SHOTS] cm_1:   gap "ר {א}⟨nbsp⟩י⟨nbsp⟩(יד)⟨nbsp⟩(יא)⟨nbsp⟩(" (יד) gapBefore=5.2 gapAfter=5.6
[SHOTS] cm_1:   gap "⟨nbsp⟩י⟨nbsp⟩(יד)⟨nbsp⟩(יא)⟨nbsp⟩(ז)⟨nbsp⟩אב" (יא) gapBefore=5.6 gapAfter=6.5
[SHOTS] cm_1:   gap "ד)⟨nbsp⟩(יא)⟨nbsp⟩(ז)⟨nbsp⟩אבל שב" (ז) gapBefore=6.5 gapAfter=6.6
[SHOTS] cm_1:   gap " וריפוי (יא)⟨nbsp⟩מגבין:" (יא) gapBefore=8.7 gapAfter=5.7
[SHOTS] cm_1:   gap "ין: הגה (טו)⟨nbsp⟩וי"א ש" (טו) gapBefore=8.7 gapAfter=5.6
[SHOTS] cm_1:   gap " הרא"ש) (יב)⟨nbsp⟩ולא רא" (יב) gapBefore=8.7 gapAfter=6.5
[SHOTS] cm_1:   gap "ן החובל [ח]⟨nbsp⟩(יב)⟨nbsp⟩[" [ח] gapBefore=8.0 gapAfter=5.6
[SHOTS] cm_1:   gap "ין בא"י (יז)⟨nbsp⟩[ב]⟨nbsp⟩וכ" (יז) gapBefore=9.9 gapAfter=5.6
[SHOTS] cm_1:   gap "[ב]⟨nbsp⟩וכן {ב}⟨nbsp⟩מי ל⟨nbsp⟩ש" {ב} gapBefore=9.9 gapAfter=5.6
[SHOTS] cm_1:   gap " ל⟨nbsp⟩שגנב (יח)⟨nbsp⟩[ח]⟨nbsp⟩או" (יח) gapBefore=9.9 gapAfter=5.6
[SHOTS] cm_1:   gap "⟨nbsp⟩[ח]⟨nbsp⟩או [ט]⟨nbsp⟩מ⟨nbsp⟩גזל " [ט] gapBefore=9.9 gapAfter=5.6
[SHOTS] cm_1:   gap "]⟨nbsp⟩מ⟨nbsp⟩גזל (ח)⟨nbsp⟩מגבין " (ח) gapBefore=9.9 gapAfter=6.6
[SHOTS] cm_1:   gap "בד: הגה (יט)⟨nbsp⟩(יד)⟨nbsp⟩{" (יט) gapBefore=9.9 gapAfter=4.7
[SHOTS] cm_1:   gap ""י: הגה (כא)⟨nbsp⟩(טו)⟨nbsp⟩[" (כא) gapBefore=7.6 gapAfter=4.7
[SHOTS] cm_1:   gap "דות שקר [י]⟨nbsp⟩(טז)⟨nbsp⟩ו" [י] gapBefore=7.6 gapAfter=4.7
[SHOTS] after/cm_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot cm_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready cm_1 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] tur_oc_1: activeCommentators(before)=[בית יוסף, ב"ח, פרישה, דרישה]
[SHOTS] tur_oc_1: availableCommentators=8 matching=[ב"ח, בית יוסף, דרישה, דרכי משה, פרישה]
[SHOTS] tur_oc_1: activeCommentators(now)=[בית יוסף, ב"ח, פרישה, דרישה, דרכי משה] links loaded=3153
[SHOTS] tur_oc_1: book="טור" top line index=13 anchor=ReadingAnchor(13+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3153
[SHOTS] tur_oc_1:   line 13 anchors=64
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @82
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @118
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @134
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @280
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @302
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @302
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @377
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @381
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @464
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @464
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @590
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @636
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @636
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @746
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @804
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @804
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @809
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @828
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @888
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @888
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @913
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @913
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @931
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @931
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @931
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @935
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1065
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1309
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1317
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1317
[SHOTS] tur_oc_1:     דרכי משה => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1349
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1498
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1553
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1695
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1703
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1703
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1967
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2042
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2050
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2050
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2050
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2071
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2081
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2087
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2094
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2094
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2149
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2157
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2157
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2230
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2258
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2337
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2337
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2372
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2372
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{יב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @2372
[SHOTS] tur_oc_1:     דרכי משה => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @2388
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{ח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @2418
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @2577
[SHOTS] tur_oc_1:   line 14 anchors=0
[SHOTS] tur_oc_1:   line 15 anchors=27
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @21
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @29
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @119
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @178
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @186
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @186
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @283
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @291
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @367
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @414
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @422
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @422
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @518
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @529
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @679
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @687
[SHOTS] tur_oc_1:     משנה קידושין => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @717
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @772
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @796
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @796
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @796
[SHOTS] tur_oc_1:     דרכי משה => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @802
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @881
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @881
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @941
[SHOTS] tur_oc_1:   line 16 anchors=0
[SHOTS] tur_oc_1:   line 17 anchors=58
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @19
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @34
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @164
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @192
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @215
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @223
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @223
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @250
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @258
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @258
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @258
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @291
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @325
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @333
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @333
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @333
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @377
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @412
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @412
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @412
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @500
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @508
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @508
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @584
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @601
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @609
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @609
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @641
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @649
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @649
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @675
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @684
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @684
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @684
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @709
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @727
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @752
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @761
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @798
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @807
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @939
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @948
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @954
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @976
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @988
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1004
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[יט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1013
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1013
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1030
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1039
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[כ]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1039
[SHOTS] tur_oc_1:   line 18 anchors=0
[SHOTS] tur_oc_1:   line 19 anchors=15
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @2
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @10
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @16
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @28
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @65
[SHOTS] tur_oc_1:     ב"ח => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @73
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @73
[SHOTS] tur_oc_1:     דרישה => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @73
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @220
[SHOTS] tur_oc_1:     שולחן ערוך, אורח חיים => class=link-anchor-3 text="[כב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @273
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @282
[SHOTS] tur_oc_1:     פרישה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @282
[SHOTS] tur_oc_1:     בית יוסף => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @331
[SHOTS] tur_oc_1:   line 20 anchors=0
[SHOTS] tur_oc_1:   overlay paragraph rect=L44.0 T130.9 R1161.0 B1156.9 (w1117.0) link-anchor markers(58): ["[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ט}" class=link-anchor-30 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[טז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-30 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.76 raised=no(baseline), "{יא}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ח}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.76 raised=no(baseline)]
[SHOTS] tur_oc_1: on-screen paragraphs with link-anchor overlay markers=1
[SHOTS] tur_oc_1: GAPS markers measured=54 asymmetric(>1px)=36 maxDiff=8.3px
[SHOTS] tur_oc_1:   gap "[א]⟨nbsp⟩{א}⟨nbsp⟩יהודה " {א} gapBefore=5.7 gapAfter=5.7
[SHOTS] tur_oc_1:   gap " שבשמים {א}⟨nbsp⟩פרט (א" {א} gapBefore=10.0 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "{א}⟨nbsp⟩פרט (א)⟨nbsp⟩ארבעה " (א) gapBefore=10.0 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "א יתברך [ג]⟨nbsp⟩והתחיל" [ג] gapBefore=10.9 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "עז כנמר (ב)⟨nbsp⟩לפי שה" (ב) gapBefore=10.9 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "מלעיגין (ג)⟨nbsp⟩ואל תמ" (ג) gapBefore=10.7 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "צוה {ב}⟨nbsp⟩(ד)⟨nbsp⟩וכן א"" (ד) gapBefore=5.7 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "בשר ודם (ה)⟨nbsp⟩וכן {ב" (ה) gapBefore=10.3 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "(ה)⟨nbsp⟩וכן {ב}⟨nbsp⟩הוא או" {ב} gapBefore=10.3 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "א יתברך [ד]⟨nbsp⟩{ג}⟨nbsp⟩על" [ד] gapBefore=9.6 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ברך [ד]⟨nbsp⟩{ג}⟨nbsp⟩על כן " {ג} gapBefore=5.7 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ן העו"ג [ה]⟨nbsp⟩היה מח" [ה] gapBefore=9.4 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ים עליו {ד}⟨nbsp⟩(ו)⟨nbsp⟩וא" {ד} gapBefore=8.4 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ליו {ד}⟨nbsp⟩(ו)⟨nbsp⟩ואמר [" (ו) gapBefore=5.7 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "ו)⟨nbsp⟩ואמר [ו]⟨nbsp⟩קל כנש" [ו] gapBefore=8.4 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "אות ברע [ז]⟨nbsp⟩כי היא" [ז] gapBefore=8.7 gapAfter=5.7
[SHOTS] tur_oc_1:   gap " גומרין [ח]⟨nbsp⟩{ג}⟨nbsp⟩וא" [ח] gapBefore=8.7 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ג}⟨nbsp⟩ואמר (ז)⟨nbsp⟩גבור כ" (ז) gapBefore=8.7 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "נגד הלב [ט]⟨nbsp⟩כי הגב" [ט] gapBefore=14.1 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "בעבודתו [י]⟨nbsp⟩{ד}⟨nbsp⟩וא" [י] gapBefore=14.1 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "ב ירוצו (ט)⟨nbsp⟩[יא]⟨nbsp⟩{" (ט) gapBefore=8.2 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "{ו}⟨nbsp⟩וכן {ה}⟨nbsp⟩דוד המ" {ה} gapBefore=8.2 gapAfter=5.6
[SHOTS] tur_oc_1:   gap "אות שוא {ז}⟨nbsp⟩והזכיר" {ז} gapBefore=11.2 gapAfter=5.7
[SHOTS] tur_oc_1:   gap "סעיף א] [יב]⟨nbsp⟩{ח}⟨nbsp⟩לכ" [יב] gapBefore=10.2 gapAfter=5.7
[SHOTS] after/tur_oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot tur_oc_1 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready tur_oc_1 window=1280x800 view=1280x800 dpr=1.0
[SHOTS] dark=true
[SHOTS] oc_1_dark: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
[SHOTS] oc_1_dark: availableCommentators=31 matching=[אשל אברהם על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים]
[SHOTS] oc_1_dark: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, אשל אברהם על שולחן ערוך אורח חיים, באר היטב אורח חיים, חק יעקב על שולחן ערוך אורח חיים, משנה ברורה, עטרת זקנים על שולחן ערוך אורח חיים, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2965
[SHOTS] oc_1_dark: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2965
[SHOTS] oc_1_dark:   line 4 anchors=26
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @10
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @10
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @27
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @40
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @40
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @40
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @55
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @55
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @55
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @89
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @162
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @589
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @589
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @602
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @602
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @602
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @628
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @678
[SHOTS] oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @678
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @701
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @701
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @701
[SHOTS] oc_1_dark:   line 5 anchors=6
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @95
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @95
[SHOTS] oc_1_dark:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @107
[SHOTS] oc_1_dark:   line 6 anchors=7
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{ט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @22
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{י}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @22
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @41
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יא}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @41
[SHOTS] oc_1_dark:   line 7 anchors=6
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @8
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @20
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @20
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יב}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @34
[SHOTS] oc_1_dark:   line 8 anchors=19
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @13
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @13
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @13
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @16
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @30
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @49
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @60
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @60
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @60
[SHOTS] oc_1_dark:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @67
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{טו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @67
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @83
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @139
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @139
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{טז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @139
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @139
[SHOTS] oc_1_dark:   line 9 anchors=5
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @27
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @31
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @31
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @31
[SHOTS] oc_1_dark:   line 10 anchors=7
[SHOTS] oc_1_dark:     עטרת זקנים על שולחן ערוך אורח חיים => class=link-anchor-30 text="{◆}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     מגן אברהם => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @28
[SHOTS] oc_1_dark:     אשל אברהם על שולחן ערוך אורח חיים => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @101
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @106
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @110
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @115
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @115
[SHOTS] oc_1_dark:   line 11 anchors=6
[SHOTS] oc_1_dark:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{יט}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @9
[SHOTS] oc_1_dark:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @20
[SHOTS] oc_1_dark:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @23
[SHOTS] oc_1_dark:     משנה ברורה => class=link-anchor-16 text="{כ}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=Mekorot) @23
[SHOTS] oc_1_dark:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @23
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T130.9 R1161.0 B396.9 (w1117.0) link-anchor markers(26): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-16 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ג}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ה}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ו}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ח}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T400.9 R1161.0 B476.9 (w1117.0) link-anchor markers(6): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T480.9 R1161.0 B519.0 (w1117.0) link-anchor markers(7): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "{ט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{י}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יא}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T523.0 R1161.0 B561.0 (w1117.0) link-anchor markers(6): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "(ג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{יב}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T565.0 R1161.0 B641.0 (w1117.0) link-anchor markers(19): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{יג}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{יד}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{טו}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{טז}" class=link-anchor-16 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T645.0 R1161.0 B683.0 (w1117.0) link-anchor markers(5): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{יז}" class=link-anchor-16 scale=0.88 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T687.0 R1161.0 B763.0 (w1117.0) link-anchor markers(7): ["{◆}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "{יח}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1_dark:   overlay paragraph rect=L44.0 T767.0 R1161.0 B805.0 (w1117.0) link-anchor markers(6): ["י" class=link-anchor-4 scale=0.68 raised=yes, "{יט}" class=link-anchor-16 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{כ}" class=link-anchor-16 scale=0.88 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] oc_1_dark: on-screen paragraphs with link-anchor overlay markers=8
[SHOTS] oc_1_dark: GAPS markers measured=63 asymmetric(>1px)=36 maxDiff=5.0px
[SHOTS] oc_1_dark:   gap "(א) א⟨nbsp⟩(א)⟨nbsp⟩יתגבר " (א) gapBefore=5.2 gapAfter=6.5
[SHOTS] oc_1_dark:   gap ")⟨nbsp⟩יתגבר (א)⟨nbsp⟩[א]⟨nbsp⟩כא" (א) gapBefore=7.9 gapAfter=5.7
[SHOTS] oc_1_dark:   gap "גבר (א)⟨nbsp⟩[א]⟨nbsp⟩כארי ל" [א] gapBefore=5.7 gapAfter=5.7
[SHOTS] oc_1_dark:   gap "ד בבוקר {א}⟨nbsp⟩לעבודת" {א} gapBefore=7.9 gapAfter=6.6
[SHOTS] oc_1_dark:   gap "בוראו ב⟨nbsp⟩(ב)⟨nbsp⟩(א)⟨nbsp⟩שי" (ב) gapBefore=5.2 gapAfter=6.5
[SHOTS] oc_1_dark:   gap "ו ב⟨nbsp⟩(ב)⟨nbsp⟩(א)⟨nbsp⟩שיהא ה" (א) gapBefore=6.5 gapAfter=6.6
[SHOTS] oc_1_dark:   gap "א מעורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב" (ב) gapBefore=7.9 gapAfter=5.7
[SHOTS] oc_1_dark:   gap "ורר (ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב]⟨nbsp⟩הש" {ב} gapBefore=5.7 gapAfter=6.6
[SHOTS] oc_1_dark:   gap "(ב)⟨nbsp⟩{ב}⟨nbsp⟩[ב]⟨nbsp⟩השחר: " [ב] gapBefore=6.6 gapAfter=5.7
[SHOTS] oc_1_dark:   gap "ר). הגה (ג)⟨nbsp⟩[ג]⟨nbsp⟩שו" (ג) gapBefore=8.0 gapAfter=4.8
[SHOTS] oc_1_dark:   gap "הגה (ג)⟨nbsp⟩[ג]⟨nbsp⟩שויתי " [ג] gapBefore=4.8 gapAfter=4.8
[SHOTS] oc_1_dark:   gap "ובמעלות {ד}⟨nbsp⟩הצדיקי" {ד} gapBefore=8.0 gapAfter=5.5
[SHOTS] oc_1_dark:   gap " יתבייש (ב)⟨nbsp⟩{ה}⟨nbsp⟩מפ" (ב) gapBefore=10.5 gapAfter=5.5
[SHOTS] oc_1_dark:   gap "ייש (ב)⟨nbsp⟩{ה}⟨nbsp⟩מפני ב" {ה} gapBefore=5.5 gapAfter=5.5
[SHOTS] oc_1_dark:   gap "דת הש"י {ז}⟨nbsp⟩גם בהצ" {ז} gapBefore=9.2 gapAfter=5.5
[SHOTS] oc_1_dark:   gap "וא שוכב (ג)⟨nbsp⟩{◆}⟨nbsp⟩ומ" (ג) gapBefore=9.2 gapAfter=5.5
[SHOTS] oc_1_dark:   gap "תו יקום (ה)⟨nbsp⟩{ח}⟨nbsp⟩[ה" (ה) gapBefore=9.2 gapAfter=4.8
[SHOTS] oc_1_dark:   gap "(ב) ג⟨nbsp⟩(ד)⟨nbsp⟩{◆}⟨nbsp⟩המ" (ד) gapBefore=5.2 gapAfter=6.6
[SHOTS] oc_1_dark:   gap "ף הלילה [א]⟨nbsp⟩שהתפלה" [א] gapBefore=8.0 gapAfter=5.6
[SHOTS] oc_1_dark:   gap "(ג) ד⟨nbsp⟩{ט}⟨nbsp⟩{◆}⟨nbsp⟩רא" {ט} gapBefore=5.2 gapAfter=6.6
[SHOTS] oc_1_dark:   gap "רא שמים (ז)⟨nbsp⟩{י}⟨nbsp⟩שי" (ז) gapBefore=8.0 gapAfter=5.7
[SHOTS] oc_1_dark:   gap "דואג על (ה)⟨nbsp⟩{יא}⟨nbsp⟩ח" (ה) gapBefore=8.0 gapAfter=6.6
[SHOTS] oc_1_dark:   gap "(ד) ה⟨nbsp⟩(ג)⟨nbsp⟩טוב (ו" (ג) gapBefore=5.2 gapAfter=6.5
[SHOTS] oc_1_dark:   gap "(ג)⟨nbsp⟩טוב (ו)⟨nbsp⟩מעט תח" (ו) gapBefore=8.0 gapAfter=6.6
[SHOTS] after/oc_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot oc_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready oc_1_dark window=1280x800 view=1280x800 dpr=1.0
[SHOTS] yd_91_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה]
[SHOTS] yd_91_dark: availableCommentators=27 matching=[באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, טורי זהב על שולחן ערוך יורה דעה, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה, שפתי כהן על שולחן ערוך יורה דעה]
[SHOTS] yd_91_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך יורה דעה, טורי זהב על שולחן ערוך יורה דעה, באר הגולה על שולחן ערוך יורה דעה, באר היטב יורה דעה, ביאור הגר"א על שולחן ערוך יורה דעה, חוות דעת ביאורים, חוות דעת חדושים, כרתי על שולחן ערוך יורה דעה, נקודות הכסף על שולחן ערוך יורה דעה, פלתי על שולחן ערוך יורה דעה] links loaded=8738
[SHOTS] yd_91_dark: book="שולחן ערוך, יורה דעה" top line index=858 anchor=ReadingAnchor(858+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=8738
[SHOTS] yd_91_dark:   line 858 anchors=6
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @35
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @39
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @39
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @39
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @45
[SHOTS] yd_91_dark:   line 859 anchors=13
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @27
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @67
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @99
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @99
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @99
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @191
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @191
[SHOTS] yd_91_dark:   line 860 anchors=4
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @32
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @43
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @57
[SHOTS] yd_91_dark:   line 861 anchors=28
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @20
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @78
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @87
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @87
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @87
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @87
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @96
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @101
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @107
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @111
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @172
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{ט}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @182
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @192
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @197
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @197
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @197
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @197
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @197
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{י}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @244
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @249
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @272
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @272
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @315
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @348
[SHOTS] yd_91_dark:   line 862 anchors=54
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @36
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @36
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @43
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @68
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @68
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @68
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @68
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @68
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @138
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @138
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{יא}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @227
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @227
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @227
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @227
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @337
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @455
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @508
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @513
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @622
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @622
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @736
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @736
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @736
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @736
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @756
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @835
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ו}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @835
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @873
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @878
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @902
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @968
[SHOTS] yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @1030
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1084
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1111
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1111
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1120
[SHOTS] yd_91_dark:     פלתי על שולחן ערוך יורה דעה => class=link-anchor-30 text="{ז}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=Mekorot) @1142
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1175
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1175
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1269
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @1273
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1284
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @1319
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1518
[SHOTS] yd_91_dark:     כרתי על שולחן ערוך יורה דעה => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @1578
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @1618
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @1702
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @1724
[SHOTS] yd_91_dark:   line 863 anchors=7
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @70
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @79
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @155
[SHOTS] yd_91_dark:     שולחן ערוך, יורה דעה => class=link-anchor-28 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=true font=Mekorot) @162
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @172
[SHOTS] yd_91_dark:   line 864 anchors=17
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @73
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @73
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @113
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @118
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @118
[SHOTS] yd_91_dark:     חוות דעת ביאורים => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @166
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @208
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @213
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
[SHOTS] yd_91_dark:     טורי זהב על שולחן ערוך יורה דעה => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @269
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @269
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @274
[SHOTS] yd_91_dark:     חוות דעת חדושים => class=link-anchor-31 text="{כב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @291
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @296
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @353
[SHOTS] yd_91_dark:   line 865 anchors=4
[SHOTS] yd_91_dark:     באר הגולה על שולחן ערוך יורה דעה => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     ביאור הגר"א על שולחן ערוך יורה דעה => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] yd_91_dark:     שפתי כהן על שולחן ערוך יורה דעה => class=link-anchor-0 text="(כז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] yd_91_dark:     באר היטב יורה דעה => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T130.9 R1161.0 B206.9 (w1117.0) link-anchor markers(6): ["א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T210.9 R1161.0 B362.9 (w1117.0) link-anchor markers(13): ["ב" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T366.9 R1161.0 B442.9 (w1117.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T446.9 R1161.0 B598.9 (w1117.0) link-anchor markers(28): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-27 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-31 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ט}" class=link-anchor-31 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{י}" class=link-anchor-31 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.5277777777777779 raised=no(baseline), "(ז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
[SHOTS] yd_91_dark:   overlay paragraph rect=L44.0 T602.9 R1161.0 B1210.9 (w1117.0) link-anchor markers(53): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "{ג}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ז)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{יא}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{ד}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "(ח)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.76 raised=no(baseline), "ח" class=link-anchor-4 scale=0.68 raised=yes, "(יב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ט" class=link-anchor-4 scale=0.68 raised=yes, "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "{ו}" class=link-anchor-30 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יד)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ז}" class=link-anchor-30 scale=0.6333333333333334 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יב]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "יא" class=link-anchor-4 scale=0.68 raised=yes, "[יג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] yd_91_dark: on-screen paragraphs with link-anchor overlay markers=5
[SHOTS] yd_91_dark: GAPS markers measured=88 asymmetric(>1px)=50 maxDiff=6.8px
[SHOTS] yd_91_dark:   gap " מותרים (א)⟨nbsp⟩אלא [א" (א) gapBefore=10.2 gapAfter=6.6
[SHOTS] yd_91_dark:   gap "(א)⟨nbsp⟩אלא [א]⟨nbsp⟩{א}⟨nbsp⟩[א" [א] gapBefore=10.2 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "אלא [א]⟨nbsp⟩{א}⟨nbsp⟩[א]⟨nbsp⟩שצ" {א} gapBefore=5.6 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "[א]⟨nbsp⟩{א}⟨nbsp⟩[א]⟨nbsp⟩שצריך " [א] gapBefore=5.6 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "]⟨nbsp⟩שצריך (א)⟨nbsp⟩להדיח " (א) gapBefore=10.2 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "(ב) ב⟨nbsp⟩(א)⟨nbsp⟩(א)⟨nbsp⟩כל" (א) gapBefore=5.2 gapAfter=5.6
[SHOTS] yd_91_dark:   gap ") ב⟨nbsp⟩(א)⟨nbsp⟩(א)⟨nbsp⟩כל מיד" (א) gapBefore=5.6 gapAfter=6.5
[SHOTS] yd_91_dark:   gap "חה כגון (ב)⟨nbsp⟩להניח " (ב) gapBefore=10.2 gapAfter=6.6
[SHOTS] yd_91_dark:   gap "ור צונן (ב)⟨nbsp⟩אסור ל" (ב) gapBefore=10.2 gapAfter=6.5
[SHOTS] yd_91_dark:   gap " לכתחלה (ב)⟨nbsp⟩דילמא " (ב) gapBefore=10.2 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "לא הדחה (ב)⟨nbsp⟩[ב]⟨nbsp⟩{א" (ב) gapBefore=12.4 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "דחה (ב)⟨nbsp⟩[ב]⟨nbsp⟩{א}⟨nbsp⟩וד" [ב] gapBefore=5.6 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "(ב)⟨nbsp⟩[ב]⟨nbsp⟩{א}⟨nbsp⟩ודוקא " {א} gapBefore=5.7 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "הגה (ג)⟨nbsp⟩(ג)⟨nbsp⟩(ג)⟨nbsp⟩(ג" (ג) gapBefore=4.8 gapAfter=4.7
[SHOTS] yd_91_dark:   gap "שר בלחם (ד)⟨nbsp⟩שאם יג" (ד) gapBefore=8.6 gapAfter=6.6
[SHOTS] yd_91_dark:   gap " יגע בו [ג]⟨nbsp⟩אסור ל" [ג] gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "אכלו עם (ד)⟨nbsp⟩גבינה " (ד) gapBefore=8.6 gapAfter=5.7
[SHOTS] yd_91_dark:   gap " רותחין (ד)⟨nbsp⟩שנתערב" (ד) gapBefore=8.3 gapAfter=6.5
[SHOTS] yd_91_dark:   gap "נן לתוך [ד]⟨nbsp⟩בשר רו" [ד] gapBefore=8.3 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "שר רותח [ה]⟨nbsp⟩{ז}⟨nbsp⟩(ה" [ה] gapBefore=8.3 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "ו)⟨nbsp⟩משום [ו]⟨nbsp⟩דתתאה " [ו] gapBefore=11.1 gapAfter=5.6
[SHOTS] yd_91_dark:   gap "]⟨nbsp⟩דתתאה (ה)⟨nbsp⟩גבר ה⟨nbsp⟩" (ה) gapBefore=11.1 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "לב צונן (ו)⟨nbsp⟩(ו)⟨nbsp⟩[ה" (ו) gapBefore=11.1 gapAfter=5.7
[SHOTS] yd_91_dark:   gap "אר הבשר [ו]⟨nbsp⟩מותר (" [ו] gapBefore=7.6 gapAfter=5.7
[SHOTS] after/yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot yd_91_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready yd_91_dark window=1280x800 view=1280x800 dpr=1.0
[SHOTS] cm_1_dark: activeCommentators(before)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט]
[SHOTS] cm_1_dark: availableCommentators=33 matching=[אורים ותומים, אורים, אורים ותומים, תומים, באר הגולה על שולחן ערוך חושן משפט, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט, שפתי כהן על שולחן ערוך חושן משפט]
[SHOTS] cm_1_dark: activeCommentators(now)=[שפתי כהן על שולחן ערוך חושן משפט, מאירת עיניים על שולחן ערוך חושן משפט, באר הגולה על שולחן ערוך חושן משפט, אורים ותומים, אורים, אורים ותומים, תומים, באר היטב חשן משפט, ביאור הגר"א על שולחן ערוך חושן משפט, נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט, נתיבות המשפט, חידושים על שולחן ערוך חושן משפט, קצות החושן על שולחן ערוך חושן משפט] links loaded=5747
[SHOTS] cm_1_dark: book="שולחן ערוך, חושן משפט" top line index=6 anchor=ReadingAnchor(6+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=5747
[SHOTS] cm_1_dark:   line 6 anchors=18
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="כ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @244
[SHOTS] cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @244
[SHOTS] cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @248
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ל" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @251
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @256
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @256
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @259
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="מ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @259
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @263
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @289
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @289
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ג}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @289
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @289
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @299
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @347
[SHOTS] cm_1_dark:   line 7 anchors=15
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="נ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ד}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ס" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @19
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @69
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @69
[SHOTS] cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @69
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @69
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @90
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @90
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @97
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @144
[SHOTS] cm_1_dark:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{ב}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @189
[SHOTS] cm_1_dark:   line 8 anchors=50
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ע" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @52
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @83
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @83
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @83
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(טו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @97
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="•" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @150
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ג}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="פ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @158
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @158
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ה}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @158
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @158
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @162
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(טז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @165
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ו}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @199
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="צ" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @199
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @199
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @199
[SHOTS] cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @199
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @211
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @211
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ז}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @221
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @221
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @221
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @225
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @267
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[יג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @267
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @315
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @315
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{ח}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @315
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @326
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @326
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(יט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @332
[SHOTS] cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ד}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @332
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @386
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @386
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כ)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @386
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @386
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @401
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(כא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @401
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @401
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[טז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
[SHOTS] cm_1_dark:     נתיבות המשפט, ביאורים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @401
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @444
[SHOTS] cm_1_dark:     אורים ותומים, תומים => class=link-anchor-31 text="{ה}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @444
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ק" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @490
[SHOTS] cm_1_dark:   line 9 anchors=12
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ר" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @4
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(כו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(כב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @4
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @11
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @47
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(כג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @47
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[יז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @47
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @47
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(כג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @51
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @62
[SHOTS] cm_1_dark:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{לח}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @66
[SHOTS] cm_1_dark:     שולחן ערוך, חושן משפט => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @92
[SHOTS] cm_1_dark:   line 10 anchors=0
[SHOTS] cm_1_dark:   line 11 anchors=0
[SHOTS] cm_1_dark:   line 12 anchors=71
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @0
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @0
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @0
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @0
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @7
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @13
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @39
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @39
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @39
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[א]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @39
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @39
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @82
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @82
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @87
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @91
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @96
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @105
[SHOTS] cm_1_dark:     קצות החושן על שולחן ערוך חושן משפט => class=link-anchor-17 text="{א}" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter={x} bold=false font=FrankRuhlCLM) @105
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @122
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @122
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @122
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @138
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @138
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @138
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @138
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @149
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @161
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @161
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @161
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @161
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ח)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @183
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @183
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @195
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @195
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @255
[SHOTS] cm_1_dark:     משנה תורה, הלכות סנהדרין והעונשין המסורין להם => class=link-anchor-32 text="{א}" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter={x} bold=true font=Mekorot) @255
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @281
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @281
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @306
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @306
[SHOTS] cm_1_dark:     באר הגולה על שולחן ערוך חושן משפט => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.69 raised=true delimiter=x bold=false font=Mekorot) @312
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ח)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @322
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @335
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(ט)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @335
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @335
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @335
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(י)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @357
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(ט)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @357
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @399
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @431
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @431
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יא)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @441
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יב)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @525
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @545
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @550
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @593
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יג)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @598
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ז]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @598
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @598
[SHOTS] cm_1_dark:     שפתי כהן על שולחן ערוך חושן משפט => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=Mekorot) @662
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(יד)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @687
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @707
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @707
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(י)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @764
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טו)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @807
[SHOTS] cm_1_dark:     נתיבות המשפט, חידושים על שולחן ערוך חושן משפט => class=link-anchor-3 text="[ט]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=Mekorot) @807
[SHOTS] cm_1_dark:     אורים ותומים, אורים => class=link-anchor-27 text="[י]" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=[x] bold=false font=FrankRuhlCLM) @807
[SHOTS] cm_1_dark:     מאירת עיניים על שולחן ערוך חושן משפט => class=link-anchor-10 text="(טז)" (tier=primary scale=0.88 opacity=0.95 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @910
[SHOTS] cm_1_dark:     באר היטב חשן משפט => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=Mekorot) @954
[SHOTS] cm_1_dark:     ביאור הגר"א על שולחן ערוך חושן משפט => class=link-anchor-24 text="(יא)" (tier=secondary scale=0.76 opacity=0.8 raised=false delimiter=(x) bold=false font=FrankRuhlCLM) @971
[SHOTS] cm_1_dark:   line 13 anchors=0
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T13.0 R1161.0 B127.0 (w1117.0) link-anchor markers(21): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "(י)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-31 scale=0.76 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(יד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T131.0 R1161.0 B283.0 (w1117.0) link-anchor markers(18): ["כ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(יז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ב}" class=link-anchor-31 scale=0.76 raised=no(baseline), "ל" class=link-anchor-4 scale=0.68 raised=yes, "(יח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.76 raised=no(baseline), "מ" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "{ג}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "•" class=link-anchor-4 scale=0.5666666666666668 raised=yes]
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T287.0 R1161.0 B363.0 (w1117.0) link-anchor markers(14): ["נ" class=link-anchor-4 scale=0.68 raised=yes, "(כ)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{ד}" class=link-anchor-17 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ס" class=link-anchor-4 scale=0.68 raised=yes, "(כא)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T367.0 R1161.0 B557.0 (w1117.0) link-anchor markers(50): ["ע" class=link-anchor-4 scale=0.68 raised=yes, "(כב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(יג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[יא]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "•" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "[יב]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "{ג}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "פ" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(כג)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(טו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(טז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "{ו}" class=link-anchor-17 scale=0.88 raised=no(baseline), "צ" class=link-anchor-4 scale=0.68 raised=yes, "(טז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(יח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "{ז}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(יז)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(כד)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[יג]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "[יד]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יח)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "{ח}" class=link-anchor-17 scale=0.7333333333333334 raised=no(baseline), "(יט)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(יט)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ד}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(כ)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(כ)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[טו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כה)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[טז]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "[טז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(כא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "{ה}" class=link-anchor-31 scale=0.6333333333333334 raised=no(baseline), "ק" class=link-anchor-4 scale=0.4722222222222223 raised=yes]
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T561.0 R1161.0 B637.0 (w1117.0) link-anchor markers(10): ["ר" class=link-anchor-4 scale=0.68 raised=yes, "(כו)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(כב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(כב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יז]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(כג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[יז]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(יט)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(כג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(כ)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline)]
[SHOTS] cm_1_dark:   overlay paragraph rect=L44.0 T743.0 R1161.0 B1123.0 (w1117.0) link-anchor markers(70): ["(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "א" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(א)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ג" class=link-anchor-4 scale=0.68 raised=yes, "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-27 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ד" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(ד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ב]" class=link-anchor-27 scale=0.76 raised=no(baseline), "ה" class=link-anchor-4 scale=0.68 raised=yes, "(ב)" class=link-anchor-24 scale=0.76 raised=no(baseline), "{א}" class=link-anchor-17 scale=0.88 raised=no(baseline), "(ג)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ד)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ג]" class=link-anchor-27 scale=0.76 raised=no(baseline), "ו" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ו)" class=link-anchor-10 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "(ז)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ד]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ח)" class=link-anchor-10 scale=0.88 raised=no(baseline), "(ה)" class=link-anchor-24 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-27 scale=0.5277777777777779 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.5277777777777779 raised=no(baseline), "ח" class=link-anchor-4 scale=0.4722222222222223 raised=yes, "(ו)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "ט" class=link-anchor-4 scale=0.5666666666666668 raised=yes, "(ז)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "י" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-24 scale=0.76 raised=no(baseline), "(ט)" class=link-anchor-10 scale=0.88 raised=no(baseline), "[ו]" class=link-anchor-27 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ט)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ז]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(יב)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יג)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ז]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ח]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(יד)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[ט]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(י)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline), "(טו)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "[ט]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "[י]" class=link-anchor-27 scale=0.6333333333333334 raised=no(baseline), "(טז)" class=link-anchor-10 scale=0.7333333333333334 raised=no(baseline), "(ז)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(יא)" class=link-anchor-24 scale=0.6333333333333334 raised=no(baseline)]
[SHOTS] cm_1_dark: on-screen paragraphs with link-anchor overlay markers=6
[SHOTS] cm_1_dark: GAPS markers measured=147 asymmetric(>1px)=61 maxDiff=10.9px
[SHOTS] cm_1_dark:   gap "ים בא"י (י)⟨nbsp⟩(ה)⟨nbsp⟩נז" (י) gapBefore=16.0 gapAfter=6.5
[SHOTS] cm_1_dark:   gap "א"י (י)⟨nbsp⟩(ה)⟨nbsp⟩נזק צע" (ה) gapBefore=6.5 gapAfter=6.6
[SHOTS] cm_1_dark:   gap "נזק צער [ז]⟨nbsp⟩(י)⟨nbsp⟩(י" [ז] gapBefore=16.0 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "צער [ז]⟨nbsp⟩(י)⟨nbsp⟩(יא)⟨nbsp⟩[" (י) gapBefore=5.6 gapAfter=5.7
[SHOTS] cm_1_dark:   gap "[ז]⟨nbsp⟩(י)⟨nbsp⟩(יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו" (יא) gapBefore=5.7 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "י)⟨nbsp⟩(יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו)⟨nbsp⟩ופ" [ו] gapBefore=5.6 gapAfter=5.7
[SHOTS] cm_1_dark:   gap "יא)⟨nbsp⟩[ו]⟨nbsp⟩(ו)⟨nbsp⟩ופגם (" (ו) gapBefore=5.7 gapAfter=6.6
[SHOTS] cm_1_dark:   gap "ו)⟨nbsp⟩ופגם (יב)⟨nbsp⟩ובושת " (יב) gapBefore=16.0 gapAfter=5.6
[SHOTS] cm_1_dark:   gap ")⟨nbsp⟩ובושת (יג)⟨nbsp⟩וכופר " (יג) gapBefore=16.0 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "ר {א}⟨nbsp⟩י⟨nbsp⟩(יד)⟨nbsp⟩(יא)⟨nbsp⟩(" (יד) gapBefore=5.2 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "⟨nbsp⟩י⟨nbsp⟩(יד)⟨nbsp⟩(יא)⟨nbsp⟩(ז)⟨nbsp⟩אב" (יא) gapBefore=5.6 gapAfter=6.5
[SHOTS] cm_1_dark:   gap "ד)⟨nbsp⟩(יא)⟨nbsp⟩(ז)⟨nbsp⟩אבל שב" (ז) gapBefore=6.5 gapAfter=6.6
[SHOTS] cm_1_dark:   gap " וריפוי (יא)⟨nbsp⟩מגבין:" (יא) gapBefore=8.7 gapAfter=5.7
[SHOTS] cm_1_dark:   gap "ין: הגה (טו)⟨nbsp⟩וי"א ש" (טו) gapBefore=8.7 gapAfter=5.6
[SHOTS] cm_1_dark:   gap " הרא"ש) (יב)⟨nbsp⟩ולא רא" (יב) gapBefore=8.7 gapAfter=6.5
[SHOTS] cm_1_dark:   gap "ן החובל [ח]⟨nbsp⟩(יב)⟨nbsp⟩[" [ח] gapBefore=8.0 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "ין בא"י (יז)⟨nbsp⟩[ב]⟨nbsp⟩וכ" (יז) gapBefore=9.9 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "[ב]⟨nbsp⟩וכן {ב}⟨nbsp⟩מי ל⟨nbsp⟩ש" {ב} gapBefore=9.9 gapAfter=5.6
[SHOTS] cm_1_dark:   gap " ל⟨nbsp⟩שגנב (יח)⟨nbsp⟩[ח]⟨nbsp⟩או" (יח) gapBefore=9.9 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "⟨nbsp⟩[ח]⟨nbsp⟩או [ט]⟨nbsp⟩מ⟨nbsp⟩גזל " [ט] gapBefore=9.9 gapAfter=5.6
[SHOTS] cm_1_dark:   gap "]⟨nbsp⟩מ⟨nbsp⟩גזל (ח)⟨nbsp⟩מגבין " (ח) gapBefore=9.9 gapAfter=6.6
[SHOTS] cm_1_dark:   gap "בד: הגה (יט)⟨nbsp⟩(יד)⟨nbsp⟩{" (יט) gapBefore=9.9 gapAfter=4.7
[SHOTS] cm_1_dark:   gap ""י: הגה (כא)⟨nbsp⟩(טו)⟨nbsp⟩[" (כא) gapBefore=7.6 gapAfter=4.7
[SHOTS] cm_1_dark:   gap "דות שקר [י]⟨nbsp⟩(טז)⟨nbsp⟩ו" [י] gapBefore=7.6 gapAfter=4.7
[SHOTS] after/cm_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] pre-shot cm_1_dark navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
[SHOTS] ready cm_1_dark window=1280x800 view=1280x800 dpr=1.0
[SHOTS] finished
```

## watch.log
```
08:15:44 watching /tmp/shots_before
08:17:56 captured oc_1 wid=8388611 size=1280x800
08:18:14 captured yd_91 wid=8388611 size=1280x800
08:18:29 captured cm_1 wid=8388611 size=1280x800
08:18:43 captured tur_oc_1 wid=8388611 size=1280x800
08:19:01 captured oc_1_dark wid=8388611 size=1280x800
08:19:15 captured yd_91_dark wid=8388611 size=1280x800
08:19:29 captured cm_1_dark wid=8388611 size=1280x800
08:19:32 finished
08:11:21 watching /tmp/shots_after
08:12:29 captured oc_1 wid=8388611 size=1280x800
08:12:51 captured yd_91 wid=8388611 size=1280x800
08:13:14 captured cm_1 wid=8388611 size=1280x800
08:13:36 captured tur_oc_1 wid=8388611 size=1280x800
08:13:54 captured oc_1_dark wid=8388611 size=1280x800
08:14:08 captured yd_91_dark wid=8388611 size=1280x800
08:14:23 captured cm_1_dark wid=8388611 size=1280x800
08:14:25 finished
```

## shots_4394f_test.dart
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
          rows.add('"${ctx.replaceAll('\u2009', '⟨thin⟩').replaceAll('\u00A0', '⟨nbsp⟩')}" ${m[0]} gapBefore=${before.toStringAsFixed(1)} gapAfter=${after.toStringAsFixed(1)}');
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

  testWidgets('commentary markers spacing + pairs (#4394f) $_phase', timeout: Timeout.none, (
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
    const ocPrefixes = ['מגן אברהם', 'טורי זהב', 'משנה ברורה', 'באר היטב', 'שערי תשובה', 'באר הגולה', 'עטרת זקנים', 'חק יעקב', 'אשל אברהם'];
    const cmPrefixes = ['באר הגולה', 'ביאור הגר"א', 'מאירת עיניים', 'באר היטב', 'שפתי כהן', 'אורים ותומים', 'נתיבות המשפט', 'קצות החושן'];
    const turPrefixes = ['בית יוסף', 'ב"ח', 'פרישה', 'דרישה', 'דרכי משה'];
    final oc = pick('שולחן ערוך, אורח חיים', 382);
    final yd = pick('שולחן ערוך, יורה דעה', 383);
    final cm = pick('שולחן ערוך, חושן משפט', 385);
    final tur = pick('טור', 380);
    // או"ח א:א (index 4), יו"ד צא:א (858), חו"מ א:ג (6: נתיבות שני החלקים, קצות, אורים ותומים), טור (13).
    await capture('oc_1', oc, 4, ocPrefixes);
    await capture('yd_91', yd, 858, ydPrefixes);
    await capture('cm_1', cm, 6, cmPrefixes);
    await capture('tur_oc_1', tur, 13, turPrefixes);
    settings.add(const UpdateThemeMode(ThemeMode.dark));
    await _pumpFor(tester, const Duration(seconds: 3));
    _note('dark=${settings.state.isDarkMode}');
    await capture('oc_1_dark', oc, 4, ocPrefixes);
    await capture('yd_91_dark', yd, 858, ydPrefixes);
    await capture('cm_1_dark', cm, 6, cmPrefixes);
    settings.add(const UpdateThemeMode(ThemeMode.light));
    await _pumpFor(tester, const Duration(seconds: 2));
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
