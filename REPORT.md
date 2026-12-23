DONE

# Real-app shots 7421t (Linux)

Environment: Ubuntu 24.04 native, 4 CPU, Flutter 3.50.1, rustup stable, WPE runtime SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5, WITH_SIMD=OFF), clang-14, he_IL.UTF-8, Xvfb 1920x1080 + openbox, NotoSansHebrew-Regular.ttf, DPR 1. RUST_BACKTRACE unset. CMAKE_INSTALL_PREFIX appended to the prepared CMakeCache.
Library v41-20261126162443: DB parts + joined f768b8f8… and index 2f5dbbec… sha256 verified.
BEFORE = 4472bf50c (previous PR head), AFTER = 22b15eebb (PR head now). Same worktree, same build dir. Harness integration_test/shots_7421t_test.dart (below, local only).
Harness iterations: run 1 picked the last 'סימן שא' of the Tur (חושן משפט) and did not find the Rambam section (its chapters have no section children: the tree lists paragraphs) — fixed: first match / longest paragraph of פרק ד. Only the final BEFORE and the AFTER run are used. 0 FLUTTER ERROR lines.

## PNGs (qa-shots/7421t-real @ eed885dbe4838636998f7ff0f1361e45ef253506)
```
7421t_after_1024x700_1_tur_shin_alef_middle.png 1024x700 206447
7421t_after_1024x700_2_tur_shin_alef_bottom.png 1024x700 211775
7421t_after_1024x700_3_rambam_4_2_middle.png 1024x700 92272
7421t_after_1024x700_4_longest_section_middle.png 1024x700 94634
7421t_after_1280x800_1_tur_shin_alef_middle.png 1280x800 255449
7421t_after_1280x800_2_tur_shin_alef_bottom.png 1280x800 262082
7421t_after_1280x800_3_rambam_4_2_middle.png 1280x800 100188
7421t_after_1280x800_4_longest_section_middle.png 1280x800 101680
7421t_before_1024x700_1_tur_shin_alef_middle.png 1024x700 195191
7421t_before_1024x700_2_tur_shin_alef_bottom.png 1024x700 255500
7421t_before_1024x700_3_rambam_4_2_middle.png 1024x700 127101
7421t_before_1024x700_4_longest_section_middle.png 1024x700 82911
7421t_before_1280x800_1_tur_shin_alef_middle.png 1280x800 252396
7421t_before_1280x800_2_tur_shin_alef_bottom.png 1280x800 307464
7421t_before_1280x800_3_rambam_4_2_middle.png 1280x800 138726
7421t_before_1280x800_4_longest_section_middle.png 1280x800 97631
7421t_compare_1024x700_1_tur_shin_alef_middle.png 2048x700 296369
7421t_compare_1024x700_2_tur_shin_alef_bottom.png 2048x700 341767
7421t_compare_1024x700_3_rambam_4_2_middle.png 2048x700 210786
7421t_compare_1024x700_4_longest_section_middle.png 2048x700 162975
7421t_compare_1280x800_1_tur_shin_alef_middle.png 2560x800 362152
7421t_compare_1280x800_2_tur_shin_alef_bottom.png 2560x800 397187
7421t_compare_1280x800_3_rambam_4_2_middle.png 2560x800 221012
7421t_compare_1280x800_4_longest_section_middle.png 2560x800 182592
```

