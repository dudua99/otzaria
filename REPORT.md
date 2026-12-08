DONE

# Real-app screenshots for #4394 (feat/commentary-marker-tiers-4394, 4c2395cab) — Linux

Real Otzaria Linux desktop binary (`flutter test integration_test/shots_4394d_test.dart -d linux`), Xvfb :99 + openbox, window captured by shot_watch.sh (ImageMagick import). No widget-test rendering.

## Environment
Same machine/session as prbody/6751b-shots: Ubuntu 24.04.5 native x86_64, Flutter 3.50.1, rustc 1.97.0, clang 14, WPE SDK 2.48.7 + lunar libs + libjpeg62, he_IL.UTF-8, RUST_BACKTRACE unset. Library v41-20261126162443 (DB + index, sha256 verified).

## Code
- BEFORE = upstream/dev 3c7da6fac43bc406153ac0f0c92f6a22b4b648d4 (worktree /home/user/shots_before)
- AFTER = 4c2395cab (= dev 3c7da6fac + test 7288d6d18 + fix 4c2395cab), worktree /home/user/shots_after4394
- Window 1280x800, DPR 1.0, Hebrew UI, light theme, DEBUG banner off, tour skipped, auto-index off, font size 25 (default).

## What the test does (identical in both phases)
Each capture: close all tabs, open a TextBookTab at a line index, force the regular view (TogglePageShapeView(false) if a saved preference had it on), close the nav pane, then add the needed commentators to the tab's active list with UpdateCommentators(active + matching available titles, isUserAction: true) and wait 8 s for the links to reload. The book's own split view (commentaries column at the left) stays as the app opens it (showSplitView=true).
- Commentators: SA OC already had מגן אברהם, ט"ז, באר הגולה active. I added באר היטב אורח חיים, משנה ברורה and שערי תשובה (the BEFORE run did this; it is saved per book, so in AFTER they were already active at the start). MB: שער הציון was already active. Mishna: יכין ברכות was active and I added בועז על משנה ברכות.
- For each capture the log lists the first 8 lines from the top line. For every anchored link (anchorStart != null) it logs: commentator (path2), class link-anchor-N (anchorStyleIndexByCommentator), text (anchorMarkerText) and the variant (BEFORE: bold/italic/rashi/delimiter, scale 0.7, every marker raised by 0.4; AFTER: tier/scale/opacity/raised/rashi). After that it lists each on-screen RaisedMarkerOverlay paragraph with the link-anchor markers it actually paints: text, class, scale, and raised or baseline.

