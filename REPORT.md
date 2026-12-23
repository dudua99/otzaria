DONE

# Real-app shots 7421s, second run (supplement to prbody/7421s-shots): Tur sections, tooltip size and position

Duplicate note: this item was claimed twice under different keys (claim/fix-7421s by another worker, claim/shots-7421s by this run, 06:47Z). The other run (prbody/7421s-shots, qa-shots/7421s-real @ f7a58962f) measured Mishneh Torah, where a 2000-char section is ~19 lines (~370 px) and always fits on screen. This run measured the Tur (אורח חיים), where every seif is its own source line: a 2000-char section is 31-32 lines (~600 px), and with the row in the middle of the window the box is placed below the row and 323-392 px of it are cut off at the bottom of the window. Both are correct for their book; the reply must not say 'always stays on screen'. REPLY.md here is an addendum to the other run's REPLY.

## Environment
Fresh container, Ubuntu 24.04.5 native, 4 CPU, 15 GB RAM, Flutter 3.50.1 (storage.googleapis.com), rustup stable preinstalled, WPE runtime SDK 2.48.7 (sha-verified script, release-URL fallback) + lunar libicu72 72.1-3ubuntu2 (main) / libavif15 0.11.1-1ubuntu2 + libdav1d6 1.0.0-2 (universe pool, not main) + libjpeg.so.62 from libjpeg-turbo 2.1.5 (WITH_SIMD=OFF), clang-14, he_IL.UTF-8, Xvfb 1920x1080 + openbox, RUST_BACKTRACE unset. Font: NotoSansHebrew-Regular.ttf. DPR 1.0, window at (0,0).
Note: prepare_native_build_dependencies.py no longer writes CMAKE_INSTALL_PREFIX into the cache; a line pointing at build/linux/x64/debug/bundle was appended before the first build (worked).
Library v41-20261126162443: DB parts 9ab3a8f4… ae0cd413…, joined f768b8f8… verified; index parts 7420c6d0… bcaaf635…, archive 2f5dbbec… verified, installed in ~/.local/share/otzaria/index.

