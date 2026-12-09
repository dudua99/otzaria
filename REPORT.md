DONE

# Real-app shots #7035 — Linux
Ubuntu 24.04 native build, Flutter 3.50.1, Rust (rustup 1.99.0 toolchain), WPE 2.48.7 + lunar libs (icu72, avif15, dav1d6) + libjpeg62 built from libjpeg-turbo 2.1.5; Xvfb :99 1920x1080, window 1280x800 DPR 1, he_IL, light theme, library v41-20261126162443 (DB only, sha256 verified).
BEFORE = upstream/dev e44bc1dd636b6b2c97a783a79048a45e05df4dc7; AFTER = local shots-after-7035 812b7ac6a999fb6ffd380a1227b90fd4a7ead911 (cherry-picks of 820bd13fb d7ba45b2a de764420c 525b0dcd3 = branch fix/links-panel-search-hit-7035 head 525b0dcd3).
Scenario: פני יהושע על כתובות, line 216 selected (split view, commentary pane open), tab 'קישורים', search 'בניה' + 'חפש גם בתוכן הקישורים', then 'תוצאה הבאה' twice. 'בניה' occurs twice in the 131,963-char link 'תוספות על חולין ב., א, א' (as part of 'קרבניהם') and once in 'תשובות הריב"ש שעח, ב'.
PNGs (qa-shots/7035-real b794fca23): before_/after_ search, next1, next2 (1280x800); links_next1_before_after.png, links_next2_before_after.png (760x680, crop 380x680+0+120 before|after).