## Captures
- sa_oc: שולחן ערוך, אורח חיים, opened at line 3 (סימן א heading; סעיפים א-ז visible). Markers of all five commentators asked for are on screen, plus משנה ברורה.
- sa_oc_daf: the same book and position in page-shape view (צורת הדף; TogglePageShapeView(true) -> showPageShapeView=true, visibleIndices [4,5]). I turned page-shape off again afterwards so the saved preference is reset.
- mb: משנה ברורה, line 28 (סימן א, ס"ק א-ה). It shows the שער הציון markers.
- mishna: משנה ברכות, line 1 (פרק א). **There are no יכין/בועז markers. The v41 library has no word anchors for them.** In seforim.db, links משנה ברכות(40) -> יכין ברכות(797) = 301 and -> בועז על משנה ברכות(1310) = 38, and every one of them has 0 rows in link_anchor and 0 in link_range. Across the whole DB, יכין/בועז anchors exist only on links from the יכין/בועז books themselves (e.g. יכין טהרות -> itself), never on a Mishna base text. The only anchors in משנה ברכות are Tanakh ones (דברים at lines 4 and 6), and they are not in the visible part. BEFORE and AFTER are pixel-identical (compare -metric AE = 0).
- gemara: ברכות (Bavli, id 103), line 1 (ב.), as it opens (regular view, split view). No link-anchor markers on screen. BEFORE and AFTER are pixel-identical (AE = 0), so nothing regressed.

## Summary of the logged markers (on screen)
| capture | BEFORE | AFTER |
|---|---|---|
| sa_oc | באר הגולה [א] link-anchor-8 (bold+italic, []); ט"ז (א) link-anchor-1 (italic); מגן אברהם [א] link-anchor-6 (bold, []); באר היטב (א) link-anchor-4 (Rashi bold); שערי תשובה {א} link-anchor-13 (Rashi, {}); משנה ברורה {א} link-anchor-12 (bold+italic, {}). All scale 0.7, all raised. 8 paragraphs, 25 markers in סעיף א | באר הגולה "א" link-anchor-4 tertiary 0.68 raised; ט"ז "א" link-anchor-1 primary Rashi 0.88 baseline; מגן אברהם "א" link-anchor-0 primary square 0.88 baseline; משנה ברורה "א" link-anchor-0 primary square 0.88 baseline; באר היטב "א" link-anchor-2 secondary square 0.76 baseline; שערי תשובה "א" link-anchor-3 secondary Rashi 0.76 baseline |
| sa_oc_daf | same classes/texts as sa_oc (2 paragraphs on screen, 25+4 markers) | same as sa_oc AFTER |
| mb | שער הציון (א)..(ה) link-anchor-1 (italic), 0.7 raised (5 on screen) | שער הציון "א".."ה" link-anchor-2 secondary square 0.76 baseline |
| mishna | none on screen (only דברים {א} link-anchor-11 in the 8 logged lines, off screen) | none on screen (דברים "א" link-anchor-2 secondary, off screen) |
| gemara | none | none |

### Findings for the reviewer
- **מגן אברהם and משנה ברורה look the same in SA OC.** In AFTER both get class link-anchor-0 (primary, square), so on the same SA OC line their markers cannot be told apart. In סעיף א, "א" of מגן אברהם at @40 and the משנה ברורה letters sit side by side. In BEFORE they were [א] (bold) vs {א} (bold+italic).
- **שער הציון and the SA links look the same in MB.** In משנה ברורה, the logged anchors from "שולחן ערוך, אורח חיים" (an unknown commentator, so secondary; square by the name hash) get link-anchor-2, the same class as שער הציון. Those SA anchors sit at @0 of the line and did not appear in the on-screen overlay list; only the שער הציון markers did.
- **Mishna:** see above. This is a library-data gap, so the request "show יכין/בועז" cannot be met with v41.

## PNGs (qa-shots/4394d-real 18e9bc8f23f2036dd5e4636e72f1783e3ea640a2)
```
after_gemara.png 1280x800 187177B
after_mb.png 1280x800 268284B
after_mishna.png 1280x800 235948B
after_sa_oc.png 1280x800 212259B
after_sa_oc_daf.png 1280x800 230613B
before_gemara.png 1280x800 187177B
before_mb.png 1280x800 269733B
before_mishna.png 1280x800 235948B
before_sa_oc.png 1280x800 233642B
before_sa_oc_daf.png 1280x800 237277B
mb_before_after.png 1208x240 61892B
mishna_before_after.png 1208x240 19141B
sa_oc_before_after.png 1208x240 80398B
```
Crops (BEFORE left | 8px grey | AFTER right): sa_oc 600x240+577+165, mb 600x240+573+190, mishna 600x240+577+110 (the mishna crop is identical on both sides because nothing changed).
Pixel difference BEFORE vs AFTER (compare -metric AE): sa_oc 117180, sa_oc_daf 66528, mb 14913, mishna 0, gemara 0.

## [SHOTS] log — before
```
phase=before lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
before/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
sa_oc: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים]
sa_oc: availableCommentators=30 matching=[באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2699
sa_oc: book="שולחן ערוך, אורח חיים" top line index=3 anchor=ReadingAnchor(3+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2699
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
before/sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc window=1280x800 view=1280x800 dpr=1.0
sa_oc_daf: TogglePageShapeView(true) -> showPageShapeView=true selectedIndex=null visibleIndices=[4, 5]
sa_oc_daf: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05057964270540393) showPageShapeView=true showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2699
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
before/sa_oc_daf navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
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
before/mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mb window=1280x800 view=1280x800 dpr=1.0
book "משנה ברכות": matches=1 ids=[40]
mishna: activeCommentators(before)=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות]
mishna: availableCommentators=13 matching=[בועז על משנה ברכות, יכין ברכות]
mishna: activeCommentators(now)=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות, בועז על משנה ברכות] links loaded=2252
mishna: book="משנה ברכות" top line index=1 anchor=ReadingAnchor(1+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2252
mishna:   line 1 anchors=0
mishna:   line 2 anchors=0
mishna:   line 3 anchors=0
mishna:   line 4 anchors=1
mishna:     דברים => class=link-anchor-11 text="{א}" (bold=false italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @105
mishna:   line 5 anchors=0
mishna:   line 6 anchors=1
mishna:     דברים => class=link-anchor-11 text="{א}" (bold=false italic=true rashi=false delimiter={x} scale=0.7 raised=true(all, factor 0.4)) @228
mishna:   line 7 anchors=0
mishna:   line 8 anchors=0
mishna: on-screen paragraphs with link-anchor overlay markers=0
before/mishna navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mishna navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mishna window=1280x800 view=1280x800 dpr=1.0
book "ברכות": matches=1 ids=[103]
gemara: book="ברכות" top line index=1 anchor=ReadingAnchor(1+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3642
gemara:   line 1 anchors=0
gemara:   line 2 anchors=0
gemara:   line 3 anchors=0
gemara:   line 4 anchors=0
gemara:   line 5 anchors=0
gemara:   line 6 anchors=0
gemara:   line 7 anchors=0
gemara:   line 8 anchors=0
gemara: on-screen paragraphs with link-anchor overlay markers=0
before/gemara navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot gemara navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready gemara window=1280x800 view=1280x800 dpr=1.0
finished
```
## watch.log before
```
14:19:52 watching /tmp/shots_4394d_before
14:21:03 captured sa_oc wid=8388611 size=1280x800
14:21:14 captured sa_oc_daf wid=8388611 size=1280x800
14:21:31 captured mb wid=8388611 size=1280x800
14:21:53 captured mishna wid=8388611 size=1280x800
14:22:06 captured gemara wid=8388611 size=1280x800
14:22:07 finished
```
## [SHOTS] log — after
```
phase=after lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he dark=false autoIndex=false
after/startup navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
book "שולחן ערוך, אורח חיים": matches=1 ids=[382]
sa_oc: activeCommentators(before)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: availableCommentators=30 matching=[באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, טורי זהב על שולחן ערוך אורח חיים, מגן אברהם, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים]
sa_oc: activeCommentators(now)=[מגן אברהם, טורי זהב על שולחן ערוך אורח חיים, באר הגולה על שולחן ערוך אורח חיים, באר היטב אורח חיים, משנה ברורה, שערי תשובה על שולחן ערוך אורח חיים] links loaded=2699
sa_oc: book="שולחן ערוך, אורח חיים" top line index=3 anchor=ReadingAnchor(3+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2699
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
after/sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot sa_oc navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready sa_oc window=1280x800 view=1280x800 dpr=1.0
sa_oc_daf: TogglePageShapeView(true) -> showPageShapeView=true selectedIndex=null visibleIndices=[4, 5]
sa_oc_daf: book="שולחן ערוך, אורח חיים" top line index=4 anchor=ReadingAnchor(4+0.0 @ 0.05057964270540393) showPageShapeView=true showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2699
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
after/mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mb navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mb window=1280x800 view=1280x800 dpr=1.0
book "משנה ברכות": matches=1 ids=[40]
mishna: activeCommentators(before)=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות, בועז על משנה ברכות]
mishna: availableCommentators=13 matching=[בועז על משנה ברכות, יכין ברכות]
mishna: activeCommentators(now)=[ברטנורא על משנה ברכות, תוספות יום טוב על משנה ברכות, יכין ברכות, בועז על משנה ברכות] links loaded=2252
mishna: book="משנה ברכות" top line index=1 anchor=ReadingAnchor(1+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=2252
mishna:   line 1 anchors=0
mishna:   line 2 anchors=0
mishna:   line 3 anchors=0
mishna:   line 4 anchors=1
mishna:     דברים => class=link-anchor-3 text="א" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @105
mishna:   line 5 anchors=0
mishna:   line 6 anchors=1
mishna:     דברים => class=link-anchor-3 text="א" (tier=secondary scale=0.76 opacity=0.75 raised=false rashi=true) @228
mishna:   line 7 anchors=0
mishna:   line 8 anchors=0
mishna: on-screen paragraphs with link-anchor overlay markers=0
after/mishna navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
pre-shot mishna navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready mishna window=1280x800 view=1280x800 dpr=1.0
book "ברכות": matches=1 ids=[103]
gemara: book="ברכות" top line index=1 anchor=ReadingAnchor(1+0.0 @ 0.05007153075822604) showPageShapeView=false showFixedPageView=false showSplitView=true showLeftPane=false showAnchorMarkers=true fontSize=25.0 links loaded=3642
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
## watch.log after
```
14:22:11 watching /tmp/shots_4394d_after
14:25:25 captured sa_oc wid=8388611 size=1280x800
14:25:36 captured sa_oc_daf wid=8388611 size=1280x800
14:25:54 captured mb wid=8388611 size=1280x800
14:26:08 captured mishna wid=8388611 size=1280x800
14:26:22 captured gemara wid=8388611 size=1280x800
14:26:22 finished
```
## What did not go as planned
- 1st BEFORE run crashed in my logging helper: on a dynamic receiver, Enum.name is an extension and is not found. Fixed; not used.
- 2nd BEFORE run: SA OC had only מגן אברהם/ט"ז/באר הגולה active, so the באר היטב/שערי תשובה/משנה ברורה markers were missing. I added the UpdateCommentators step and re-ran. The logs above are from the final test file, which both phases used.
- In the BEFORE logging helper, 'raised=true(all, factor 0.4)' is a description of dev's behaviour (every marker raised by kRaisedMarkerRaiseFactor). It is not read from the render object.

## Test file (local only, integration_test/shots_4394d_test.dart)
```dart
// Local-only helper for the #4394 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_4394d_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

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
    final dynamic t = v.tier;
    return 'tier=${t.toString().split(".").last} scale=${t.scale} opacity=${t.opacity} raised=${t.raised} rashi=${v.rashiScript}';
  } catch (_) {
    return 'bold=${v.bold} italic=${v.italic} rashi=${v.rashiScript} delimiter=${v.delimiter.open}x${v.delimiter.close} '
        'scale=$kLinkAnchorMarkerScale raised=true(all, factor $kRaisedMarkerRaiseFactor)';
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('commentary marker tiers (#4394) $_phase', timeout: Timeout.none, (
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