## Code
upstream/dev 5d9aabf7e891ddc40b317fd2a3ad27dcf9ba945d + the 4 PR commits cherry-picked cleanly (3ab72f833 2f1c61d6c 62d237a9f 1a0dfb7ec → local 8820ed0d0, never pushed). AFTER only (the task asks for the PR's behaviour). No app code changed.

## Method
Tur, chapter אורח חיים (698 sections). The full text comes from DataRepository.getBookText + splitContentLines (the bloc content is windowed: at open only 181 of 7874 lines were non-empty), sections end at the next section-1 or chapterEndLineIndex (1440), tooltip text = the PR's sectionFullText. 138 of 698 sections are cut. Picked: (1) the longest section by raw length: סימן שא → 2001 chars incl. '…'; (2) the longest that is not cut: סימן תקב → 1991 chars. For each shot: TextBookTab at the section line+1, CommentatorsTab(sourceTab) added, nav pane toggled open, tree scrolled until the row is built, then the row put in the middle (alignment 0.5) or at the bottom edge (1.0) of the tree viewport, synthetic mouse pointer moved onto the row centre, 1.5 s wait. In every shot the row's own Tooltip message equals the full-content text (logged 'same as full-content section text=true'), exactly one tooltip popup is in the overlay (logged before each shot) and none is left after leaving. Harness dismisses the 'הידעת?' live tips (TourCubit.dismissAllLiveTips) — in an earlier attempt one popped up over the tree at 1024x700 and hid the row. Tour skipped, auto index update off, light theme.

## Result (render-tree numbers, logical px)
```
1280x800_1_cut: screen=1280x800 row=(919,490 189x20; bottom=510) mouse=(1014,500)
1280x800_1_cut: tooltip box=(782,524 464x599; bottom=1123) text=(791,529 446x589; bottom=1118) lines=31 chars=2001
1280x800_1_cut: leaves screen: top<0=false bottom>800=true left<0=false right>1280=false; hidden px=323
1280x800_1_cut: covers row=false covers mouse=false; share of screen height=34.5% area=27.1%
1280x800_2_longest_not_cut: screen=1280x800 row=(919,490 189x20; bottom=510) mouse=(1014,500)
1280x800_2_longest_not_cut: tooltip box=(782,524 464x618; bottom=1142) text=(791,529 446x608; bottom=1137) lines=32 chars=1991
1280x800_2_longest_not_cut: leaves screen: top<0=false bottom>800=true left<0=false right>1280=false; hidden px=342
1280x800_2_longest_not_cut: covers row=false covers mouse=false; share of screen height=34.5% area=28.0%
1280x800_3_cut_row_at_bottom: screen=1280x800 row=(919,780 189x20; bottom=800) mouse=(1014,790)
1280x800_3_cut_row_at_bottom: tooltip box=(782,167 464x599; bottom=766) text=(791,172 446x589; bottom=761) lines=31 chars=2001
1280x800_3_cut_row_at_bottom: leaves screen: top<0=false bottom>800=false left<0=false right>1280=false; hidden px=0
1280x800_3_cut_row_at_bottom: covers row=false covers mouse=false; share of screen height=74.9% area=27.1%
1024x700_1_cut: screen=1024x700 row=(663,440 189x20; bottom=460) mouse=(758,450)
1024x700_1_cut: tooltip box=(526,474 464x599; bottom=1073) text=(535,479 446x589; bottom=1068) lines=31 chars=2001
1024x700_1_cut: leaves screen: top<0=false bottom>700=true left<0=false right>1024=false; hidden px=373
1024x700_1_cut: covers row=false covers mouse=false; share of screen height=32.3% area=38.8%
1024x700_2_longest_not_cut: screen=1024x700 row=(663,440 189x20; bottom=460) mouse=(758,450)
1024x700_2_longest_not_cut: tooltip box=(526,474 464x618; bottom=1092) text=(535,479 446x608; bottom=1087) lines=32 chars=1991
1024x700_2_longest_not_cut: leaves screen: top<0=false bottom>700=true left<0=false right>1024=false; hidden px=392
1024x700_2_longest_not_cut: covers row=false covers mouse=false; share of screen height=32.3% area=40.0%
1024x700_3_cut_row_at_bottom: screen=1024x700 row=(663,680 189x20; bottom=700) mouse=(758,690)
1024x700_3_cut_row_at_bottom: tooltip box=(526,67 464x599; bottom=666) text=(535,72 446x589; bottom=661) lines=31 chars=2001
1024x700_3_cut_row_at_bottom: leaves screen: top<0=false bottom>700=false left<0=false right>1024=false; hidden px=0
1024x700_3_cut_row_at_bottom: covers row=false covers mouse=false; share of screen height=85.6% area=38.8%
```
Flutter Tooltip positioning confirmed by the numbers: verticalOffset 24 (row centre 500 → box top 524; row centre 790 → box bottom 766), margin 10; when the box fits neither above nor below, it goes below (preferBelow) and overflows the window.

## Images (qa-shots/7421s-real2 @ 8d08f804be5901ebf70cfe48220aaaa69f5f60f3)
```
7421s2_1024x700_1_cut.png 1024x700 195191 bytes https://raw.githubusercontent.com/dudua99/otzaria/8d08f804be5901ebf70cfe48220aaaa69f5f60f3/7421s2_1024x700_1_cut.png
7421s2_1024x700_2_longest_not_cut.png 1024x700 187758 bytes https://raw.githubusercontent.com/dudua99/otzaria/8d08f804be5901ebf70cfe48220aaaa69f5f60f3/7421s2_1024x700_2_longest_not_cut.png
7421s2_1024x700_3_cut_row_at_bottom.png 1024x700 255500 bytes https://raw.githubusercontent.com/dudua99/otzaria/8d08f804be5901ebf70cfe48220aaaa69f5f60f3/7421s2_1024x700_3_cut_row_at_bottom.png
7421s2_1280x800_1_cut.png 1280x800 252396 bytes https://raw.githubusercontent.com/dudua99/otzaria/8d08f804be5901ebf70cfe48220aaaa69f5f60f3/7421s2_1280x800_1_cut.png
7421s2_1280x800_2_longest_not_cut.png 1280x800 256827 bytes https://raw.githubusercontent.com/dudua99/otzaria/8d08f804be5901ebf70cfe48220aaaa69f5f60f3/7421s2_1280x800_2_longest_not_cut.png
7421s2_1280x800_3_cut_row_at_bottom.png 1280x800 307464 bytes https://raw.githubusercontent.com/dudua99/otzaria/8d08f804be5901ebf70cfe48220aaaa69f5f60f3/7421s2_1280x800_3_cut_row_at_bottom.png
```

## What did not go as planned
- Several harness iterations before the final run (lazy tree list not built → scroll loop; last section of the chapter first computed to the end of the book; Scrollable.ensureVisible lost the row at alignment 1.0 → manual jumpTo; at 1024x700 a 'הידעת?' live-tip card covered the row → dismissed). Only the final run (07:32-07:37Z) is used. 0 FLUTTER ERROR lines, no 'אינדוקס' text, nav labels Hebrew in every shot.
- Not covered: dark theme, PDF commentators tab.

## Full log of the final run
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
live tips dismissed via TourCubit
brightness=Brightness.light
books titled "טור": 1
full content lines=7874 windowed non-empty=261
chapter end line=1440
chapter "אורח חיים" children=698 lines=7874
sections cut=138 of 698; longest raw = "סימן שא" tooltip chars=2001; longest not cut = "סימן תקב" chars=1991
tabs=[טור, מפרשים | טור]
1280x800_1_cut: tree scrolled to 12500 of 50833
1280x800_1_cut: section "סימן שא" rows with this tooltip=1
1280x800_1_cut: tree viewport=(885,200 320x600; bottom=800) row before=(919,792 189x20; bottom=812) want top=490 found after=1
1280x800_1_cut: tooltip message chars=2001 same as full-content section text=true ends with …=true
1280x800_1_cut: row text="סימן שא"
1280x800_1_cut: screen=1280x800 row=(919,490 189x20; bottom=510) mouse=(1014,500)
1280x800_1_cut: tooltip box=(782,524 464x599; bottom=1123) text=(791,529 446x589; bottom=1118) lines=31 chars=2001
1280x800_1_cut: leaves screen: top<0=false bottom>800=true left<0=false right>1280=false; hidden px=323
1280x800_1_cut: covers row=false covers mouse=false; share of screen height=34.5% area=27.1%
1280x800_1_cut: overlay popups=["סימן שא
אם באתי לכתוב כל "(2001) (791,529 446x589; bottom=1118)]
1280x800_1_cut: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_1_cut window=1280x800
1280x800_1_cut: after leaving, overlay popups=[]
tabs=[טור, מפרשים | טור]
1280x800_2_longest_not_cut: tree scrolled to 21250 of 39262
1280x800_2_longest_not_cut: section "סימן תקב" rows with this tooltip=1
1280x800_2_longest_not_cut: tree viewport=(885,200 320x600; bottom=800) row before=(919,685 189x20; bottom=705) want top=490 found after=1
1280x800_2_longest_not_cut: tooltip message chars=1991 same as full-content section text=true ends with …=false
1280x800_2_longest_not_cut: row text="סימן תקב"
1280x800_2_longest_not_cut: screen=1280x800 row=(919,490 189x20; bottom=510) mouse=(1014,500)
1280x800_2_longest_not_cut: tooltip box=(782,524 464x618; bottom=1142) text=(791,529 446x608; bottom=1137) lines=32 chars=1991
1280x800_2_longest_not_cut: leaves screen: top<0=false bottom>800=true left<0=false right>1280=false; hidden px=342
1280x800_2_longest_not_cut: covers row=false covers mouse=false; share of screen height=34.5% area=28.0%
1280x800_2_longest_not_cut: overlay popups=["סימן תקב
[סעיף א] אין מוצ"(1991) (791,529 446x608; bottom=1137)]
1280x800_2_longest_not_cut: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_2_longest_not_cut window=1280x800
1280x800_2_longest_not_cut: after leaving, overlay popups=[]
tabs=[טור, מפרשים | טור]
1280x800_3_cut_row_at_bottom: tree scrolled to 12500 of 50833
1280x800_3_cut_row_at_bottom: section "סימן שא" rows with this tooltip=1
1280x800_3_cut_row_at_bottom: tree viewport=(885,200 320x600; bottom=800) row before=(919,792 189x20; bottom=812) want top=780 found after=1
1280x800_3_cut_row_at_bottom: tooltip message chars=2001 same as full-content section text=true ends with …=true
1280x800_3_cut_row_at_bottom: row text="סימן שא"
1280x800_3_cut_row_at_bottom: screen=1280x800 row=(919,780 189x20; bottom=800) mouse=(1014,790)
1280x800_3_cut_row_at_bottom: tooltip box=(782,167 464x599; bottom=766) text=(791,172 446x589; bottom=761) lines=31 chars=2001
1280x800_3_cut_row_at_bottom: leaves screen: top<0=false bottom>800=false left<0=false right>1280=false; hidden px=0
1280x800_3_cut_row_at_bottom: covers row=false covers mouse=false; share of screen height=74.9% area=27.1%
1280x800_3_cut_row_at_bottom: overlay popups=["סימן שא
אם באתי לכתוב כל "(2001) (791,172 446x589; bottom=761)]
1280x800_3_cut_row_at_bottom: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_3_cut_row_at_bottom window=1280x800
1280x800_3_cut_row_at_bottom: after leaving, overlay popups=[]
tabs=[טור, מפרשים | טור]
1024x700_1_cut: tree scrolled to 12750 of 50990
1024x700_1_cut: section "סימן שא" rows with this tooltip=1
1024x700_1_cut: tree viewport=(629,200 320x500; bottom=700) row before=(663,542 189x20; bottom=562) want top=440 found after=1
1024x700_1_cut: tooltip message chars=2001 same as full-content section text=true ends with …=true
1024x700_1_cut: row text="סימן שא"
1024x700_1_cut: screen=1024x700 row=(663,440 189x20; bottom=460) mouse=(758,450)
1024x700_1_cut: tooltip box=(526,474 464x599; bottom=1073) text=(535,479 446x589; bottom=1068) lines=31 chars=2001
1024x700_1_cut: leaves screen: top<0=false bottom>700=true left<0=false right>1024=false; hidden px=373
1024x700_1_cut: covers row=false covers mouse=false; share of screen height=32.3% area=38.8%
1024x700_1_cut: overlay popups=["סימן שא
אם באתי לכתוב כל "(2001) (535,479 446x589; bottom=1068)]
1024x700_1_cut: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_1_cut window=1024x700
1024x700_1_cut: after leaving, overlay popups=[]
tabs=[טור, מפרשים | טור]
1024x700_2_longest_not_cut: tree scrolled to 21250 of 39704
1024x700_2_longest_not_cut: section "סימן תקב" rows with this tooltip=1
1024x700_2_longest_not_cut: tree viewport=(629,200 320x500; bottom=700) row before=(663,685 189x20; bottom=705) want top=440 found after=1
1024x700_2_longest_not_cut: tooltip message chars=1991 same as full-content section text=true ends with …=false
1024x700_2_longest_not_cut: row text="סימן תקב"
1024x700_2_longest_not_cut: screen=1024x700 row=(663,440 189x20; bottom=460) mouse=(758,450)
1024x700_2_longest_not_cut: tooltip box=(526,474 464x618; bottom=1092) text=(535,479 446x608; bottom=1087) lines=32 chars=1991
1024x700_2_longest_not_cut: leaves screen: top<0=false bottom>700=true left<0=false right>1024=false; hidden px=392
1024x700_2_longest_not_cut: covers row=false covers mouse=false; share of screen height=32.3% area=40.0%
1024x700_2_longest_not_cut: overlay popups=["סימן תקב
[סעיף א] אין מוצ"(1991) (535,479 446x608; bottom=1087)]
1024x700_2_longest_not_cut: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_2_longest_not_cut window=1024x700
1024x700_2_longest_not_cut: after leaving, overlay popups=[]
tabs=[טור, מפרשים | טור]
1024x700_3_cut_row_at_bottom: tree scrolled to 12750 of 50990
1024x700_3_cut_row_at_bottom: section "סימן שא" rows with this tooltip=1
1024x700_3_cut_row_at_bottom: tree viewport=(629,200 320x500; bottom=700) row before=(663,542 189x20; bottom=562) want top=680 found after=1
1024x700_3_cut_row_at_bottom: tooltip message chars=2001 same as full-content section text=true ends with …=true
1024x700_3_cut_row_at_bottom: row text="סימן שא"
1024x700_3_cut_row_at_bottom: screen=1024x700 row=(663,680 189x20; bottom=700) mouse=(758,690)
1024x700_3_cut_row_at_bottom: tooltip box=(526,67 464x599; bottom=666) text=(535,72 446x589; bottom=661) lines=31 chars=2001
1024x700_3_cut_row_at_bottom: leaves screen: top<0=false bottom>700=false left<0=false right>1024=false; hidden px=0
1024x700_3_cut_row_at_bottom: covers row=false covers mouse=false; share of screen height=85.6% area=38.8%
1024x700_3_cut_row_at_bottom: overlay popups=["סימן שא
אם באתי לכתוב כל "(2001) (535,72 446x589; bottom=661)]
1024x700_3_cut_row_at_bottom: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_3_cut_row_at_bottom window=1024x700
1024x700_3_cut_row_at_bottom: after leaving, overlay popups=[]
finished
```
## watch.log
```
07:32:24 watching /home/user/work/shots_after
07:33:37 captured 1280x800_1_cut wid=8388611 size=1280x800
07:34:18 captured 1280x800_2_longest_not_cut wid=8388611 size=1280x800
07:34:50 captured 1280x800_3_cut_row_at_bottom wid=8388611 size=1280x800
07:35:23 captured 1024x700_1_cut wid=8388611 size=1024x700
07:36:02 captured 1024x700_2_longest_not_cut wid=8388611 size=1024x700
07:36:35 captured 1024x700_3_cut_row_at_bottom wid=8388611 size=1024x700
07:36:37 finished
```