Result: BEFORE next1 = 2/2, jumps to the other book (תשובות הריב"ש) with its hit at y=19482 (list is y 316..785) — the 2nd hit in תוספות is skipped. AFTER next1 = 2/3, stays in תוספות and its 2nd hit is at y=316 VISIBLE; next2 = 3/3, תשובות הריב"ש hit at y=316 VISIBLE.

Not as planned: (1) first runs had the commentary pane closed (tab.commentaryPaneOpen=true needed); (2) a word-trial loop typed a second word but the second enterText did not reach the field in the live binding, so the list kept the first word's results — the final test types one word only and logs field text; (3) an earlier version of the fix (d7ba45b2a, jump loop) showed in this real run that a freshly opened link landed on its top, and a widget probe showed a never-settling loop with a >32k-char line; both fixed in 525b0dcd3 and covered by new tests.

## [SHOTS] before
```
[SHOTS] phase=before lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] "פני יהושע על כתובות" candidates=1
[SHOTS] split=true pageShape=false panels=1 active=0
[SHOTS] links tab found=1
[SHOTS] book "פני יהושע על כתובות" lines=1915 split=true selected={216} visibleLinks=11
[SHOTS]   link "גיטין" heRef="גיטין, ב:, ז" type=OTHER chars=77
[SHOTS]   link "חולין" heRef="חולין, י., יד" type=OTHER chars=134
[SHOTS]   link "יבמות" heRef="יבמות, פח., ג" type=OTHER chars=85
[SHOTS]   link "יבמות" heRef="יבמות, פח., ד" type=OTHER chars=202
[SHOTS]   link "משנה כריתות" heRef="משנה כריתות, ה, ה" type=OTHER chars=283
[SHOTS]   link "נדה" heRef="נדה, ב:, ח" type=OTHER chars=44
[SHOTS]   link "פרי מגדים על יורה דעה" heRef="פרי מגדים על יורה דעה, כלל סימנים וטביעת עין,  כא" type=OTHER chars=819
[SHOTS]   link "קידושין" heRef="קידושין, פ., ז" type=OTHER chars=190
[SHOTS]   link "תוספות על חולין" heRef="תוספות על חולין, ב., א, א" type=LINKER chars=131963
[SHOTS]   link "תוספות על חולין" heRef="תוספות על חולין, י., יב, א" type=OTHER chars=1261
[SHOTS]   link "תשובות הריב"ש" heRef="תשובות הריב"ש, שעח, ב" type=OTHER chars=18104
[SHOTS] LinksListView found=1
[SHOTS] list rect L12 T154 R362 B785
[SHOTS] candidates (315): [דאיהו[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], בניה[0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 1], ואכל[0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0], התירו[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], בחשש[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], לסמוך[0, 0, 0, 0, 0, 0, 1, 0, 2, 0, 0], בספק[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], נודע[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], דכבר[0, 0, 0, 0, 0, 0, 1, 0, 2, 0, 0], נחלק[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], חששא[0, 0, 0, 0, 0, 0, 1, 0, 2, 0, 0], בכאן[0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2], נפשי[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], להחמ
[SHOTS] try "בניה" field="בניה" nav=[current=1 total=2 label=null] hits=[#0@3100 L262 T118108 R298 B118141, #0@598 L262 T119004 R298 B119037]
[SHOTS] chosen "בניה" per-link counts=[0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 1]
[SHOTS] diag search link "תוספות על חולין" heRef="תוספות על חולין, ב., א, א" countStripped=2 countRaw=2
[SHOTS] diag search link "תשובות הריב"ש" heRef="תשובות הריב"ש, שעח, ב" countStripped=1 countRaw=1
[SHOTS] diag search tile "תוספות על חולין" match 0 resolver=117791.63999999996 range=95891-95895 ctx="] מלהקריב את קרבניהם דרשינן זה בכו" tileTop=316
[SHOTS] diag search tile "תוספות על חולין" match 1 resolver=118688.41999999995 range=96529-96533 ctx=":) להקריב את קרבניהם זה הבכור מעשר" tileTop=316
[SHOTS] diag search tile "תוספות על חולין" match 2 resolver=null range=- ctx="" tileTop=316
[SHOTS] diag search body paragraphs=99 chunks=0 len=131911 renderedTotal=2 rect=L40 T408 R322 B161698
[SHOTS] state search: nav=[current=1 total=2 label=null] tiles=["תוספות על חולין" L12 T316 R350 B161718 OPEN]
[SHOTS] state search: hits=[#0@3100 L262 T118108 R298 B118141, #0@598 L262 T119004 R298 B119037]
[SHOTS] pre-shot search indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] ready search window=1280x800 dpr=1.0
[SHOTS] t+0 nav=[current=2 total=2 label=null] tiles=["תוספות על חולין" L12 T-160357 R350 B1045 OPEN] hits=[#0@3100 L262 T-42565 R298 B-42532, #0@598 L262 T-41669 R298 B-41636]
[SHOTS] t+100 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16425 L90 T19482 R127 B19515]
[SHOTS] t+200 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+300 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+400 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+500 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+600 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+700 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+800 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+900 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+1000 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+1100 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+1200 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+1300 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+1400 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+1500 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+1600 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+1700 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+1800 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+1900 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+2000 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+2100 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+2200 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+2300 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+2400 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+2500 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+2600 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+2700 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+2800 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] t+2900 nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN] hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] diag next1 link "תוספות על חולין" heRef="תוספות על חולין, ב., א, א" countStripped=2 countRaw=2
[SHOTS] diag next1 link "תשובות הריב"ש" heRef="תשובות הריב"ש, שעח, ב" countStripped=1 countRaw=1
[SHOTS] diag next1 tile "תשובות הריב"ש" match 0 resolver=19166.0 range=16409-16413 ctx="אוה או יהיה על בניה חשש ממזרות כי " tileTop=316
[SHOTS] diag next1 tile "תשובות הריב"ש" match 1 resolver=null range=- ctx="" tileTop=316
[SHOTS] diag next1 tile "תשובות הריב"ש" match 2 resolver=null range=- ctx="" tileTop=316
[SHOTS] diag next1 body paragraphs=1 chunks=0 len=18104 renderedTotal=1 rect=L40 T408 R322 B21462
[SHOTS] state next1: nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN]
[SHOTS] state next1: hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] pre-shot next1 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] ready next1 window=1280x800 dpr=1.0
[SHOTS] next still present=true
[SHOTS] state next2: nav=[current=2 total=2 label=null] tiles=["תשובות הריב"ש" L12 T316 R350 B21482 OPEN]
[SHOTS] state next2: hits=[#0@3100 L262 T-43295 R298 B-43262, #0@598 L262 T-42398 R298 B-42365, #0@16409 L90 T19482 R127 B19515]
[SHOTS] pre-shot next2 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] ready next2 window=1280x800 dpr=1.0
[SHOTS] finished
```
## watch.log before
```
23:37:29 watching /tmp/shots_before
23:38:29 captured search wid=8388611 size=1280x800
23:38:41 captured next1 wid=8388611 size=1280x800
23:38:44 captured next2 wid=8388611 size=1280x800
23:38:45 finished
```
## [SHOTS] after
```
[SHOTS] phase=after lib=/root/.local/share/otzaria/books
[SHOTS] tour visible: 0
[SHOTS] nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] "פני יהושע על כתובות" candidates=1
[SHOTS] split=true pageShape=false panels=1 active=0
[SHOTS] links tab found=1
[SHOTS] book "פני יהושע על כתובות" lines=1915 split=true selected={216} visibleLinks=11
[SHOTS]   link "גיטין" heRef="גיטין, ב:, ז" type=OTHER chars=77
[SHOTS]   link "חולין" heRef="חולין, י., יד" type=OTHER chars=134
[SHOTS]   link "יבמות" heRef="יבמות, פח., ג" type=OTHER chars=85
[SHOTS]   link "יבמות" heRef="יבמות, פח., ד" type=OTHER chars=202
[SHOTS]   link "משנה כריתות" heRef="משנה כריתות, ה, ה" type=OTHER chars=283
[SHOTS]   link "נדה" heRef="נדה, ב:, ח" type=OTHER chars=44
[SHOTS]   link "פרי מגדים על יורה דעה" heRef="פרי מגדים על יורה דעה, כלל סימנים וטביעת עין,  כא" type=OTHER chars=819
[SHOTS]   link "קידושין" heRef="קידושין, פ., ז" type=OTHER chars=190
[SHOTS]   link "תוספות על חולין" heRef="תוספות על חולין, ב., א, א" type=LINKER chars=131963
[SHOTS]   link "תוספות על חולין" heRef="תוספות על חולין, י., יב, א" type=OTHER chars=1261
[SHOTS]   link "תשובות הריב"ש" heRef="תשובות הריב"ש, שעח, ב" type=OTHER chars=18104
[SHOTS] LinksListView found=1
[SHOTS] list rect L12 T154 R362 B785
[SHOTS] candidates (315): [דאיהו[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], בניה[0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 1], ואכל[0, 0, 0, 0, 1, 0, 0, 0, 2, 0, 0], התירו[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], בחשש[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], לסמוך[0, 0, 0, 0, 0, 0, 1, 0, 2, 0, 0], בספק[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], נודע[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], דכבר[0, 0, 0, 0, 0, 0, 1, 0, 2, 0, 0], נחלק[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], חששא[0, 0, 0, 0, 0, 0, 1, 0, 2, 0, 0], בכאן[0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 2], נפשי[0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 2], להחמ
[SHOTS] try "בניה" field="בניה" nav=[current=1 total=3 label=null] hits=[#0@3100 L262 T118108 R298 B118141, #0@598 L262 T119004 R298 B119037]
[SHOTS] chosen "בניה" per-link counts=[0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 1]
[SHOTS] diag search link "תוספות על חולין" heRef="תוספות על חולין, ב., א, א" countStripped=2 countRaw=2
[SHOTS] diag search link "תשובות הריב"ש" heRef="תשובות הריב"ש, שעח, ב" countStripped=1 countRaw=1
[SHOTS] diag search tile "תוספות על חולין" match 0 resolver=117791.63999999996 range=95891-95895 ctx="] מלהקריב את קרבניהם דרשינן זה בכו" tileTop=316
[SHOTS] diag search tile "תוספות על חולין" match 1 resolver=118688.41999999995 range=96529-96533 ctx=":) להקריב את קרבניהם זה הבכור מעשר" tileTop=316
[SHOTS] diag search tile "תוספות על חולין" match 2 resolver=null range=- ctx="" tileTop=316
[SHOTS] diag search body paragraphs=99 chunks=0 len=131911 renderedTotal=2 rect=L40 T408 R322 B161698
[SHOTS] state search: nav=[current=1 total=3 label=null] tiles=["תוספות על חולין" L12 T316 R350 B161718 OPEN]
[SHOTS] state search: hits=[#0@3100 L262 T118108 R298 B118141, #0@598 L262 T119004 R298 B119037]
[SHOTS] pre-shot search indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] ready search window=1280x800 dpr=1.0
[SHOTS] t+0 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118012 R350 B43390 OPEN] hits=[#0@3100 L262 T-221 R298 B-188, #0@598 L262 T676 R298 B709 VISIBLE]
[SHOTS] t+100 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+200 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+300 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+400 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+500 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+600 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+700 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+800 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+900 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+1000 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+1100 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+1200 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+1300 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+1400 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+1500 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+1600 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+1700 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+1800 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+1900 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+2000 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+2100 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+2200 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+2300 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+2400 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+2500 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+2600 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+2700 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+2800 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] t+2900 nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN] hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] diag next1 link "תוספות על חולין" heRef="תוספות על חולין, ב., א, א" countStripped=2 countRaw=2
[SHOTS] diag next1 link "תשובות הריב"ש" heRef="תשובות הריב"ש, שעח, ב" countStripped=1 countRaw=1
[SHOTS] diag next1 tile "תוספות על חולין" match 0 resolver=117791.63999999996 range=95891-95895 ctx="] מלהקריב את קרבניהם דרשינן זה בכו" tileTop=-118372
[SHOTS] diag next1 tile "תוספות על חולין" match 1 resolver=118688.41999999995 range=96529-96533 ctx=":) להקריב את קרבניהם זה הבכור מעשר" tileTop=-118372
[SHOTS] diag next1 tile "תוספות על חולין" match 2 resolver=null range=- ctx="" tileTop=-118372
[SHOTS] diag next1 body paragraphs=99 chunks=0 len=131911 renderedTotal=2 rect=L40 T-118280 R322 B43010
[SHOTS] state next1: nav=[current=2 total=3 label=null] tiles=["תוספות על חולין" L12 T-118372 R350 B43030 OPEN]
[SHOTS] state next1: hits=[#0@3100 L262 T-581 R298 B-548, #0@598 L262 T316 R298 B349 VISIBLE]
[SHOTS] pre-shot next1 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] ready next1 window=1280x800 dpr=1.0
[SHOTS] next still present=true
[SHOTS] state next2: nav=[current=3 total=3 label=null] tiles=["תשובות הריב"ש" L12 T-18850 R350 B2316 OPEN]
[SHOTS] state next2: hits=[#0@16409 L90 T316 R127 B349 VISIBLE]
[SHOTS] pre-shot next2 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
[SHOTS] ready next2 window=1280x800 dpr=1.0
[SHOTS] finished
```
## watch.log after
```
23:47:57 watching /tmp/shots_after
23:49:06 captured search wid=8388611 size=1280x800
23:49:17 captured next1 wid=8388611 size=1280x800
23:49:20 captured next2 wid=8388611 size=1280x800
23:49:21 finished
```
## shots_7035_test.dart
```dart
// Local-only helper for the #7035 screenshots (never committed).
// Drives the real Otzaria Linux app; shot_watch.sh captures each state.
// Run: flutter test integration_test/shots_6989_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as utils;
import 'package:otzaria/widgets/commentary/links_list_view.dart';
import 'package:otzaria/book_common/selection/commentary_copy_guard.dart';
import 'package:otzaria/book_common/utils/commentary_search_utils.dart';
import 'package:otzaria/widgets/smart_text/long_line_chunks.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/widgets/navigation/search_result_navigator.dart';
import 'package:otzaria/widgets/text/rtl_text_field.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _title = 'פני יהושע על כתובות';
const _line = 216;

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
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

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

/// Hebrew labels of the navigation rail.
List<String> _navLabels() {
  final rail = find.byType(NavRailColumn);
  if (rail.evaluate().isEmpty) return const ['<no NavRailColumn>'];
  return [
    for (final e in find
        .descendant(of: rail.first, matching: find.byType(Text))
        .evaluate())
      ((e.widget as Text).data ?? '').trim(),
  ].where((t) => _letters.hasMatch(t)).toList();
}

/// Texts that indicate indexing progress / toasts.
String _noise() {
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final prog = find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  return 'indexingTexts=$idx progressIndicators=$prog snackbars=$snacks '
      'dialogs=${find.byType(Dialog).evaluate().length}';
}



String _plain(String html) => utils
    .stripHtmlIfNeeded(html)
    .replaceAll(RegExp('[֑-ׇ]'), '');

/// Where [word] occurs inside the links list, on screen (global rects), per paragraph.
List<String> _hitsOnScreen(String word, Rect list) {
  final out = <String>[];
  final listEl = find.byType(LinksListView).evaluate();
  if (listEl.isEmpty) return out;
  void collect(RenderObject o) {
    if (o is RenderParagraph) {
      final text = o.text.toPlainText(includeSemanticsLabels: false).replaceAll(RegExp('[֑-ׇ]'), '');
      var i = text.indexOf(word);
      var n = 0;
      while (i >= 0) {
        final boxes = o.getBoxesForSelection(TextSelection(baseOffset: i, extentOffset: i + word.length));
        if (boxes.isNotEmpty) {
          final r = MatrixUtils.transformRect(o.getTransformTo(null), boxes.first.toRect());
          final vis = r.top >= list.top && r.bottom <= list.bottom;
          out.add('#$n@${i} ${_r(r)}${vis ? ' VISIBLE' : ''}');
        }
        n++;
        i = text.indexOf(word, i + word.length);
      }
    }
    o.visitChildren(collect);
  }
  collect(listEl.first.renderObject!);
  return out;
}

String _navText() {
  final nav = find.byType(SearchResultNavigator);
  if (nav.evaluate().isEmpty) return '<none>';
  final w = nav.evaluate().first.widget as SearchResultNavigator;
  return 'current=${w.current} total=${w.total} label=${w.label}';
}

/// Titles of link tiles in the panel with their screen rects and whether open (content rendered).
List<String> _tiles(Rect list) {
  final out = <String>[];
  for (final e in find.byType(ExpansionTile).evaluate()) {
    final r = _rectOf(e);
    if (r == null) continue;
    final texts = find.descendant(of: find.byElementPredicate((x) => x == e), matching: find.byType(Text)).evaluate().map((t) => (t.widget as Text).data ?? '').where((s) => s.isNotEmpty).take(1).join();
    final open = r.height > 120;
    out.add('"$texts" ${_r(r)}${open ? ' OPEN' : ''}${r.bottom < list.top || r.top > list.bottom ? ' offscreen' : ''}');
  }
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('links panel search next/prev (#7035) $_phase', timeout: Timeout.none, (tester) async {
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
    final libPath = await AppPaths.getLibraryPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase lib=$libPath');
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    await _pumpFor(tester, const Duration(seconds: 1));
    var nav = _navLabels();
    _note('nav rail labels: $nav');
    if (!nav.contains('ספרייה')) {
      settings.add(const UpdateSettingsLanguageCode('he'));
      await _pumpFor(tester, const Duration(seconds: 2));
      nav = _navLabels();
      _note('forced language he; nav rail labels: $nav');
    }
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    final books = library.getAllBooks().whereType<TextBook>().where((b) => b.title == _title).toList();
    _note('"$_title" candidates=${books.length}');
    final book = books.first;
    final tab = TextBookTab(book: book, index: _line, splitedView: true, commentaryPaneOpen: true);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded, timeout: const Duration(minutes: 2));
    await _pumpFor(tester, const Duration(seconds: 4));
    var st = tab.bloc.state as TextBookLoaded;
    if (!st.showSplitView) {
      tab.bloc.add(const ToggleSplitView(true));
      await _pumpFor(tester, const Duration(seconds: 3));
    }
    tab.bloc.add(const UpdateSelectedIndex(_line));
    await _pumpFor(tester, const Duration(seconds: 3));
    st = tab.bloc.state as TextBookLoaded;
    _note('split=${st.showSplitView} pageShape=${st.showPageShapeView} panels=${find.byType(TabbedCommentaryPanel).evaluate().length} active=${st.activeCommentators.length}');
    if (find.byType(TabbedCommentaryPanel).evaluate().isEmpty) {
      tab.bloc.add(const ToggleSplitView(true));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('after toggle: panels=${find.byType(TabbedCommentaryPanel).evaluate().length}');
    }
    var linksTab = find.descendant(of: find.byType(TabbedCommentaryPanel), matching: find.text('קישורים'));
    if (linksTab.evaluate().isEmpty) linksTab = find.byTooltip('קישורים');
    _note('links tab found=${linksTab.evaluate().length}');
    await tester.tap(linksTab.last, kind: PointerDeviceKind.mouse);
    await _pumpFor(tester, const Duration(seconds: 4));
    st = tab.bloc.state as TextBookLoaded;
    final links = st.visibleLinks.where((l) => l.start == null && l.end == null).toList();
    _note('book "${book.title}" lines=${st.content.length} split=${st.showSplitView} selected=${st.selectedIndices} visibleLinks=${links.length}');
    final texts = <Link, String>{};
    for (final l in links) {
      texts[l] = _plain(await l.content);
      _note('  link "${utils.getTitleFromPath(l.path2)}" heRef="${l.heRef}" type=${l.connectionType} chars=${texts[l]!.length}');
    }
    final listFinder = find.byType(LinksListView);
    _note('LinksListView found=${listFinder.evaluate().length}');
    final list = _rectOf(listFinder.evaluate().first)!;
    _note('list rect ${_r(list)}');

    // candidate words: in >=2 links, twice in some long link (2nd occurrence deep), few total, not in titles.
    final counts = <String, List<int>>{};
    final words = <String>{};
    for (final t in texts.values) {
      words.addAll(RegExp(r'[א-ת]{4,}').allMatches(t).map((m) => m.group(0)!));
    }
    final titles = links.map((l) => '${utils.getTitleFromPath(l.path2)} ${l.heRef}').join(' ');
    final candidates = <String>[];
    for (final w in words) {
      if (titles.contains(w)) continue;
      final per = [for (final l in links) RegExp(w).allMatches(texts[l]!).length];
      final inLinks = per.where((c) => c > 0).length;
      final total = per.fold(0, (a, b) => a + b);
      final deep = links.any((l) {
        final t = texts[l]!;
        final first = t.indexOf(w);
        final second = first < 0 ? -1 : t.indexOf(w, first + w.length);
        return second > 1500;
      });
      if (inLinks >= 2 && total <= 8 && deep) {
        counts[w] = per;
        candidates.add(w);
      }
    }
    candidates.sort((a, b) => counts[a]!.fold(0, (x, y) => x + y).compareTo(counts[b]!.fold(0, (x, y) => x + y)));
    _note('candidates (${candidates.length}): ${candidates.take(15).map((w) => '$w${counts[w]}').toList()}');

    final field = find.descendant(of: listFinder, matching: find.byType(RtlTextField));
    String? chosen;
    const preferred = String.fromEnvironment('WORD', defaultValue: 'בניה');
    if (candidates.remove(preferred)) candidates.insert(0, preferred);
    for (final w in candidates.take(1)) {
      await tester.enterText(field.first, w);
      await _pumpFor(tester, const Duration(seconds: 1));
      final box = find.descendant(of: listFinder, matching: find.byType(Checkbox));
      if (box.evaluate().isNotEmpty && (box.evaluate().first.widget as Checkbox).value != true) {
        await tester.tap(box.first, kind: PointerDeviceKind.mouse);
      }
      await _pumpFor(tester, const Duration(seconds: 4));
      // the auto-opened first content hit: its first rendered paragraph containing w; need a 2nd occurrence offscreen
      final hits = _hitsOnScreen(w, list);
      final visible = hits.where((h) => h.endsWith('VISIBLE')).length;
      _note('try "$w" field="${(field.evaluate().first.widget as RtlTextField).controller?.text}" nav=[${_navText()}] hits=$hits');
      final tops = RegExp(r' T(-?\d+) ').allMatches(hits.join(' ')).map((m) => int.parse(m.group(1)!)).toList()..sort();
      if (tops.length >= 2 && tops.length <= 4 && tops[1] - tops[0] > 600 && visible >= 0) {
        chosen = w;
        break;
      }
    }
    if (chosen == null) {
      _note('ABORT: no suitable word');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      return;
    }
    _note('chosen "$chosen" per-link counts=${counts[chosen]}');

    Future<void> shot(String name) async {
      await _pumpFor(tester, const Duration(seconds: 3));
      final size = await windowManager.getSize();
      _note('state $name: nav=[${_navText()}] tiles=${_tiles(list)}');
      _note('state $name: hits=${_hitsOnScreen(chosen!, list)}');
      _note('pre-shot $name ${_noise()} nav=${_navLabels()}');
      _note('ready $name window=${size.width.round()}x${size.height.round()} dpr=${tester.view.devicePixelRatio}');
      File('$_dir/ready_$name.txt').writeAsStringSync(name);
      await _waitUntil(tester, () => File('$_dir/done_$name.txt').existsSync(), timeout: const Duration(seconds: 90));
    }


    Future<void> diag(String name) async {
      final st2 = tab.bloc.state as TextBookLoaded;
      for (final l in links) {
        final c = await l.content;
        final n = countCommentarySearchMatches(content: utils.stripHtmlIfNeeded(c), query: chosen!, displayProfile: st2.commentaryDisplayProfile, partialWordMatch: true);
        final nRaw = countCommentarySearchMatches(content: c, query: chosen, displayProfile: st2.commentaryDisplayProfile, partialWordMatch: true);
        if (n > 0 || nRaw > 0) _note('diag $name link "${utils.getTitleFromPath(l.path2)}" heRef="${l.heRef}" countStripped=$n countRaw=$nRaw');
      }
      for (final tile in find.byType(ExpansionTile).evaluate()) {
        final tileBox = tile.renderObject as RenderBox;
        final tracker = find.descendant(of: find.byElementPredicate((x) => x == tile), matching: find.byType(CommentarySelectionTracker)).evaluate();
        if (tracker.isEmpty) continue;
        final ttl = find.descendant(of: find.byElementPredicate((x) => x == tile), matching: find.byType(Text)).evaluate().map((t) => (t.widget as Text).data ?? '').where((x) => x.isNotEmpty).first;
        final lnk = links.firstWhere((l) => utils.getTitleFromPath(l.path2) == ttl && texts[l]!.contains(chosen!), orElse: () => links.first);
        final content = await lnk.content;
        for (var mi = 0; mi < 3; mi++) {
          final res = commentarySearchMatchTarget(
            renderedBody: () => tracker.first.renderObject,
            content: utils.stripHtmlIfNeeded(content),
            query: chosen!,
            displayProfile: st2.commentaryDisplayProfile,
            matchIndex: mi,
          );
          final rect = res?.call(0, tileBox);
          final rendered = StringBuffer();
          final ps = <RenderParagraph>[];
          void col(RenderObject c) { if (c is RenderParagraph) { ps.add(c); } else { c.visitChildren(col); } }
          col(tracker.first.renderObject!);
          for (final pp in ps) { if (rendered.isNotEmpty && (longLineChunkOf(pp)?.start ?? 0) == 0) rendered.writeln(); rendered.write(pp.text.toPlainText(includeSemanticsLabels: false)); }
          final m = utils.searchMatchRangeAt(rendered.toString(), chosen, mi, partialWordMatch: true, punctuationHidden: st2.commentaryDisplayProfile.removePunctuation);
          final ctxs = m == null ? '' : rendered.toString().substring((m.start - 15).clamp(0, rendered.length), (m.end + 15).clamp(0, rendered.length)).replaceAll('\n', '⏎');
          _note('diag $name tile "$ttl" match $mi resolver=${res == null ? 'null' : rect?.top} range=${m == null ? '-' : '${m.start}-${m.end}'} ctx="$ctxs" tileTop=${tileBox.localToGlobal(Offset.zero).dy.round()}');
        }
      }
      for (final e in find.byType(CommentarySelectionTracker).evaluate()) {
        final paragraphs = <RenderParagraph>[];
        void collect(RenderObject child) {
          if (child is RenderParagraph) { paragraphs.add(child); } else { child.visitChildren(collect); }
        }
        collect(e.renderObject!);
        final text = StringBuffer();
        var chunks = 0;
        for (final p in paragraphs) {
          if (text.isNotEmpty && (longLineChunkOf(p)?.start ?? 0) == 0) text.writeln();
          if (longLineChunkOf(p) != null) chunks++;
          text.write(p.text.toPlainText(includeSemanticsLabels: false));
        }
        final m = utils.searchMatchRangeAt(text.toString(), chosen!, 0, partialWordMatch: true, punctuationHidden: st2.commentaryDisplayProfile.removePunctuation);
        final r = _rectOf(e);
        _note('diag $name body paragraphs=${paragraphs.length} chunks=$chunks len=${text.length} renderedTotal=${m?.totalCount} rect=${r == null ? '-' : _r(r)}');
      }
    }

    await diag('search');
    await shot('search');
    await tester.tap(find.byTooltip('תוצאה הבאה').first, kind: PointerDeviceKind.mouse);
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      _note('t+${i * 100} nav=[${_navText()}] tiles=${_tiles(list)} hits=${_hitsOnScreen(chosen!, list)}');
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    await diag('next1');
    await shot('next1');
    final next = find.byTooltip('תוצאה הבאה');
    final enabled = next.evaluate().isNotEmpty;
    _note('next still present=$enabled');
    await tester.tap(next.first, kind: PointerDeviceKind.mouse);
    await shot('next2');
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