## BEFORE log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
live tips dismissed via TourCubit
brightness=Brightness.light
tur_siman_shin_alef: book "טור" lines=7874 chapter "אורח חיים" (698 sections) section #301 "סימן שא" lines 632..633 (2 source lines, 18426 raw chars) hover text chars=2001
rambam_4_2: book "משנה תורה, הלכות יסודי התורה" chapter "פרק ד" lines 40..53, longest paragraph line 42 (2268 raw chars) hover text chars=2001
longest_dor_hamelaktim_shach: book "דור המלקטים על אורח חיים" lines=190453 chapter "חלק ג – סימנים רמב עד שיז" (151 sections) section #71 "סימן שח – מוקצה מחמת חסרון כיס" lines 81442..90128 (8687 source lines, 1383740 raw chars) hover text chars=1998
tabs=[טור, מפרשים | טור]
1280x800_1_tur_shin_alef_middle: tree scrolled to 12500 of 50833
1280x800_1_tur_shin_alef_middle: rows with this hover text=1
1280x800_1_tur_shin_alef_middle: tree viewport=(885,200 320x600; bottom=800) row before=(919,792 189x20; bottom=812) want top=490 found after=1
1280x800_1_tur_shin_alef_middle: row text="סימן שא"
1280x800_1_tur_shin_alef_middle: screen=1280x800 row=(919,490 189x20; bottom=510) mouse=(1014,500)
1280x800_1_tur_shin_alef_middle: tooltip box=(782,524 464x599; bottom=1123) text=(791,529 446x589; bottom=1118) shown lines=31 maxLines=null cut with …=false chars=2001 ends with …=true
1280x800_1_tur_shin_alef_middle: leaves window: top<0=false bottom>800=true left<0=false right>1280=false; hidden px=323; below the row
1280x800_1_tur_shin_alef_middle: covers row=false covers mouse=false; height share of window=74.9%
1280x800_1_tur_shin_alef_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_1_tur_shin_alef_middle window=1280x800
1280x800_1_tur_shin_alef_middle: after leaving, hover text still shown=false
tabs=[טור, מפרשים | טור]
1280x800_2_tur_shin_alef_bottom: tree scrolled to 12500 of 50833
1280x800_2_tur_shin_alef_bottom: rows with this hover text=1
1280x800_2_tur_shin_alef_bottom: tree viewport=(885,200 320x600; bottom=800) row before=(919,792 189x20; bottom=812) want top=780 found after=1
1280x800_2_tur_shin_alef_bottom: row text="סימן שא"
1280x800_2_tur_shin_alef_bottom: screen=1280x800 row=(919,780 189x20; bottom=800) mouse=(1014,790)
1280x800_2_tur_shin_alef_bottom: tooltip box=(782,167 464x599; bottom=766) text=(791,172 446x589; bottom=761) shown lines=31 maxLines=null cut with …=false chars=2001 ends with …=true
1280x800_2_tur_shin_alef_bottom: leaves window: top<0=false bottom>800=false left<0=false right>1280=false; hidden px=0; above the row
1280x800_2_tur_shin_alef_bottom: covers row=false covers mouse=false; height share of window=74.9%
1280x800_2_tur_shin_alef_bottom: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_2_tur_shin_alef_bottom window=1280x800
1280x800_2_tur_shin_alef_bottom: after leaving, hover text still shown=false
tabs=[משנה תורה, הלכות יסודי התורה, מפרשים | משנה תורה, הלכות יסודי התורה]
1280x800_3_rambam_4_2_middle: rows with this hover text=1
1280x800_3_rambam_4_2_middle: tree viewport=(885,200 320x600; bottom=800) row before=(919,539 189x20; bottom=559) want top=490 found after=1
1280x800_3_rambam_4_2_middle: row text="(ב) דֶּרֶךְ הָאֵשׁ וְהָרוּחַ לִהְיוֹת..."
1280x800_3_rambam_4_2_middle: screen=1280x800 row=(919,490 189x20; bottom=510) mouse=(1014,500)
1280x800_3_rambam_4_2_middle: tooltip box=(782,105 464x371; bottom=476) text=(791,110 446x361; bottom=471) shown lines=19 maxLines=null cut with …=false chars=2001 ends with …=true
1280x800_3_rambam_4_2_middle: leaves window: top<0=false bottom>800=false left<0=false right>1280=false; hidden px=0; above the row
1280x800_3_rambam_4_2_middle: covers row=false covers mouse=false; height share of window=46.4%
1280x800_3_rambam_4_2_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_3_rambam_4_2_middle window=1280x800
1280x800_3_rambam_4_2_middle: after leaving, hover text still shown=false
tabs=[דור המלקטים על אורח חיים, מפרשים | דור המלקטים על אורח חיים]
1280x800_4_longest_section_middle: tree scrolled to 2750 of 9490
1280x800_4_longest_section_middle: rows with this hover text=1
1280x800_4_longest_section_middle: tree viewport=(885,200 320x600; bottom=800) row before=(919,799 189x20; bottom=819) want top=490 found after=1
1280x800_4_longest_section_middle: row text="סימן שח – מוקצה מחמת חסרון כיס"
1280x800_4_longest_section_middle: screen=1280x800 row=(919,490 189x20; bottom=510) mouse=(1014,500)
1280x800_4_longest_section_middle: tooltip box=(782,524 464x694; bottom=1218) text=(791,529 446x684; bottom=1213) shown lines=36 maxLines=null cut with …=false chars=1998 ends with …=true
1280x800_4_longest_section_middle: leaves window: top<0=false bottom>800=true left<0=false right>1280=false; hidden px=418; below the row
1280x800_4_longest_section_middle: covers row=false covers mouse=false; height share of window=86.8%
1280x800_4_longest_section_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_4_longest_section_middle window=1280x800
1280x800_4_longest_section_middle: after leaving, hover text still shown=false
tabs=[טור, מפרשים | טור]
1024x700_1_tur_shin_alef_middle: tree scrolled to 12750 of 50990
1024x700_1_tur_shin_alef_middle: rows with this hover text=1
1024x700_1_tur_shin_alef_middle: tree viewport=(629,200 320x500; bottom=700) row before=(663,542 189x20; bottom=562) want top=440 found after=1
1024x700_1_tur_shin_alef_middle: row text="סימן שא"
1024x700_1_tur_shin_alef_middle: screen=1024x700 row=(663,440 189x20; bottom=460) mouse=(758,450)
1024x700_1_tur_shin_alef_middle: tooltip box=(526,474 464x599; bottom=1073) text=(535,479 446x589; bottom=1068) shown lines=31 maxLines=null cut with …=false chars=2001 ends with …=true
1024x700_1_tur_shin_alef_middle: leaves window: top<0=false bottom>700=true left<0=false right>1024=false; hidden px=373; below the row
1024x700_1_tur_shin_alef_middle: covers row=false covers mouse=false; height share of window=85.6%
1024x700_1_tur_shin_alef_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_1_tur_shin_alef_middle window=1024x700
1024x700_1_tur_shin_alef_middle: after leaving, hover text still shown=false
tabs=[טור, מפרשים | טור]
1024x700_2_tur_shin_alef_bottom: tree scrolled to 12750 of 50990
1024x700_2_tur_shin_alef_bottom: rows with this hover text=1
1024x700_2_tur_shin_alef_bottom: tree viewport=(629,200 320x500; bottom=700) row before=(663,542 189x20; bottom=562) want top=680 found after=1
1024x700_2_tur_shin_alef_bottom: row text="סימן שא"
1024x700_2_tur_shin_alef_bottom: screen=1024x700 row=(663,680 189x20; bottom=700) mouse=(758,690)
1024x700_2_tur_shin_alef_bottom: tooltip box=(526,67 464x599; bottom=666) text=(535,72 446x589; bottom=661) shown lines=31 maxLines=null cut with …=false chars=2001 ends with …=true
1024x700_2_tur_shin_alef_bottom: leaves window: top<0=false bottom>700=false left<0=false right>1024=false; hidden px=0; above the row
1024x700_2_tur_shin_alef_bottom: covers row=false covers mouse=false; height share of window=85.6%
1024x700_2_tur_shin_alef_bottom: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_2_tur_shin_alef_bottom window=1024x700
1024x700_2_tur_shin_alef_bottom: after leaving, hover text still shown=false
tabs=[משנה תורה, הלכות יסודי התורה, מפרשים | משנה תורה, הלכות יסודי התורה]
1024x700_3_rambam_4_2_middle: rows with this hover text=1
1024x700_3_rambam_4_2_middle: tree viewport=(629,200 320x500; bottom=700) row before=(663,539 189x20; bottom=559) want top=440 found after=1
1024x700_3_rambam_4_2_middle: row text="(ב) דֶּרֶךְ הָאֵשׁ וְהָרוּחַ לִהְיוֹת..."
1024x700_3_rambam_4_2_middle: screen=1024x700 row=(663,440 189x20; bottom=460) mouse=(758,450)
1024x700_3_rambam_4_2_middle: tooltip box=(526,55 464x371; bottom=426) text=(535,60 446x361; bottom=421) shown lines=19 maxLines=null cut with …=false chars=2001 ends with …=true
1024x700_3_rambam_4_2_middle: leaves window: top<0=false bottom>700=false left<0=false right>1024=false; hidden px=0; above the row
1024x700_3_rambam_4_2_middle: covers row=false covers mouse=false; height share of window=53.0%
1024x700_3_rambam_4_2_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_3_rambam_4_2_middle window=1024x700
1024x700_3_rambam_4_2_middle: after leaving, hover text still shown=false
tabs=[דור המלקטים על אורח חיים, מפרשים | דור המלקטים על אורח חיים]
1024x700_4_longest_section_middle: tree scrolled to 3000 of 9647
1024x700_4_longest_section_middle: rows with this hover text=1
1024x700_4_longest_section_middle: tree viewport=(629,200 320x500; bottom=700) row before=(663,549 189x20; bottom=569) want top=440 found after=1
1024x700_4_longest_section_middle: row text="סימן שח – מוקצה מחמת חסרון כיס"
1024x700_4_longest_section_middle: screen=1024x700 row=(663,440 189x20; bottom=460) mouse=(758,450)
1024x700_4_longest_section_middle: tooltip box=(526,474 464x694; bottom=1168) text=(535,479 446x684; bottom=1163) shown lines=36 maxLines=null cut with …=false chars=1998 ends with …=true
1024x700_4_longest_section_middle: leaves window: top<0=false bottom>700=true left<0=false right>1024=false; hidden px=468; below the row
1024x700_4_longest_section_middle: covers row=false covers mouse=false; height share of window=99.1%
1024x700_4_longest_section_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_4_longest_section_middle window=1024x700
1024x700_4_longest_section_middle: after leaving, hover text still shown=false
finished
```
## AFTER log
```
paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
live tips dismissed via TourCubit
brightness=Brightness.light
tur_siman_shin_alef: book "טור" lines=7874 chapter "אורח חיים" (698 sections) section #301 "סימן שא" lines 632..633 (2 source lines, 18426 raw chars) hover text chars=997
rambam_4_2: book "משנה תורה, הלכות יסודי התורה" chapter "פרק ד" lines 40..53, longest paragraph line 42 (2268 raw chars) hover text chars=993
longest_dor_hamelaktim_shach: book "דור המלקטים על אורח חיים" lines=190453 chapter "חלק ג – סימנים רמב עד שיז" (151 sections) section #71 "סימן שח – מוקצה מחמת חסרון כיס" lines 81442..90128 (8687 source lines, 1383740 raw chars) hover text chars=996
tabs=[טור, מפרשים | טור]
1280x800_1_tur_shin_alef_middle: tree scrolled to 12500 of 50833
1280x800_1_tur_shin_alef_middle: rows with this hover text=1
1280x800_1_tur_shin_alef_middle: tree viewport=(885,200 320x600; bottom=800) row before=(919,792 189x20; bottom=812) want top=490 found after=1
1280x800_1_tur_shin_alef_middle: row text="סימן שא"
1280x800_1_tur_shin_alef_middle: screen=1280x800 row=(919,490 189x20; bottom=510) mouse=(1014,500)
1280x800_1_tur_shin_alef_middle: tooltip box=(782,162 464x314; bottom=476) text=(791,167 446x304; bottom=471) shown lines=16 maxLines=16 cut with …=true chars=997 ends with …=true
1280x800_1_tur_shin_alef_middle: leaves window: top<0=false bottom>800=false left<0=false right>1280=false; hidden px=0; above the row
1280x800_1_tur_shin_alef_middle: covers row=false covers mouse=false; height share of window=39.3%
1280x800_1_tur_shin_alef_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_1_tur_shin_alef_middle window=1280x800
1280x800_1_tur_shin_alef_middle: after leaving, hover text still shown=false
tabs=[טור, מפרשים | טור]
1280x800_2_tur_shin_alef_bottom: tree scrolled to 12500 of 50833
1280x800_2_tur_shin_alef_bottom: rows with this hover text=1
1280x800_2_tur_shin_alef_bottom: tree viewport=(885,200 320x600; bottom=800) row before=(919,792 189x20; bottom=812) want top=780 found after=1
1280x800_2_tur_shin_alef_bottom: row text="סימן שא"
1280x800_2_tur_shin_alef_bottom: screen=1280x800 row=(919,780 189x20; bottom=800) mouse=(1014,790)
1280x800_2_tur_shin_alef_bottom: tooltip box=(782,452 464x314; bottom=766) text=(791,457 446x304; bottom=761) shown lines=16 maxLines=16 cut with …=true chars=997 ends with …=true
1280x800_2_tur_shin_alef_bottom: leaves window: top<0=false bottom>800=false left<0=false right>1280=false; hidden px=0; above the row
1280x800_2_tur_shin_alef_bottom: covers row=false covers mouse=false; height share of window=39.3%
1280x800_2_tur_shin_alef_bottom: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_2_tur_shin_alef_bottom window=1280x800
1280x800_2_tur_shin_alef_bottom: after leaving, hover text still shown=false
tabs=[משנה תורה, הלכות יסודי התורה, מפרשים | משנה תורה, הלכות יסודי התורה]
1280x800_3_rambam_4_2_middle: rows with this hover text=1
1280x800_3_rambam_4_2_middle: tree viewport=(885,200 320x600; bottom=800) row before=(919,539 189x20; bottom=559) want top=490 found after=1
1280x800_3_rambam_4_2_middle: row text="(ב) דֶּרֶךְ הָאֵשׁ וְהָרוּחַ לִהְיוֹת..."
1280x800_3_rambam_4_2_middle: screen=1280x800 row=(919,490 189x20; bottom=510) mouse=(1014,500)
1280x800_3_rambam_4_2_middle: tooltip box=(782,524 464x200; bottom=724) text=(791,529 446x190; bottom=719) shown lines=10 maxLines=16 cut with …=false chars=993 ends with …=true
1280x800_3_rambam_4_2_middle: leaves window: top<0=false bottom>800=false left<0=false right>1280=false; hidden px=0; below the row
1280x800_3_rambam_4_2_middle: covers row=false covers mouse=false; height share of window=25.0%
1280x800_3_rambam_4_2_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_3_rambam_4_2_middle window=1280x800
1280x800_3_rambam_4_2_middle: after leaving, hover text still shown=false
tabs=[דור המלקטים על אורח חיים, מפרשים | דור המלקטים על אורח חיים]
1280x800_4_longest_section_middle: tree scrolled to 2750 of 9490
1280x800_4_longest_section_middle: rows with this hover text=1
1280x800_4_longest_section_middle: tree viewport=(885,200 320x600; bottom=800) row before=(919,799 189x20; bottom=819) want top=490 found after=1
1280x800_4_longest_section_middle: row text="סימן שח – מוקצה מחמת חסרון כיס"
1280x800_4_longest_section_middle: screen=1280x800 row=(919,490 189x20; bottom=510) mouse=(1014,500)
1280x800_4_longest_section_middle: tooltip box=(782,162 464x314; bottom=476) text=(791,167 446x304; bottom=471) shown lines=16 maxLines=16 cut with …=true chars=996 ends with …=true
1280x800_4_longest_section_middle: leaves window: top<0=false bottom>800=false left<0=false right>1280=false; hidden px=0; above the row
1280x800_4_longest_section_middle: covers row=false covers mouse=false; height share of window=39.3%
1280x800_4_longest_section_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1280x800_4_longest_section_middle window=1280x800
1280x800_4_longest_section_middle: after leaving, hover text still shown=false
tabs=[טור, מפרשים | טור]
1024x700_1_tur_shin_alef_middle: tree scrolled to 12750 of 50990
1024x700_1_tur_shin_alef_middle: rows with this hover text=1
1024x700_1_tur_shin_alef_middle: tree viewport=(629,200 320x500; bottom=700) row before=(663,542 189x20; bottom=562) want top=440 found after=1
1024x700_1_tur_shin_alef_middle: row text="סימן שא"
1024x700_1_tur_shin_alef_middle: screen=1024x700 row=(663,440 189x20; bottom=460) mouse=(758,450)
1024x700_1_tur_shin_alef_middle: tooltip box=(526,112 464x314; bottom=426) text=(535,117 446x304; bottom=421) shown lines=16 maxLines=16 cut with …=true chars=997 ends with …=true
1024x700_1_tur_shin_alef_middle: leaves window: top<0=false bottom>700=false left<0=false right>1024=false; hidden px=0; above the row
1024x700_1_tur_shin_alef_middle: covers row=false covers mouse=false; height share of window=44.9%
1024x700_1_tur_shin_alef_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_1_tur_shin_alef_middle window=1024x700
1024x700_1_tur_shin_alef_middle: after leaving, hover text still shown=false
tabs=[טור, מפרשים | טור]
1024x700_2_tur_shin_alef_bottom: tree scrolled to 12750 of 50990
1024x700_2_tur_shin_alef_bottom: rows with this hover text=1
1024x700_2_tur_shin_alef_bottom: tree viewport=(629,200 320x500; bottom=700) row before=(663,542 189x20; bottom=562) want top=680 found after=1
1024x700_2_tur_shin_alef_bottom: row text="סימן שא"
1024x700_2_tur_shin_alef_bottom: screen=1024x700 row=(663,680 189x20; bottom=700) mouse=(758,690)
1024x700_2_tur_shin_alef_bottom: tooltip box=(526,352 464x314; bottom=666) text=(535,357 446x304; bottom=661) shown lines=16 maxLines=16 cut with …=true chars=997 ends with …=true
1024x700_2_tur_shin_alef_bottom: leaves window: top<0=false bottom>700=false left<0=false right>1024=false; hidden px=0; above the row
1024x700_2_tur_shin_alef_bottom: covers row=false covers mouse=false; height share of window=44.9%
1024x700_2_tur_shin_alef_bottom: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_2_tur_shin_alef_bottom window=1024x700
1024x700_2_tur_shin_alef_bottom: after leaving, hover text still shown=false
tabs=[משנה תורה, הלכות יסודי התורה, מפרשים | משנה תורה, הלכות יסודי התורה]
1024x700_3_rambam_4_2_middle: rows with this hover text=1
1024x700_3_rambam_4_2_middle: tree viewport=(629,200 320x500; bottom=700) row before=(663,539 189x20; bottom=559) want top=440 found after=1
1024x700_3_rambam_4_2_middle: row text="(ב) דֶּרֶךְ הָאֵשׁ וְהָרוּחַ לִהְיוֹת..."
1024x700_3_rambam_4_2_middle: screen=1024x700 row=(663,440 189x20; bottom=460) mouse=(758,450)
1024x700_3_rambam_4_2_middle: tooltip box=(526,474 464x200; bottom=674) text=(535,479 446x190; bottom=669) shown lines=10 maxLines=16 cut with …=false chars=993 ends with …=true
1024x700_3_rambam_4_2_middle: leaves window: top<0=false bottom>700=false left<0=false right>1024=false; hidden px=0; below the row
1024x700_3_rambam_4_2_middle: covers row=false covers mouse=false; height share of window=28.6%
1024x700_3_rambam_4_2_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_3_rambam_4_2_middle window=1024x700
1024x700_3_rambam_4_2_middle: after leaving, hover text still shown=false
tabs=[דור המלקטים על אורח חיים, מפרשים | דור המלקטים על אורח חיים]
1024x700_4_longest_section_middle: tree scrolled to 3000 of 9647
1024x700_4_longest_section_middle: rows with this hover text=1
1024x700_4_longest_section_middle: tree viewport=(629,200 320x500; bottom=700) row before=(663,549 189x20; bottom=569) want top=440 found after=1
1024x700_4_longest_section_middle: row text="סימן שח – מוקצה מחמת חסרון כיס"
1024x700_4_longest_section_middle: screen=1024x700 row=(663,440 189x20; bottom=460) mouse=(758,450)
1024x700_4_longest_section_middle: tooltip box=(526,112 464x314; bottom=426) text=(535,117 446x304; bottom=421) shown lines=16 maxLines=16 cut with …=true chars=996 ends with …=true
1024x700_4_longest_section_middle: leaves window: top<0=false bottom>700=false left<0=false right>1024=false; hidden px=0; above the row
1024x700_4_longest_section_middle: covers row=false covers mouse=false; height share of window=44.9%
1024x700_4_longest_section_middle: indexing=[] progress=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1024x700_4_longest_section_middle window=1024x700
1024x700_4_longest_section_middle: after leaving, hover text still shown=false
finished
```
## watch.log
```
18:20:24 watching /tmp/shots_before
18:21:56 captured 1280x800_1_tur_shin_alef_middle wid=8388611 size=1280x800
18:22:30 captured 1280x800_2_tur_shin_alef_bottom wid=8388611 size=1280x800
18:22:49 captured 1280x800_3_rambam_4_2_middle wid=8388611 size=1280x800
18:23:11 captured 1280x800_4_longest_section_middle wid=8388611 size=1280x800
18:23:45 captured 1024x700_1_tur_shin_alef_middle wid=8388611 size=1024x700
18:24:16 captured 1024x700_2_tur_shin_alef_bottom wid=8388611 size=1024x700
18:24:35 captured 1024x700_3_rambam_4_2_middle wid=8388611 size=1024x700
18:24:56 captured 1024x700_4_longest_section_middle wid=8388611 size=1024x700
18:24:59 finished
18:26:20 watching /tmp/shots_after
18:29:05 captured 1280x800_1_tur_shin_alef_middle wid=8388611 size=1280x800
18:29:38 captured 1280x800_2_tur_shin_alef_bottom wid=8388611 size=1280x800
18:29:57 captured 1280x800_3_rambam_4_2_middle wid=8388611 size=1280x800
18:30:19 captured 1280x800_4_longest_section_middle wid=8388611 size=1280x800
18:30:53 captured 1024x700_1_tur_shin_alef_middle wid=8388611 size=1024x700
18:31:23 captured 1024x700_2_tur_shin_alef_bottom wid=8388611 size=1024x700
18:31:42 captured 1024x700_3_rambam_4_2_middle wid=8388611 size=1024x700
18:32:05 captured 1024x700_4_longest_section_middle wid=8388611 size=1024x700
18:32:07 finished
```
