DONE

# Real-app screenshots for #4394 round 2 (feat/commentary-marker-tiers-4394 @ 34c8b7e07) — Linux

Real Otzaria Linux desktop binary (`flutter test integration_test/shots_4394d2_test.dart -d linux`), Xvfb :99 + openbox, window captured by shot_watch.sh (ImageMagick import). No widget-test rendering.

## Environment
Ubuntu 24.04 native x86_64, 4 CPU, Flutter 3.50.1, rustc 1.100.1 (20ddd0171 2026-11-25), clang 14, WPE SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg62 (libjpeg-turbo 2.1.5, no SIMD), he_IL.UTF-8, RUST_BACKTRACE unset.
Library **v42-20261206004418** (DB seforim-schema7 part-000+001, index part-000+001; no published sha256 known for v42 — downloads completed, zstd/tar extracted without errors). Tag found via the redirect of releases/latest/download (api.github.com blocked).

## Code (one worktree, same build dir, same library, same window 1280x800 DPR 1.0, Hebrew UI, light theme, font size 25)
- dev = 3c7da6fac43bc406153ac0f0c92f6a22b4b648d4 (the branch's merge-base with upstream/dev; same BEFORE as round 1)
- r1 = 2fe7102eccc048cab4ed1d2b55d01f29e1eb71b1 (round-1 head)
- after = 34c8b7e07256857ac8782253dac3550f02933a6b (round-2 head)

## DB facts (v42, link_anchor side 0, point anchors)
```
SA OC (382): משנה ברורה 17316, באר הגולה 7826, מגן אברהם 6422, באר היטב 5483, ט"ז 3195, שערי תשובה 1230, עטרת זקנים 1003, חק יעקב 916, אשל אברהם (בוטשאטש, book 3814) 479
SA YD (383): באר הגולה 7862, גר"א 7499, ש"ך 6595, באר היטב 4708, ט"ז 3424, כרתי 1597, פלתי 637, חוות דעת 388+338, תורת השלמים 282, חדושי הלכות נדה 119, נקודות הכסף 31
SA EH (384): באר הגולה 4248, גר"א 4095, בית שמואל 3163, באר היטב 2190, חלקת מחוקק 2103, ט"ז 1362
SA CM (385): באר הגולה 9889, גר"א 9018, סמ"ע 8594, באר היטב 6233, ש"ך 4990, אורים 4086, נתיבות חידושים 4064, נתיבות ביאורים 2125, תומים 1626, קצות החושן 1582
פרי מגדים (3827, 3875, 8576): 0 anchors as source or target anywhere. מגן אברהם / ט"ז as base: 0 anchors.
משנה ברכות (40) -> יכין ברכות (797): 280 anchors / 301 links; -> בועז (1310): 0 / 38. All Mishna -> יכין *: 28386 anchors. בועז: 0.
MB (3860) as base: שער הציון 17980.
```

## Captures
Same steps as round 1 (prbody/4394d-shots): sa_oc (SA OC line 3, commentators מג"א/ט"ז/באר היטב/שערי תשובה/באר הגולה/משנה ברורה active), sa_oc_daf (page-shape), mb (line 28, שער הציון), mishna (line 1, יכין+בועז active), gemara (ברכות id 103 line 1).
Pixel difference (compare -metric AE):
- sa_oc: dev-after=100628 r1-after=110952 dev-r1=117180
- sa_oc_daf: dev-after=63677 r1-after=37478 dev-r1=66528
- mb: dev-after=47252 r1-after=47832 dev-r1=14913
- mishna: dev-after=158144 r1-after=75658 dev-r1=157292
- gemara: dev-after=0 r1-after=0 dev-r1=0

3-way crops, stacked top to bottom dev / r1 / after with an 8px grey bar: sa_oc_3way (1149x400+28+168), mb_3way (733x240+440+190), mishna_3way (1149x280+28+188).

## PNGs (qa-shots/4394d2-real 2e31e484228c4e77738833e9b0bc358a2b995102)
```
dev_gemara.png 1280x800 186076B
dev_mb.png 1280x800 269733B
dev_mishna.png 1280x800 232873B
dev_sa_oc.png 1280x800 233642B
dev_sa_oc_daf.png 1280x800 237277B
r1_gemara.png 1280x800 186076B
r1_mb.png 1280x800 268284B
r1_mishna.png 1280x800 249783B
r1_sa_oc.png 1280x800 212259B
r1_sa_oc_daf.png 1280x800 230613B
after_gemara.png 1280x800 186076B
after_mb.png 1280x800 265538B
after_mishna.png 1280x800 250633B
after_sa_oc.png 1280x800 217628B
after_sa_oc_daf.png 1280x800 229633B
mb_3way.png 733x736 180901B
mishna_3way.png 1149x856 312419B
sa_oc_3way.png 1149x1216 369120B
```

## What did not go as planned
- First 'after' run: a live tip card ("הידעת?", shown after the 3rd launch by the launch counter) covered the bottom-right of the mishna and gemara captures (gemara dev-after AE 20862). Proven unrelated: an isolated gemara-only run dev vs after = AE 0, and reverting inline_html_document.dart did not change it. The test now taps 'אל תציג טיפים נוספים' before a shot when the card is visible; 'after' was re-run (log below says 'dismissed' for mishna). dev and r1 runs had no tip card.

## [SHOTS] log — dev
```
phase=dev lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
dev/startup navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
sa_oc: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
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
sa_oc:   overlay paragraph rect=L28.0 T172.9 R1177.0 B400.9 (w1149.0) link-anchor markers(25): ["[א]" class=link-anchor-8 scale=0.7 raised=yes, "(א)" class=link-anchor-1 scale=0.7 raised=yes, "(א)" class=link-anchor-4 scale=0.7 raised=yes, "{א}" class=link-anchor-13 scale=0.7 raised=yes, "{א}" class=link-anchor-12 scale=0.7 raised=yes, "[ב]" class=link-anchor-8 scale=0.7 raised=yes, "(ב)" class=link-anchor-1 scale=0.7 raised=yes, "[א]" class=link-anchor-6 scale=0.7 raised=yes, "(ב)" class=link-anchor-4 scale=0.7 raised=yes, "{ב}" class=link-anchor-12 scale=0.7 raised=yes, "{ב}" class=link-anchor-13 scale=0.7 raised=yes, "{ג}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "(ג)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "{ג}" class=link-anchor-13 scale=0.5833333333333334 raised=yes, "{ד}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "[ב]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "{ה}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "(ד)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "{ו}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "{ד}" class=link-anchor-13 scale=0.5833333333333334 raised=yes, "{ז}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "[ג]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "(ה)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "{ח}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "{ה}" class=link-anchor-13 scale=0.5833333333333334 raised=yes]
sa_oc:   overlay paragraph rect=L28.0 T404.9 R1177.0 B480.9 (w1149.0) link-anchor markers(4): ["[ג]" class=link-anchor-8 scale=0.7 raised=yes, "[ד]" class=link-anchor-6 scale=0.7 raised=yes, "(ו)" class=link-anchor-4 scale=0.7 raised=yes, "{ו}" class=link-anchor-13 scale=0.7 raised=yes]
sa_oc:   overlay paragraph rect=L28.0 T484.9 R1177.0 B523.0 (w1149.0) link-anchor markers(6): ["[ד]" class=link-anchor-8 scale=0.7 raised=yes, "{ט}" class=link-anchor-12 scale=0.7 raised=yes, "(ז)" class=link-anchor-4 scale=0.7 raised=yes, "{י}" class=link-anchor-12 scale=0.7 raised=yes, "[ה]" class=link-anchor-6 scale=0.7 raised=yes, "{יא}" class=link-anchor-12 scale=0.7 raised=yes]
sa_oc:   overlay paragraph rect=L28.0 T527.0 R1177.0 B565.0 (w1149.0) link-anchor markers(6): ["[ה]" class=link-anchor-8 scale=0.7 raised=yes, "(ג)" class=link-anchor-1 scale=0.7 raised=yes, "[ו]" class=link-anchor-6 scale=0.7 raised=yes, "(ח)" class=link-anchor-4 scale=0.7 raised=yes, "{ח}" class=link-anchor-13 scale=0.7 raised=yes, "{יב}" class=link-anchor-12 scale=0.7 raised=yes]
sa_oc:   overlay paragraph rect=L28.0 T569.0 R1177.0 B645.0 (w1149.0) link-anchor markers(17): ["[ו]" class=link-anchor-8 scale=0.7 raised=yes, "(ט)" class=link-anchor-4 scale=0.7 raised=yes, "(ד)" class=link-anchor-1 scale=0.7 raised=yes, "{יג}" class=link-anchor-12 scale=0.7 raised=yes, "[ז]" class=link-anchor-6 scale=0.7 raised=yes, "[ז]" class=link-anchor-8 scale=0.7 raised=yes, "[ח]" class=link-anchor-8 scale=0.7 raised=yes, "[ח]" class=link-anchor-6 scale=0.7 raised=yes, "(י)" class=link-anchor-4 scale=0.7 raised=yes, "{יד}" class=link-anchor-12 scale=0.7 raised=yes, "{י}" class=link-anchor-13 scale=0.7 raised=yes, "{טו}" class=link-anchor-12 scale=0.7 raised=yes, "(ה)" class=link-anchor-1 scale=0.5833333333333334 raised=yes, "(יא)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "[ט]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "{טז}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "{יא}" class=link-anchor-13 scale=0.5833333333333334 raised=yes]
sa_oc:   overlay paragraph rect=L28.0 T649.0 R1177.0 B687.0 (w1149.0) link-anchor markers(5): ["[ט]" class=link-anchor-8 scale=0.7 raised=yes, "(ו)" class=link-anchor-1 scale=0.7 raised=yes, "(יב)" class=link-anchor-4 scale=0.7 raised=yes, "[י]" class=link-anchor-6 scale=0.7 raised=yes, "{יז}" class=link-anchor-12 scale=0.7 raised=yes]
sa_oc:   overlay paragraph rect=L28.0 T691.0 R1177.0 B767.0 (w1149.0) link-anchor markers(5): ["[יא]" class=link-anchor-6 scale=0.7 raised=yes, "(ז)" class=link-anchor-1 scale=0.7 raised=yes, "{יח}" class=link-anchor-12 scale=0.7 raised=yes, "(יג)" class=link-anchor-4 scale=0.7 raised=yes, "{יג}" class=link-anchor-13 scale=0.7 raised=yes]
sa_oc:   overlay paragraph rect=L28.0 T771.0 R1177.0 B809.0 (w1149.0) link-anchor markers(6): ["[י]" class=link-anchor-8 scale=0.7 raised=yes, "{יט}" class=link-anchor-12 scale=0.7 raised=yes, "(ח)" class=link-anchor-1 scale=0.7 raised=yes, "(יד)" class=link-anchor-4 scale=0.7 raised=yes, "{כ}" class=link-anchor-12 scale=0.7 raised=yes, "{יד}" class=link-anchor-13 scale=0.7 raised=yes]
sa_oc: on-screen paragraphs with link-anchor overlay markers=8
dev/sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc window=1280x800 view=1280x800 dpr=1.0
sa_oc_daf: TogglePageShapeView(true) -> showPageShapeView=true selectedIndex=null visibleIndices=[4, 5]
sa_oc_daf: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05057964270540393) showPageShapeView=true showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2859
sa_oc_daf:   line 4 anchors=25
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[א]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(א)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(א)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @10
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{א}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @10
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{א}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @27
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ב]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @40
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ב)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @40
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[א]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @40
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(ב)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @55
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{ב}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @55
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ב}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @55
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{ג}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @89
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(ג)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @115
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ג}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @115
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{ד}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @162
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[ב]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @589
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{ה}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @589
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(ד)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @602
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{ו}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @602
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ד}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @602
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{ז}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @628
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[ג]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @678
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(ה)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @701
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{ח}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @701
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ה}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @701
sa_oc_daf:   line 5 anchors=4
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ג]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[ד]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(ו)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @95
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ו}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @95
sa_oc_daf:   line 6 anchors=6
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ד]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{ט}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(ז)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @22
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{י}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @22
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[ה]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @41
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{יא}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @41
sa_oc_daf:   line 7 anchors=6
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ה]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ג)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[ו]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @8
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(ח)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @20
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{ח}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @20
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{יב}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @34
sa_oc_daf:   line 8 anchors=17
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ו]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(ט)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @13
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ד)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @13
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{יג}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @13
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[ז]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @16
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ז]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @30
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ח]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @43
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[ח]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @49
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(י)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @60
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{יד}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @60
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{י}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @60
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{טו}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @67
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ה)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @83
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(יא)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @139
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[ט]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @139
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{טז}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @139
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{יא}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @139
sa_oc_daf:   line 9 anchors=5
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[ט]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ו)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @27
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(יב)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @31
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[י]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @31
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{יז}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @31
sa_oc_daf:   line 10 anchors=5
sa_oc_daf:     מגן אברהם => class=link-anchor-6 text="[יא]" (bold=true italic=false rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @28
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ז)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @106
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{יח}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @110
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(יג)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @115
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{יג}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @115
sa_oc_daf:   line 11 anchors=6
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-8 text="[י]" (bold=true italic=true rashi=false delimiter=[x] scale=0.7 raised=true(all, factor 0.4)) @4
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{יט}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @9
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="(ח)" (bold=false italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @20
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-4 text="(יד)" (bold=true italic=false rashi=true delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @23
sa_oc_daf:     משנה ברורה => class=link-anchor-12 text="{כ}" (bold=true italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @23
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-13 text="{יד}" (bold=false italic=false rashi=true delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @23
sa_oc_daf:   overlay paragraph rect=L242.0 T120.7 R951.0 B500.7 (w709.1) link-anchor markers(25): ["[א]" class=link-anchor-8 scale=0.7 raised=yes, "(א)" class=link-anchor-1 scale=0.7 raised=yes, "(א)" class=link-anchor-4 scale=0.7 raised=yes, "{א}" class=link-anchor-13 scale=0.7 raised=yes, "{א}" class=link-anchor-12 scale=0.7 raised=yes, "[ב]" class=link-anchor-8 scale=0.7 raised=yes, "(ב)" class=link-anchor-1 scale=0.7 raised=yes, "[א]" class=link-anchor-6 scale=0.7 raised=yes, "(ב)" class=link-anchor-4 scale=0.7 raised=yes, "{ב}" class=link-anchor-12 scale=0.7 raised=yes, "{ב}" class=link-anchor-13 scale=0.7 raised=yes, "{ג}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "(ג)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "{ג}" class=link-anchor-13 scale=0.5833333333333334 raised=yes, "{ד}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "[ב]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "{ה}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "(ד)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "{ו}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "{ד}" class=link-anchor-13 scale=0.5833333333333334 raised=yes, "{ז}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "[ג]" class=link-anchor-6 scale=0.5833333333333334 raised=yes, "(ה)" class=link-anchor-4 scale=0.5833333333333334 raised=yes, "{ח}" class=link-anchor-12 scale=0.5833333333333334 raised=yes, "{ה}" class=link-anchor-13 scale=0.5833333333333334 raised=yes]
sa_oc_daf:   overlay paragraph rect=L242.0 T504.7 R951.0 B618.7 (w709.1) link-anchor markers(4): ["[ג]" class=link-anchor-8 scale=0.7 raised=yes, "[ד]" class=link-anchor-6 scale=0.7 raised=yes, "(ו)" class=link-anchor-4 scale=0.7 raised=yes, "{ו}" class=link-anchor-13 scale=0.7 raised=yes]
sa_oc_daf: on-screen paragraphs with link-anchor overlay markers=2
dev/sa_oc_daf navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc_daf navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc_daf window=1280x800 view=1280x800 dpr=1.0
sa_oc_daf: page-shape view turned off again (resets the saved preference)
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
mb:   overlay paragraph rect=L440.0 T194.5 R1173.0 B422.5 (w733.0) link-anchor markers(1): ["(א)" class=link-anchor-1 scale=0.7 raised=yes]
mb:   overlay paragraph rect=L440.0 T426.5 R1173.0 B958.5 (w733.0) link-anchor markers(4): ["(ב)" class=link-anchor-1 scale=0.7 raised=yes, "(ג)" class=link-anchor-1 scale=0.7 raised=yes, "(ד)" class=link-anchor-1 scale=0.7 raised=yes, "(ה)" class=link-anchor-1 scale=0.7 raised=yes]
mb: on-screen paragraphs with link-anchor overlay markers=2
dev/mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mb window=1280x800 view=1280x800 dpr=1.0
book "משנה ברכות": matches=1 ids=[40]
mishna: activeCommentators(before)=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות]
mishna: availableCommentators=13 matching=[בועז על משנה ברכות, יכין ברכות]
mishna: activeCommentators(now)=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות, בועז על משנה ברכות] links loaded=2243
mishna: book="משנה ברכות" top line index=1 anchor=ReadingAnchor(1+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2243
mishna:   line 1 anchors=0
mishna:   line 2 anchors=11
mishna:     יכין ברכות => class=link-anchor-2 text="(א)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @22
mishna:     יכין ברכות => class=link-anchor-2 text="(ב)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @82
mishna:     יכין ברכות => class=link-anchor-2 text="(ג)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @104
mishna:     יכין ברכות => class=link-anchor-2 text="(ד)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @141
mishna:     יכין ברכות => class=link-anchor-2 text="(ה)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @265
mishna:     יכין ברכות => class=link-anchor-2 text="(ו)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @351
mishna:     יכין ברכות => class=link-anchor-2 text="(ז)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @424
mishna:     יכין ברכות => class=link-anchor-2 text="(ח)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @567
mishna:     יכין ברכות => class=link-anchor-2 text="(ט)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @619
mishna:     יכין ברכות => class=link-anchor-2 text="(י)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @691
mishna:     יכין ברכות => class=link-anchor-2 text="(יא)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @737
mishna:   line 3 anchors=7
mishna:     יכין ברכות => class=link-anchor-2 text="(יג)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @85
mishna:     יכין ברכות => class=link-anchor-2 text="(יד)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @138
mishna:     יכין ברכות => class=link-anchor-2 text="(טו)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @151
mishna:     יכין ברכות => class=link-anchor-2 text="(טז)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @217
mishna:     יכין ברכות => class=link-anchor-2 text="(יז)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @277
mishna:     יכין ברכות => class=link-anchor-2 text="(יח)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @319
mishna:     יכין ברכות => class=link-anchor-2 text="(יט)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @349
mishna:   line 4 anchors=6
mishna:     יכין ברכות => class=link-anchor-2 text="(כ)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @68
mishna:     דברים => class=link-anchor-11 text="{א}" (bold=false italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @105
mishna:     יכין ברכות => class=link-anchor-2 text="(כא)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @140
mishna:     יכין ברכות => class=link-anchor-2 text="(כב)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @195
mishna:     יכין ברכות => class=link-anchor-2 text="(כג)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @290
mishna:     יכין ברכות => class=link-anchor-2 text="(כד)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @366
mishna:   line 5 anchors=11
mishna:     יכין ברכות => class=link-anchor-2 text="(כו)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @14
mishna:     יכין ברכות => class=link-anchor-2 text="(כז)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @43
mishna:     יכין ברכות => class=link-anchor-2 text="(כח)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @63
mishna:     יכין ברכות => class=link-anchor-2 text="(כט)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @94
mishna:     יכין ברכות => class=link-anchor-2 text="(ל)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @118
mishna:     יכין ברכות => class=link-anchor-2 text="(לא)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @134
mishna:     יכין ברכות => class=link-anchor-2 text="(לב)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @150
mishna:     יכין ברכות => class=link-anchor-2 text="(לג)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @181
mishna:     יכין ברכות => class=link-anchor-2 text="(לד)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @207
mishna:     יכין ברכות => class=link-anchor-2 text="(לה)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @256
mishna:     יכין ברכות => class=link-anchor-2 text="(לו)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @310
mishna:   line 6 anchors=6
mishna:     יכין ברכות => class=link-anchor-2 text="(לז)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @35
mishna:     יכין ברכות => class=link-anchor-2 text="(לח)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @123
mishna:     יכין ברכות => class=link-anchor-2 text="(לט)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @139
mishna:     דברים => class=link-anchor-11 text="{א}" (bold=false italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @228
mishna:     יכין ברכות => class=link-anchor-2 text="(מ)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @370
mishna:     יכין ברכות => class=link-anchor-2 text="(מא)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @476
mishna:   line 7 anchors=0
mishna:   line 8 anchors=10
mishna:     יכין ברכות => class=link-anchor-2 text="(א)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @26
mishna:     יכין ברכות => class=link-anchor-2 text="(ב)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @55
mishna:     יכין ברכות => class=link-anchor-2 text="(ג)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @75
mishna:     יכין ברכות => class=link-anchor-2 text="(ד)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @119
mishna:     יכין ברכות => class=link-anchor-2 text="(ה)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @127
mishna:     יכין ברכות => class=link-anchor-2 text="(ו)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @146
mishna:     יכין ברכות => class=link-anchor-2 text="(ז)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @156
mishna:     יכין ברכות => class=link-anchor-2 text="(ח)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @197
mishna:     יכין ברכות => class=link-anchor-2 text="(ט)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @267
mishna:     יכין ברכות => class=link-anchor-2 text="(י)" (bold=true italic=true rashi=false delimiter=(x) scale=0.7 raised=true(all, factor 0.4)) @397
mishna:   overlay paragraph rect=L28.0 T190.9 R1177.0 B380.9 (w1149.0) link-anchor markers(11): ["(א)" class=link-anchor-2 scale=0.7 raised=yes, "(ב)" class=link-anchor-2 scale=0.7 raised=yes, "(ג)" class=link-anchor-2 scale=0.7 raised=yes, "(ד)" class=link-anchor-2 scale=0.7 raised=yes, "(ה)" class=link-anchor-2 scale=0.7 raised=yes, "(ו)" class=link-anchor-2 scale=0.7 raised=yes, "(ז)" class=link-anchor-2 scale=0.7 raised=yes, "(ח)" class=link-anchor-2 scale=0.7 raised=yes, "(ט)" class=link-anchor-2 scale=0.7 raised=yes, "(י)" class=link-anchor-2 scale=0.7 raised=yes, "(יא)" class=link-anchor-2 scale=0.7 raised=yes]
mishna:   overlay paragraph rect=L28.0 T384.9 R1177.0 B498.9 (w1149.0) link-anchor markers(7): ["(יג)" class=link-anchor-2 scale=0.7 raised=yes, "(יד)" class=link-anchor-2 scale=0.7 raised=yes, "(טו)" class=link-anchor-2 scale=0.7 raised=yes, "(טז)" class=link-anchor-2 scale=0.7 raised=yes, "(יז)" class=link-anchor-2 scale=0.7 raised=yes, "(יח)" class=link-anchor-2 scale=0.7 raised=yes, "(יט)" class=link-anchor-2 scale=0.7 raised=yes]
mishna:   overlay paragraph rect=L28.0 T502.9 R1177.0 B655.0 (w1149.0) link-anchor markers(5): ["(כ)" class=link-anchor-2 scale=0.7 raised=yes, "(כא)" class=link-anchor-2 scale=0.7 raised=yes, "(כב)" class=link-anchor-2 scale=0.7 raised=yes, "(כג)" class=link-anchor-2 scale=0.7 raised=yes, "(כד)" class=link-anchor-2 scale=0.7 raised=yes]
mishna:   overlay paragraph rect=L28.0 T659.0 R1177.0 B773.0 (w1149.0) link-anchor markers(11): ["(כו)" class=link-anchor-2 scale=0.7 raised=yes, "(כז)" class=link-anchor-2 scale=0.7 raised=yes, "(כח)" class=link-anchor-2 scale=0.7 raised=yes, "(כט)" class=link-anchor-2 scale=0.7 raised=yes, "(ל)" class=link-anchor-2 scale=0.7 raised=yes, "(לא)" class=link-anchor-2 scale=0.7 raised=yes, "(לב)" class=link-anchor-2 scale=0.7 raised=yes, "(לג)" class=link-anchor-2 scale=0.7 raised=yes, "(לד)" class=link-anchor-2 scale=0.7 raised=yes, "(לה)" class=link-anchor-2 scale=0.7 raised=yes, "(לו)" class=link-anchor-2 scale=0.7 raised=yes]
mishna:   overlay paragraph rect=L28.0 T777.0 R1177.0 B891.0 (w1149.0) link-anchor markers(5): ["(לז)" class=link-anchor-2 scale=0.7 raised=yes, "(לח)" class=link-anchor-2 scale=0.7 raised=yes, "(לט)" class=link-anchor-2 scale=0.7 raised=yes, "(מ)" class=link-anchor-2 scale=0.7 raised=yes, "(מא)" class=link-anchor-2 scale=0.7 raised=yes]
mishna: on-screen paragraphs with link-anchor overlay markers=5
dev/mishna navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mishna navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mishna window=1280x800 view=1280x800 dpr=1.0
book "ברכות": matches=1 ids=[103]
gemara: book="ברכות" top line index=1 anchor=ReadingAnchor(1+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3637
gemara:   line 1 anchors=0
gemara:   line 2 anchors=0
gemara:   line 3 anchors=0
gemara:   line 4 anchors=0
gemara:   line 5 anchors=0
gemara:   line 6 anchors=0
gemara:   line 7 anchors=0
gemara:   line 8 anchors=0
gemara: on-screen paragraphs with link-anchor overlay markers=0
dev/gemara navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot gemara navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready gemara window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
08:19:00 watching /tmp/shots_dev
08:23:12 captured sa_oc wid=8388611 size=1280x800
08:23:23 captured sa_oc_daf wid=8388611 size=1280x800
08:23:41 captured mb wid=8388611 size=1280x800
08:24:03 captured mishna wid=8388611 size=1280x800
08:24:16 captured gemara wid=8388611 size=1280x800
08:24:16 finished
```
## [SHOTS] log — r1
```
phase=r1 lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
r1/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
sa_oc: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: availableCommentators=31 matching=[באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2859
sa_oc: book="שולחן ערוך, אורח חיים" top line index=3 anchor=ReadingAnchor(3+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2859
sa_oc:   line 3 anchors=0
sa_oc:   line 4 anchors=25
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="א" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="א" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @10
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="א" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @10
sa_oc:     משנה ברורה => class=link-anchor-0 text="א" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @27
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @40
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ב" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @40
sa_oc:     מגן אברהם => class=link-anchor-0 text="א" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @40
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="ב" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @55
sa_oc:     משנה ברורה => class=link-anchor-0 text="ב" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @55
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ב" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @55
sa_oc:     משנה ברורה => class=link-anchor-0 text="ג" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @89
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="ג" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @115
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ג" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @115
sa_oc:     משנה ברורה => class=link-anchor-0 text="ד" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @162
sa_oc:     מגן אברהם => class=link-anchor-0 text="ב" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @589
sa_oc:     משנה ברורה => class=link-anchor-0 text="ה" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @589
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="ד" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @602
sa_oc:     משנה ברורה => class=link-anchor-0 text="ו" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @602
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ד" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @602
sa_oc:     משנה ברורה => class=link-anchor-0 text="ז" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @628
sa_oc:     מגן אברהם => class=link-anchor-0 text="ג" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @678
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="ה" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @701
sa_oc:     משנה ברורה => class=link-anchor-0 text="ח" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @701
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ה" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @701
sa_oc:   line 5 anchors=4
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc:     מגן אברהם => class=link-anchor-0 text="ד" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="ו" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @95
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ו" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @95
sa_oc:   line 6 anchors=6
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc:     משנה ברורה => class=link-anchor-0 text="ט" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="ז" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @22
sa_oc:     משנה ברורה => class=link-anchor-0 text="י" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @22
sa_oc:     מגן אברהם => class=link-anchor-0 text="ה" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @41
sa_oc:     משנה ברורה => class=link-anchor-0 text="יא" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @41
sa_oc:   line 7 anchors=6
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ג" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @4
sa_oc:     מגן אברהם => class=link-anchor-0 text="ו" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @8
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="ח" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @20
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ח" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @20
sa_oc:     משנה ברורה => class=link-anchor-0 text="יב" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @34
sa_oc:   line 8 anchors=17
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="ט" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @13
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ד" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @13
sa_oc:     משנה ברורה => class=link-anchor-0 text="יג" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @13
sa_oc:     מגן אברהם => class=link-anchor-0 text="ז" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @16
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @30
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @43
sa_oc:     מגן אברהם => class=link-anchor-0 text="ח" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @49
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="י" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @60
sa_oc:     משנה ברורה => class=link-anchor-0 text="יד" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @60
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="י" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @60
sa_oc:     משנה ברורה => class=link-anchor-0 text="טו" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @67
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ה" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @83
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="יא" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @139
sa_oc:     מגן אברהם => class=link-anchor-0 text="ט" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @139
sa_oc:     משנה ברורה => class=link-anchor-0 text="טז" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @139
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="יא" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @139
sa_oc:   line 9 anchors=5
sa_oc:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ו" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @27
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="יב" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @31
sa_oc:     מגן אברהם => class=link-anchor-0 text="י" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @31
sa_oc:     משנה ברורה => class=link-anchor-0 text="יז" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @31
sa_oc:   line 10 anchors=5
sa_oc:     מגן אברהם => class=link-anchor-0 text="יא" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @28
sa_oc:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ז" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @106
sa_oc:     משנה ברורה => class=link-anchor-0 text="יח" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @110
sa_oc:     באר היטב אורח חיים => class=link-anchor-2 text="יג" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @115
sa_oc:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="יג" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @115
sa_oc:   overlay paragraph rect=L28.0 T172.9 R1177.0 B400.9 (w1149.0) link-anchor markers(25): ["א" class=link-anchor-4 scale=0.68 raised=yes, "א" class=link-anchor-1 scale=0.88 raised=no(baseline), "א" class=link-anchor-2 scale=0.76 raised=no(baseline), "א" class=link-anchor-3 scale=0.76 raised=no(baseline), "א" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "ב" class=link-anchor-1 scale=0.88 raised=no(baseline), "א" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-2 scale=0.76 raised=no(baseline), "ב" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-3 scale=0.76 raised=no(baseline), "ג" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ג" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "ג" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "ד" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ב" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ה" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ד" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "ו" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ד" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "ז" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ג" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ה" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "ח" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ה" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T404.9 R1177.0 B480.9 (w1149.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "ד" class=link-anchor-0 scale=0.88 raised=no(baseline), "ו" class=link-anchor-2 scale=0.76 raised=no(baseline), "ו" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T484.9 R1177.0 B523.0 (w1149.0) link-anchor markers(6): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "ט" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-2 scale=0.76 raised=no(baseline), "י" class=link-anchor-0 scale=0.88 raised=no(baseline), "ה" class=link-anchor-0 scale=0.88 raised=no(baseline), "יא" class=link-anchor-0 scale=0.88 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T527.0 R1177.0 B565.0 (w1149.0) link-anchor markers(6): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "ג" class=link-anchor-1 scale=0.88 raised=no(baseline), "ו" class=link-anchor-0 scale=0.88 raised=no(baseline), "ח" class=link-anchor-2 scale=0.76 raised=no(baseline), "ח" class=link-anchor-3 scale=0.76 raised=no(baseline), "יב" class=link-anchor-0 scale=0.88 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T569.0 R1177.0 B645.0 (w1149.0) link-anchor markers(17): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "ט" class=link-anchor-2 scale=0.76 raised=no(baseline), "ד" class=link-anchor-1 scale=0.88 raised=no(baseline), "יג" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-0 scale=0.88 raised=no(baseline), "י" class=link-anchor-2 scale=0.76 raised=no(baseline), "יד" class=link-anchor-0 scale=0.88 raised=no(baseline), "י" class=link-anchor-3 scale=0.76 raised=no(baseline), "טו" class=link-anchor-0 scale=0.88 raised=no(baseline), "ה" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "יא" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "ט" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "טז" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "יא" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T649.0 R1177.0 B687.0 (w1149.0) link-anchor markers(5): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "ו" class=link-anchor-1 scale=0.88 raised=no(baseline), "יב" class=link-anchor-2 scale=0.76 raised=no(baseline), "י" class=link-anchor-0 scale=0.88 raised=no(baseline), "יז" class=link-anchor-0 scale=0.88 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T691.0 R1177.0 B767.0 (w1149.0) link-anchor markers(5): ["יא" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-1 scale=0.88 raised=no(baseline), "יח" class=link-anchor-0 scale=0.88 raised=no(baseline), "יג" class=link-anchor-2 scale=0.76 raised=no(baseline), "יג" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T771.0 R1177.0 B809.0 (w1149.0) link-anchor markers(6): ["י" class=link-anchor-4 scale=0.68 raised=yes, "יט" class=link-anchor-0 scale=0.88 raised=no(baseline), "ח" class=link-anchor-1 scale=0.88 raised=no(baseline), "יד" class=link-anchor-2 scale=0.76 raised=no(baseline), "כ" class=link-anchor-0 scale=0.88 raised=no(baseline), "יד" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc: on-screen paragraphs with link-anchor overlay markers=8
r1/sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc window=1280x800 view=1280x800 dpr=1.0
sa_oc_daf: TogglePageShapeView(true) -> showPageShapeView=true selectedIndex=null visibleIndices=[4, 5]
sa_oc_daf: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05057964270540393) showPageShapeView=true showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2859
sa_oc_daf:   line 4 anchors=25
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="א" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="א" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @10
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="א" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @10
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="א" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @27
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @40
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ב" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @40
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="א" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @40
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="ב" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @55
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="ב" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @55
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ב" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @55
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="ג" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @89
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="ג" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @115
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ג" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @115
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="ד" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @162
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="ב" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @589
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="ה" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @589
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="ד" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @602
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="ו" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @602
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ד" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @602
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="ז" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @628
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="ג" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @678
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="ה" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @701
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="ח" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @701
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ה" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @701
sa_oc_daf:   line 5 anchors=4
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="ד" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="ו" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @95
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ו" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @95
sa_oc_daf:   line 6 anchors=6
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="ט" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="ז" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @22
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="י" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @22
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="ה" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @41
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="יא" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @41
sa_oc_daf:   line 7 anchors=6
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ג" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @4
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="ו" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @8
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="ח" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @20
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="ח" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @20
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="יב" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @34
sa_oc_daf:   line 8 anchors=17
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="ט" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @13
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ד" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @13
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="יג" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @13
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="ז" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @16
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @30
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @43
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="ח" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @49
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="י" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @60
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="יד" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @60
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="י" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @60
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="טו" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @67
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ה" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @83
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="יא" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @139
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="ט" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @139
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="טז" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @139
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="יא" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @139
sa_oc_daf:   line 9 anchors=5
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ו" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @27
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="יב" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @31
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="י" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @31
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="יז" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @31
sa_oc_daf:   line 10 anchors=5
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="יא" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @28
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ז" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @106
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="יח" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @110
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="יג" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @115
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="יג" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @115
sa_oc_daf:   line 11 anchors=6
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @4
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="יט" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @9
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="ח" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=true) @20
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="יד" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @23
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="כ" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @23
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="יד" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @23
sa_oc_daf:   overlay paragraph rect=L242.0 T120.7 R951.0 B500.7 (w709.1) link-anchor markers(25): ["א" class=link-anchor-4 scale=0.68 raised=yes, "א" class=link-anchor-1 scale=0.88 raised=no(baseline), "א" class=link-anchor-2 scale=0.76 raised=no(baseline), "א" class=link-anchor-3 scale=0.76 raised=no(baseline), "א" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "ב" class=link-anchor-1 scale=0.88 raised=no(baseline), "א" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-2 scale=0.76 raised=no(baseline), "ב" class=link-anchor-0 scale=0.88 raised=no(baseline), "ב" class=link-anchor-3 scale=0.76 raised=no(baseline), "ג" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ג" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "ג" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "ד" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ב" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ה" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ד" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "ו" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ד" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "ז" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ג" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ה" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "ח" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "ה" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
sa_oc_daf:   overlay paragraph rect=L242.0 T504.7 R951.0 B618.7 (w709.1) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "ד" class=link-anchor-0 scale=0.88 raised=no(baseline), "ו" class=link-anchor-2 scale=0.76 raised=no(baseline), "ו" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc_daf: on-screen paragraphs with link-anchor overlay markers=2
r1/sa_oc_daf navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc_daf navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc_daf window=1280x800 view=1280x800 dpr=1.0
sa_oc_daf: page-shape view turned off again (resets the saved preference)
book "משנה ברורה": matches=1 ids=[3860]
mb: activeCommentators(before)=[שער הציון]
mb: availableCommentators=1 matching=[שער הציון]
mb: activeCommentators(now)=[שער הציון] links loaded=648
mb: book="משנה ברורה" top line index=28 anchor=ReadingAnchor(28+0.0 @ 0.05065123010130246) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=648
mb:   line 28 anchors=0
mb:   line 29 anchors=2
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="א" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @0
mb:     שער הציון => class=link-anchor-2 text="א" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @94
mb:   line 30 anchors=5
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="ב" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @0
mb:     שער הציון => class=link-anchor-2 text="ב" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @217
mb:     שער הציון => class=link-anchor-2 text="ג" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @276
mb:     שער הציון => class=link-anchor-2 text="ד" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @699
mb:     שער הציון => class=link-anchor-2 text="ה" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @825
mb:   line 31 anchors=3
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="ג" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @0
mb:     שער הציון => class=link-anchor-2 text="ו" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @37
mb:     משנה ברורה => class=link-anchor-0 text="ט" (tier=primary scale=0.88 opacity=0.85 raised=false rashi=false) @90
mb:   line 32 anchors=1
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="ד" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @0
mb:   line 33 anchors=1
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="ה" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @0
mb:   line 34 anchors=3
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="ו" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @0
mb:     שער הציון => class=link-anchor-2 text="ז" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @24
mb:     שער הציון => class=link-anchor-2 text="ח" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @145
mb:   line 35 anchors=2
mb:     שולחן ערוך, אורח חיים => class=link-anchor-2 text="ז" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @0
mb:     שער הציון => class=link-anchor-2 text="ט" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=false) @33
mb:   overlay paragraph rect=L440.0 T194.5 R1173.0 B422.5 (w733.0) link-anchor markers(1): ["א" class=link-anchor-2 scale=0.76 raised=no(baseline)]
mb:   overlay paragraph rect=L440.0 T426.5 R1173.0 B958.5 (w733.0) link-anchor markers(4): ["ב" class=link-anchor-2 scale=0.76 raised=no(baseline), "ג" class=link-anchor-2 scale=0.76 raised=no(baseline), "ד" class=link-anchor-2 scale=0.76 raised=no(baseline), "ה" class=link-anchor-2 scale=0.76 raised=no(baseline)]
mb: on-screen paragraphs with link-anchor overlay markers=2
r1/mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mb window=1280x800 view=1280x800 dpr=1.0
book "משנה ברכות": matches=1 ids=[40]
mishna: activeCommentators(before)=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות, בועז על משנה ברכות]
mishna: availableCommentators=13 matching=[בועז על משנה ברכות, יכין ברכות]
mishna: activeCommentators(now)=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות, בועז על משנה ברכות] links loaded=2243
mishna: book="משנה ברכות" top line index=1 anchor=ReadingAnchor(1+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2243
mishna:   line 1 anchors=0
mishna:   line 2 anchors=11
mishna:     יכין ברכות => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @22
mishna:     יכין ברכות => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @82
mishna:     יכין ברכות => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @104
mishna:     יכין ברכות => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @141
mishna:     יכין ברכות => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @265
mishna:     יכין ברכות => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @351
mishna:     יכין ברכות => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @424
mishna:     יכין ברכות => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @567
mishna:     יכין ברכות => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @619
mishna:     יכין ברכות => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @691
mishna:     יכין ברכות => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @737
mishna:   line 3 anchors=7
mishna:     יכין ברכות => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @85
mishna:     יכין ברכות => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @138
mishna:     יכין ברכות => class=link-anchor-4 text="טו" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @151
mishna:     יכין ברכות => class=link-anchor-4 text="טז" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @217
mishna:     יכין ברכות => class=link-anchor-4 text="יז" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @277
mishna:     יכין ברכות => class=link-anchor-4 text="יח" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @319
mishna:     יכין ברכות => class=link-anchor-4 text="יט" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @349
mishna:   line 4 anchors=6
mishna:     יכין ברכות => class=link-anchor-4 text="כ" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @68
mishna:     דברים => class=link-anchor-3 text="א" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @105
mishna:     יכין ברכות => class=link-anchor-4 text="כא" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @140
mishna:     יכין ברכות => class=link-anchor-4 text="כב" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @195
mishna:     יכין ברכות => class=link-anchor-4 text="כג" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @290
mishna:     יכין ברכות => class=link-anchor-4 text="כד" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @366
mishna:   line 5 anchors=11
mishna:     יכין ברכות => class=link-anchor-4 text="כו" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @14
mishna:     יכין ברכות => class=link-anchor-4 text="כז" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @43
mishna:     יכין ברכות => class=link-anchor-4 text="כח" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @63
mishna:     יכין ברכות => class=link-anchor-4 text="כט" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @94
mishna:     יכין ברכות => class=link-anchor-4 text="ל" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @118
mishna:     יכין ברכות => class=link-anchor-4 text="לא" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @134
mishna:     יכין ברכות => class=link-anchor-4 text="לב" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @150
mishna:     יכין ברכות => class=link-anchor-4 text="לג" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @181
mishna:     יכין ברכות => class=link-anchor-4 text="לד" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @207
mishna:     יכין ברכות => class=link-anchor-4 text="לה" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @256
mishna:     יכין ברכות => class=link-anchor-4 text="לו" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @310
mishna:   line 6 anchors=6
mishna:     יכין ברכות => class=link-anchor-4 text="לז" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @35
mishna:     יכין ברכות => class=link-anchor-4 text="לח" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @123
mishna:     יכין ברכות => class=link-anchor-4 text="לט" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @139
mishna:     דברים => class=link-anchor-3 text="א" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @228
mishna:     יכין ברכות => class=link-anchor-4 text="מ" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @370
mishna:     יכין ברכות => class=link-anchor-4 text="מא" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @476
mishna:   line 7 anchors=0
mishna:   line 8 anchors=10
mishna:     יכין ברכות => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @26
mishna:     יכין ברכות => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @55
mishna:     יכין ברכות => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @75
mishna:     יכין ברכות => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @119
mishna:     יכין ברכות => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @127
mishna:     יכין ברכות => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @146
mishna:     יכין ברכות => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @156
mishna:     יכין ברכות => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @197
mishna:     יכין ברכות => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @267
mishna:     יכין ברכות => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.7 raised=true rashi=false) @397
mishna:   overlay paragraph rect=L28.0 T190.9 R1177.0 B380.9 (w1149.0) link-anchor markers(11): ["א" class=link-anchor-4 scale=0.68 raised=yes, "ב" class=link-anchor-4 scale=0.68 raised=yes, "ג" class=link-anchor-4 scale=0.68 raised=yes, "ד" class=link-anchor-4 scale=0.68 raised=yes, "ה" class=link-anchor-4 scale=0.68 raised=yes, "ו" class=link-anchor-4 scale=0.68 raised=yes, "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "ט" class=link-anchor-4 scale=0.68 raised=yes, "י" class=link-anchor-4 scale=0.68 raised=yes, "יא" class=link-anchor-4 scale=0.68 raised=yes]
mishna:   overlay paragraph rect=L28.0 T384.9 R1177.0 B460.9 (w1149.0) link-anchor markers(7): ["יג" class=link-anchor-4 scale=0.68 raised=yes, "יד" class=link-anchor-4 scale=0.68 raised=yes, "טו" class=link-anchor-4 scale=0.68 raised=yes, "טז" class=link-anchor-4 scale=0.68 raised=yes, "יז" class=link-anchor-4 scale=0.68 raised=yes, "יח" class=link-anchor-4 scale=0.68 raised=yes, "יט" class=link-anchor-4 scale=0.68 raised=yes]
mishna:   overlay paragraph rect=L28.0 T464.9 R1177.0 B617.0 (w1149.0) link-anchor markers(5): ["כ" class=link-anchor-4 scale=0.68 raised=yes, "כא" class=link-anchor-4 scale=0.68 raised=yes, "כב" class=link-anchor-4 scale=0.68 raised=yes, "כג" class=link-anchor-4 scale=0.68 raised=yes, "כד" class=link-anchor-4 scale=0.68 raised=yes]
mishna:   overlay paragraph rect=L28.0 T621.0 R1177.0 B697.0 (w1149.0) link-anchor markers(11): ["כו" class=link-anchor-4 scale=0.68 raised=yes, "כז" class=link-anchor-4 scale=0.68 raised=yes, "כח" class=link-anchor-4 scale=0.68 raised=yes, "כט" class=link-anchor-4 scale=0.68 raised=yes, "ל" class=link-anchor-4 scale=0.68 raised=yes, "לא" class=link-anchor-4 scale=0.68 raised=yes, "לב" class=link-anchor-4 scale=0.68 raised=yes, "לג" class=link-anchor-4 scale=0.68 raised=yes, "לד" class=link-anchor-4 scale=0.68 raised=yes, "לה" class=link-anchor-4 scale=0.68 raised=yes, "לו" class=link-anchor-4 scale=0.68 raised=yes]
mishna:   overlay paragraph rect=L28.0 T701.0 R1177.0 B815.0 (w1149.0) link-anchor markers(5): ["לז" class=link-anchor-4 scale=0.68 raised=yes, "לח" class=link-anchor-4 scale=0.68 raised=yes, "לט" class=link-anchor-4 scale=0.68 raised=yes, "מ" class=link-anchor-4 scale=0.68 raised=yes, "מא" class=link-anchor-4 scale=0.68 raised=yes]
mishna: on-screen paragraphs with link-anchor overlay markers=5
r1/mishna navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mishna navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mishna window=1280x800 view=1280x800 dpr=1.0
book "ברכות": matches=1 ids=[103]
gemara: book="ברכות" top line index=1 anchor=ReadingAnchor(1+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3293
gemara:   line 1 anchors=0
gemara:   line 2 anchors=0
gemara:   line 3 anchors=0
gemara:   line 4 anchors=0
gemara:   line 5 anchors=0
gemara:   line 6 anchors=0
gemara:   line 7 anchors=0
gemara:   line 8 anchors=0
gemara: on-screen paragraphs with link-anchor overlay markers=0
r1/gemara navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot gemara navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready gemara window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
08:24:32 watching /tmp/shots_r1
08:27:11 captured sa_oc wid=8388611 size=1280x800
08:27:22 captured sa_oc_daf wid=8388611 size=1280x800
08:27:40 captured mb wid=8388611 size=1280x800
08:27:54 captured mishna wid=8388611 size=1280x800
08:28:07 captured gemara wid=8388611 size=1280x800
08:28:08 finished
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
sa_oc:   overlay paragraph rect=L28.0 T172.9 R1177.0 B400.9 (w1149.0) link-anchor markers(17): ["א" class=link-anchor-4 scale=0.68 raised=yes, "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T404.9 R1177.0 B480.9 (w1149.0) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T484.9 R1177.0 B523.0 (w1149.0) link-anchor markers(3): ["ד" class=link-anchor-4 scale=0.68 raised=yes, "(ז)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-0 scale=0.88 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T527.0 R1177.0 B565.0 (w1149.0) link-anchor markers(5): ["ה" class=link-anchor-4 scale=0.68 raised=yes, "[ג]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ח)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ח]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T569.0 R1177.0 B645.0 (w1149.0) link-anchor markers(13): ["ו" class=link-anchor-4 scale=0.68 raised=yes, "(ט)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ד]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(ז)" class=link-anchor-0 scale=0.88 raised=no(baseline), "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "(ח)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(י)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[י]" class=link-anchor-3 scale=0.76 raised=no(baseline), "[ה]" class=link-anchor-1 scale=0.7333333333333334 raised=no(baseline), "(יא)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "(ט)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "[יא]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T649.0 R1177.0 B687.0 (w1149.0) link-anchor markers(4): ["ט" class=link-anchor-4 scale=0.68 raised=yes, "[ו]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(י)" class=link-anchor-0 scale=0.88 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T691.0 R1177.0 B767.0 (w1149.0) link-anchor markers(4): ["(יא)" class=link-anchor-0 scale=0.88 raised=no(baseline), "[ז]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יג]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc:   overlay paragraph rect=L28.0 T771.0 R1177.0 B809.0 (w1149.0) link-anchor markers(4): ["י" class=link-anchor-4 scale=0.68 raised=yes, "[ח]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(יד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[יד]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc: on-screen paragraphs with link-anchor overlay markers=8
after/sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc window=1280x800 view=1280x800 dpr=1.0
sa_oc_daf: TogglePageShapeView(true) -> showPageShapeView=true selectedIndex=null visibleIndices=[4, 5]
sa_oc_daf: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05057964270540393) showPageShapeView=true showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2859
sa_oc_daf:   line 4 anchors=25
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[א]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @10
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[א]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @10
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @27
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @40
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ב]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @40
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(א)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @40
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(ב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @55
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @55
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ב]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @55
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @89
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(ג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @115
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @115
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @162
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(ב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @589
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @589
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(ד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @602
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @602
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @602
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @628
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(ג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @678
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(ה)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @701
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @701
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ה]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @701
sa_oc_daf:   line 5 anchors=4
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(ד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(ו)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @95
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ו]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @95
sa_oc_daf:   line 6 anchors=6
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(ז)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @22
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @22
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(ה)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @41
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @41
sa_oc_daf:   line 7 anchors=6
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ג]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @4
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(ו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @8
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(ח)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @20
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[ח]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @20
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(יב)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @34
sa_oc_daf:   line 8 anchors=17
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(ט)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @13
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ד]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @13
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(יג)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @13
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(ז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @16
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @30
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @43
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(ח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @49
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(י)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @60
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(יד)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @60
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[י]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @60
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(טו)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @67
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ה]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @83
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(יא)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @139
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(ט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @139
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(טז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @139
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יא]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @139
sa_oc_daf:   line 9 anchors=5
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ו]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @27
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(יב)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @31
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(י)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @31
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(יז)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @31
sa_oc_daf:   line 10 anchors=5
sa_oc_daf:     מגן אברהם => class=link-anchor-0 text="(יא)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @28
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ז]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @106
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(יח)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @110
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(יג)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @115
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יג]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @115
sa_oc_daf:   line 11 anchors=6
sa_oc_daf:     באר הגולה על שולחן ערוך אורח חיים => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @4
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(יט)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @9
sa_oc_daf:     טורי זהב על שולחן ערוך אורח חיים => class=link-anchor-1 text="[ח]" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=[x] bold=false) @20
sa_oc_daf:     באר היטב אורח חיים => class=link-anchor-2 text="(יד)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=false) @23
sa_oc_daf:     משנה ברורה => class=link-anchor-0 text="(כ)" (tier=primary scale=0.88 opacity=0.85 raised=false delimiter=(x) bold=false) @23
sa_oc_daf:     שערי תשובה על שולחן ערוך אורח חיים => class=link-anchor-3 text="[יד]" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=[x] bold=false) @23
sa_oc_daf:   overlay paragraph rect=L242.0 T120.7 R951.0 B500.7 (w709.1) link-anchor markers(17): ["א" class=link-anchor-4 scale=0.68 raised=yes, "[א]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[א]" class=link-anchor-3 scale=0.76 raised=no(baseline), "ב" class=link-anchor-4 scale=0.68 raised=yes, "[ב]" class=link-anchor-1 scale=0.88 raised=no(baseline), "(א)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ב]" class=link-anchor-3 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ג]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ב)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ד]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline), "(ג)" class=link-anchor-0 scale=0.7333333333333334 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.6333333333333334 raised=no(baseline), "[ה]" class=link-anchor-3 scale=0.6333333333333334 raised=no(baseline)]
sa_oc_daf:   overlay paragraph rect=L242.0 T504.7 R951.0 B618.7 (w709.1) link-anchor markers(4): ["ג" class=link-anchor-4 scale=0.68 raised=yes, "(ד)" class=link-anchor-0 scale=0.88 raised=no(baseline), "(ו)" class=link-anchor-2 scale=0.76 raised=no(baseline), "[ו]" class=link-anchor-3 scale=0.76 raised=no(baseline)]
sa_oc_daf: on-screen paragraphs with link-anchor overlay markers=2
after/sa_oc_daf navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc_daf navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc_daf window=1280x800 view=1280x800 dpr=1.0
sa_oc_daf: page-shape view turned off again (resets the saved preference)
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
mb:   overlay paragraph rect=L440.0 T194.5 R1173.0 B422.5 (w733.0) link-anchor markers(1): ["(א)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
mb:   overlay paragraph rect=L440.0 T426.5 R1173.0 B958.5 (w733.0) link-anchor markers(4): ["(ב)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ג)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ד)" class=link-anchor-2 scale=0.76 raised=no(baseline), "(ה)" class=link-anchor-2 scale=0.76 raised=no(baseline)]
mb: on-screen paragraphs with link-anchor overlay markers=2
after/mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mb window=1280x800 view=1280x800 dpr=1.0
book "משנה ברכות": matches=1 ids=[40]
mishna: activeCommentators(before)=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות, בועז על משנה ברכות]
mishna: availableCommentators=13 matching=[בועז על משנה ברכות, יכין ברכות]
mishna: activeCommentators(now)=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות, בועז על משנה ברכות] links loaded=2243
mishna: book="משנה ברכות" top line index=1 anchor=ReadingAnchor(1+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2243
mishna:   line 1 anchors=0
mishna:   line 2 anchors=11
mishna:     יכין ברכות => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @22
mishna:     יכין ברכות => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @82
mishna:     יכין ברכות => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @104
mishna:     יכין ברכות => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @141
mishna:     יכין ברכות => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @265
mishna:     יכין ברכות => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @351
mishna:     יכין ברכות => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @424
mishna:     יכין ברכות => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @567
mishna:     יכין ברכות => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @619
mishna:     יכין ברכות => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @691
mishna:     יכין ברכות => class=link-anchor-4 text="יא" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @737
mishna:   line 3 anchors=7
mishna:     יכין ברכות => class=link-anchor-4 text="יג" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @85
mishna:     יכין ברכות => class=link-anchor-4 text="יד" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @138
mishna:     יכין ברכות => class=link-anchor-4 text="טו" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @151
mishna:     יכין ברכות => class=link-anchor-4 text="טז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @217
mishna:     יכין ברכות => class=link-anchor-4 text="יז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @277
mishna:     יכין ברכות => class=link-anchor-4 text="יח" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @319
mishna:     יכין ברכות => class=link-anchor-4 text="יט" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @349
mishna:   line 4 anchors=6
mishna:     יכין ברכות => class=link-anchor-4 text="כ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @68
mishna:     דברים => class=link-anchor-14 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @105
mishna:     יכין ברכות => class=link-anchor-4 text="כא" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @140
mishna:     יכין ברכות => class=link-anchor-4 text="כב" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @195
mishna:     יכין ברכות => class=link-anchor-4 text="כג" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @290
mishna:     יכין ברכות => class=link-anchor-4 text="כד" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @366
mishna:   line 5 anchors=11
mishna:     יכין ברכות => class=link-anchor-4 text="כו" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @14
mishna:     יכין ברכות => class=link-anchor-4 text="כז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @43
mishna:     יכין ברכות => class=link-anchor-4 text="כח" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @63
mishna:     יכין ברכות => class=link-anchor-4 text="כט" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @94
mishna:     יכין ברכות => class=link-anchor-4 text="ל" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @118
mishna:     יכין ברכות => class=link-anchor-4 text="לא" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @134
mishna:     יכין ברכות => class=link-anchor-4 text="לב" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @150
mishna:     יכין ברכות => class=link-anchor-4 text="לג" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @181
mishna:     יכין ברכות => class=link-anchor-4 text="לד" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @207
mishna:     יכין ברכות => class=link-anchor-4 text="לה" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @256
mishna:     יכין ברכות => class=link-anchor-4 text="לו" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @310
mishna:   line 6 anchors=6
mishna:     יכין ברכות => class=link-anchor-4 text="לז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @35
mishna:     יכין ברכות => class=link-anchor-4 text="לח" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @123
mishna:     יכין ברכות => class=link-anchor-4 text="לט" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @139
mishna:     דברים => class=link-anchor-14 text="(א)" (tier=secondary scale=0.76 opacity=0.75 raised=false delimiter=(x) bold=true) @228
mishna:     יכין ברכות => class=link-anchor-4 text="מ" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @370
mishna:     יכין ברכות => class=link-anchor-4 text="מא" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @476
mishna:   line 7 anchors=0
mishna:   line 8 anchors=10
mishna:     יכין ברכות => class=link-anchor-4 text="א" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @26
mishna:     יכין ברכות => class=link-anchor-4 text="ב" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @55
mishna:     יכין ברכות => class=link-anchor-4 text="ג" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @75
mishna:     יכין ברכות => class=link-anchor-4 text="ד" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @119
mishna:     יכין ברכות => class=link-anchor-4 text="ה" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @127
mishna:     יכין ברכות => class=link-anchor-4 text="ו" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @146
mishna:     יכין ברכות => class=link-anchor-4 text="ז" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @156
mishna:     יכין ברכות => class=link-anchor-4 text="ח" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @197
mishna:     יכין ברכות => class=link-anchor-4 text="ט" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @267
mishna:     יכין ברכות => class=link-anchor-4 text="י" (tier=tertiary scale=0.68 opacity=0.7 raised=true delimiter=x bold=false) @397
mishna:   overlay paragraph rect=L28.0 T190.9 R1177.0 B380.9 (w1149.0) link-anchor markers(11): ["א" class=link-anchor-4 scale=0.68 raised=yes, "ב" class=link-anchor-4 scale=0.68 raised=yes, "ג" class=link-anchor-4 scale=0.68 raised=yes, "ד" class=link-anchor-4 scale=0.68 raised=yes, "ה" class=link-anchor-4 scale=0.68 raised=yes, "ו" class=link-anchor-4 scale=0.68 raised=yes, "ז" class=link-anchor-4 scale=0.68 raised=yes, "ח" class=link-anchor-4 scale=0.68 raised=yes, "ט" class=link-anchor-4 scale=0.68 raised=yes, "י" class=link-anchor-4 scale=0.68 raised=yes, "יא" class=link-anchor-4 scale=0.68 raised=yes]
mishna:   overlay paragraph rect=L28.0 T384.9 R1177.0 B460.9 (w1149.0) link-anchor markers(7): ["יג" class=link-anchor-4 scale=0.68 raised=yes, "יד" class=link-anchor-4 scale=0.68 raised=yes, "טו" class=link-anchor-4 scale=0.68 raised=yes, "טז" class=link-anchor-4 scale=0.68 raised=yes, "יז" class=link-anchor-4 scale=0.68 raised=yes, "יח" class=link-anchor-4 scale=0.68 raised=yes, "יט" class=link-anchor-4 scale=0.68 raised=yes]
mishna:   overlay paragraph rect=L28.0 T464.9 R1177.0 B617.0 (w1149.0) link-anchor markers(5): ["כ" class=link-anchor-4 scale=0.68 raised=yes, "כא" class=link-anchor-4 scale=0.68 raised=yes, "כב" class=link-anchor-4 scale=0.68 raised=yes, "כג" class=link-anchor-4 scale=0.68 raised=yes, "כד" class=link-anchor-4 scale=0.68 raised=yes]
mishna:   overlay paragraph rect=L28.0 T621.0 R1177.0 B697.0 (w1149.0) link-anchor markers(11): ["כו" class=link-anchor-4 scale=0.68 raised=yes, "כז" class=link-anchor-4 scale=0.68 raised=yes, "כח" class=link-anchor-4 scale=0.68 raised=yes, "כט" class=link-anchor-4 scale=0.68 raised=yes, "ל" class=link-anchor-4 scale=0.68 raised=yes, "לא" class=link-anchor-4 scale=0.68 raised=yes, "לב" class=link-anchor-4 scale=0.68 raised=yes, "לג" class=link-anchor-4 scale=0.68 raised=yes, "לד" class=link-anchor-4 scale=0.68 raised=yes, "לה" class=link-anchor-4 scale=0.68 raised=yes, "לו" class=link-anchor-4 scale=0.68 raised=yes]
mishna:   overlay paragraph rect=L28.0 T701.0 R1177.0 B815.0 (w1149.0) link-anchor markers(5): ["לז" class=link-anchor-4 scale=0.68 raised=yes, "לח" class=link-anchor-4 scale=0.68 raised=yes, "לט" class=link-anchor-4 scale=0.68 raised=yes, "מ" class=link-anchor-4 scale=0.68 raised=yes, "מא" class=link-anchor-4 scale=0.68 raised=yes]
mishna: on-screen paragraphs with link-anchor overlay markers=5
after/mishna navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mishna: live tip card visible -> dismissed
pre-shot mishna navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mishna window=1280x800 view=1280x800 dpr=1.0
book "ברכות": matches=1 ids=[103]
gemara: book="ברכות" top line index=1 anchor=ReadingAnchor(1+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3637
gemara:   line 1 anchors=0
gemara:   line 2 anchors=0
gemara:   line 3 anchors=0
gemara:   line 4 anchors=0
gemara:   line 5 anchors=0
gemara:   line 6 anchors=0
gemara:   line 7 anchors=0
gemara:   line 8 anchors=0
gemara: on-screen paragraphs with link-anchor overlay markers=0
after/gemara navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot gemara navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready gemara window=1280x800 view=1280x800 dpr=1.0
finished
```
watch.log:
```
08:45:22 watching /tmp/shots_after
08:46:19 captured sa_oc wid=8388611 size=1280x800
08:46:30 captured sa_oc_daf wid=8388611 size=1280x800
08:46:47 captured mb wid=8388611 size=1280x800
08:47:02 captured mishna wid=8388611 size=1280x800
08:47:15 captured gemara wid=8388611 size=1280x800
08:47:15 finished
```
## Test file (local only, integration_test/shots_4394d2_test.dart)
```dart
// Local-only helper for the #4394 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_4394d2_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<dev|r1|after>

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

  testWidgets('commentary marker tiers (#4394 round 2) $_phase', timeout: Timeout.none, (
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
          'matching=${st.availableCommentators.where((t) => prefixes.any((p) => t == p || t.startsWith('$p '))).toList()}');
      final want = <String>[...st.activeCommentators];
      for (final t in st.availableCommentators) {
        if (prefixes.any((p) => t == p || t.startsWith('$p ')) && !want.contains(t)) want.add(t);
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

    // a. שולחן ערוך אורח חיים סימן א
    final sa = pick('שולחן ערוך, אורח חיים', 382);
    await capture('sa_oc', sa, 3, const ['מגן אברהם', 'טורי זהב', 'באר היטב', 'שערי תשובה', 'באר הגולה', 'משנה ברורה']);
    // a2. the same in page-shape view
    {
      final tab = tabs.state.tabs.last as TextBookTab;
      tab.lines.scrollToLineOnNextAttach(4);
      tab.bloc.add(const TogglePageShapeView(true));
      await _pumpFor(tester, const Duration(seconds: 8));
      final st = tab.bloc.state as TextBookLoaded;
      _note('sa_oc_daf: TogglePageShapeView(true) -> showPageShapeView=${st.showPageShapeView} '
          'selectedIndex=${st.selectedIndex} visibleIndices=${st.visibleIndices.take(6).toList()}');
      if (st.showPageShapeView) {
        logMarkers('sa_oc_daf', tab);
        _uiCheck('$_phase/sa_oc_daf');
        await _shot(tester, 'sa_oc_daf');
      } else {
        _note('sa_oc_daf: page-shape view not available, skipped');
      }
      tab.bloc.add(const TogglePageShapeView(false));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('sa_oc_daf: page-shape view turned off again (resets the saved preference)');
    }
    // b. משנה ברורה סימן א with שער הציון
    await capture('mb', pick('משנה ברורה', 3860), 28, const ['שער הציון']);
    // c. משנה ברכות פרק א
    await capture('mishna', pick('משנה ברכות', 40), 1, const ['יכין', 'בועז']);
    // d. ברכות ב. — the book's usual view (no view toggles)
    {
      final b = pick('ברכות', 103);
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      final tab = TextBookTab(book: b, index: 1);
      tabs.add(AddTab(tab));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded,
          timeout: const Duration(minutes: 2));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 8));
      logMarkers('gemara', tab);
      _uiCheck('$_phase/gemara');
      await _shot(tester, 'gemara');
    }
    File('$_dir/finished.txt').writeAsStringSync('ok');
    _note('finished');
  });
}
```
