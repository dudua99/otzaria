# Real shots 7855b
Env: Ubuntu 24.04 native, Flutter 3.50.1, WPE SDK 2.48.7 (+ lunar icu72/avif15/dav1d6, libjpeg.so.62 from libjpeg-turbo 2.1.5), clang-14, he_IL.UTF-8, Xvfb :99 + openbox, RUST_BACKTRACE unset. Font: NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular". Window 1280x800, DPR 1.0.
Library v44-20261218123905 (part-000 896855774120…, part-001 dfbd9a0e…, joined 13ba97ef…, all verified). No search index: the first BEFORE run showed the indexing toast, so BEFORE was run a second time. Only the second run is used, and it has no indexing text, the same as AFTER.
BEFORE = upstream/dev f4a5074dc. AFTER = 91df055a3. Both are on the same machine, library and window. TocExpansionSettings level = expandAll.
Brightness from pixels (the harness's own "dark=" log field reads Theme above MaterialApp and is wrong). Mean gray of the nav pane: light 0.955–0.962, dark 0.136–0.143.
Pixel diff before/after (compare -fuzz 2%): 8036: 1992 px in 14x546+1150+254; 1767: 1392 px in 14x453+1150+303. Light and dark are the same.
Harness: shots_7855_test.dart on qa-shots/7855b-real.
## log AFTER
```
phase=after lib=/root/.local/share/otzaria/books
book id=8036 title=דור המלקטים - מידות
loaded=true
showLeftPane=false toc roots=1
"ניווט" labels=1
toc_8036_light: indexing=[] progress=0 dialogs=0 snackbars=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dark=Brightness.light
toc_8036_light: visible NavTreeTile rows=13
toc_8036_light:   L1 y=254 h=48 x=919..1179 "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים"
toc_8036_light:   L2 y=303 h=42 x=919..1179 "א] מקורות"
toc_8036_light:   L2 y=346 h=42 x=919..1179 "ב] הגדר"
toc_8036_light:   L2 y=389 h=42 x=919..1179 "ג] ציורים"
toc_8036_light:   L2 y=432 h=42 x=919..1179 "ד] עמיתך"
toc_8036_light:   L2 y=475 h=42 x=919..1179 "ה] מדרש"
toc_8036_light:   L2 y=518 h=42 x=919..1179 "ו] גר"
toc_8036_light:   L2 y=561 h=42 x=919..1179 "ז] אשתו"
toc_8036_light:   L2 y=604 h=42 x=919..1179 "ח] אלמנה, יתום"
toc_8036_light:   L2 y=647 h=42 x=919..1179 "ט] אונאה במקח וממכר"
toc_8036_light:   L2 y=690 h=42 x=919..1179 "י] שלא לכנות שם רע לחבירו"
toc_8036_light:   L2 y=733 h=42 x=919..1179 "יא] תשובה"
toc_8036_light:   L1 y=776 h=48 x=919..1179 "בצדק תשפט עמיתך"
toc_8036_light: tiles per level (built)={1: 2, 2: 11}
ready toc_8036_light window=1280x800
toc_8036_dark: indexing=[] progress=0 dialogs=0 snackbars=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dark=Brightness.light
toc_8036_dark: visible NavTreeTile rows=13
toc_8036_dark:   L1 y=254 h=48 x=919..1179 "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים"
toc_8036_dark:   L2 y=303 h=42 x=919..1179 "א] מקורות"
toc_8036_dark:   L2 y=346 h=42 x=919..1179 "ב] הגדר"
toc_8036_dark:   L2 y=389 h=42 x=919..1179 "ג] ציורים"
toc_8036_dark:   L2 y=432 h=42 x=919..1179 "ד] עמיתך"
toc_8036_dark:   L2 y=475 h=42 x=919..1179 "ה] מדרש"
toc_8036_dark:   L2 y=518 h=42 x=919..1179 "ו] גר"
toc_8036_dark:   L2 y=561 h=42 x=919..1179 "ז] אשתו"
toc_8036_dark:   L2 y=604 h=42 x=919..1179 "ח] אלמנה, יתום"
toc_8036_dark:   L2 y=647 h=42 x=919..1179 "ט] אונאה במקח וממכר"
toc_8036_dark:   L2 y=690 h=42 x=919..1179 "י] שלא לכנות שם רע לחבירו"
toc_8036_dark:   L2 y=733 h=42 x=919..1179 "יא] תשובה"
toc_8036_dark:   L1 y=776 h=48 x=919..1179 "בצדק תשפט עמיתך"
toc_8036_dark: tiles per level (built)={1: 2, 2: 11}
ready toc_8036_dark window=1280x800
book id=1767 title=נועם ירושלמי על תענית
loaded=true
showLeftPane=false toc roots=1
"ניווט" labels=1
toc_1767_light: indexing=[] progress=0 dialogs=0 snackbars=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dark=Brightness.light
toc_1767_light: visible NavTreeTile rows=12
toc_1767_light:   L0 y=254 h=48 x=919..1179 "פרק א"
toc_1767_light:   L1 y=303 h=48 x=919..1179 "הלכה א"
toc_1767_light:   L2 y=352 h=42 x=919..1179 "קטע ב"
toc_1767_light:   L2 y=395 h=42 x=919..1179 "קטע ג"
toc_1767_light:   L1 y=438 h=48 x=919..1179 "הלכה ב"
toc_1767_light:   L2 y=487 h=42 x=919..1179 "קטע ב"
toc_1767_light:   L1 y=530 h=48 x=919..1179 "הלכה ג"
toc_1767_light:   L2 y=579 h=42 x=919..1179 "קטע ג"
toc_1767_light:   L2 y=622 h=42 x=919..1179 "קטע ח"
toc_1767_light:   L1 y=665 h=48 x=919..1179 "הלכה ח"
toc_1767_light:   L2 y=714 h=42 x=919..1179 "קטע ב"
toc_1767_light:   L0 y=757 h=48 x=919..1179 "פרק ב"
toc_1767_light: tiles per level (built)={0: 2, 1: 4, 2: 6}
ready toc_1767_light window=1280x800
toc_1767_dark: indexing=[] progress=0 dialogs=0 snackbars=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dark=Brightness.light
toc_1767_dark: visible NavTreeTile rows=12
toc_1767_dark:   L0 y=254 h=48 x=919..1179 "פרק א"
toc_1767_dark:   L1 y=303 h=48 x=919..1179 "הלכה א"
toc_1767_dark:   L2 y=352 h=42 x=919..1179 "קטע ב"
toc_1767_dark:   L2 y=395 h=42 x=919..1179 "קטע ג"
toc_1767_dark:   L1 y=438 h=48 x=919..1179 "הלכה ב"
toc_1767_dark:   L2 y=487 h=42 x=919..1179 "קטע ב"
toc_1767_dark:   L1 y=530 h=48 x=919..1179 "הלכה ג"
toc_1767_dark:   L2 y=579 h=42 x=919..1179 "קטע ג"
toc_1767_dark:   L2 y=622 h=42 x=919..1179 "קטע ח"
toc_1767_dark:   L1 y=665 h=48 x=919..1179 "הלכה ח"
toc_1767_dark:   L2 y=714 h=42 x=919..1179 "קטע ב"
toc_1767_dark:   L0 y=757 h=48 x=919..1179 "פרק ב"
toc_1767_dark: tiles per level (built)={0: 2, 1: 4, 2: 6}
ready toc_1767_dark window=1280x800
DONE after
```
## log BEFORE (2nd run)
```
phase=before lib=/root/.local/share/otzaria/books
book id=8036 title=דור המלקטים - מידות
loaded=true
showLeftPane=false toc roots=1
"ניווט" labels=1
toc_8036_light: indexing=[] progress=0 dialogs=0 snackbars=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dark=Brightness.light
toc_8036_light: visible NavTreeTile rows=13
toc_8036_light:   L1 y=254 h=48 x=919..1179 "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים"
toc_8036_light:   L2 y=303 h=42 x=919..1179 "א] מקורות"
toc_8036_light:   L2 y=346 h=42 x=919..1179 "ב] הגדר"
toc_8036_light:   L2 y=389 h=42 x=919..1179 "ג] ציורים"
toc_8036_light:   L2 y=432 h=42 x=919..1179 "ד] עמיתך"
toc_8036_light:   L2 y=475 h=42 x=919..1179 "ה] מדרש"
toc_8036_light:   L2 y=518 h=42 x=919..1179 "ו] גר"
toc_8036_light:   L2 y=561 h=42 x=919..1179 "ז] אשתו"
toc_8036_light:   L2 y=604 h=42 x=919..1179 "ח] אלמנה, יתום"
toc_8036_light:   L2 y=647 h=42 x=919..1179 "ט] אונאה במקח וממכר"
toc_8036_light:   L2 y=690 h=42 x=919..1179 "י] שלא לכנות שם רע לחבירו"
toc_8036_light:   L2 y=733 h=42 x=919..1179 "יא] תשובה"
toc_8036_light:   L1 y=776 h=48 x=919..1179 "בצדק תשפט עמיתך"
toc_8036_light: tiles per level (built)={1: 2, 2: 11}
ready toc_8036_light window=1280x800
toc_8036_dark: indexing=[] progress=0 dialogs=0 snackbars=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dark=Brightness.light
toc_8036_dark: visible NavTreeTile rows=13
toc_8036_dark:   L1 y=254 h=48 x=919..1179 "סימן רכ"ח סעיף א' - סעיף ה' – אונאת דברים"
toc_8036_dark:   L2 y=303 h=42 x=919..1179 "א] מקורות"
toc_8036_dark:   L2 y=346 h=42 x=919..1179 "ב] הגדר"
toc_8036_dark:   L2 y=389 h=42 x=919..1179 "ג] ציורים"
toc_8036_dark:   L2 y=432 h=42 x=919..1179 "ד] עמיתך"
toc_8036_dark:   L2 y=475 h=42 x=919..1179 "ה] מדרש"
toc_8036_dark:   L2 y=518 h=42 x=919..1179 "ו] גר"
toc_8036_dark:   L2 y=561 h=42 x=919..1179 "ז] אשתו"
toc_8036_dark:   L2 y=604 h=42 x=919..1179 "ח] אלמנה, יתום"
toc_8036_dark:   L2 y=647 h=42 x=919..1179 "ט] אונאה במקח וממכר"
toc_8036_dark:   L2 y=690 h=42 x=919..1179 "י] שלא לכנות שם רע לחבירו"
toc_8036_dark:   L2 y=733 h=42 x=919..1179 "יא] תשובה"
toc_8036_dark:   L1 y=776 h=48 x=919..1179 "בצדק תשפט עמיתך"
toc_8036_dark: tiles per level (built)={1: 2, 2: 11}
ready toc_8036_dark window=1280x800
book id=1767 title=נועם ירושלמי על תענית
loaded=true
showLeftPane=false toc roots=1
"ניווט" labels=1
toc_1767_light: indexing=[] progress=0 dialogs=0 snackbars=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dark=Brightness.light
toc_1767_light: visible NavTreeTile rows=12
toc_1767_light:   L0 y=254 h=48 x=919..1179 "פרק א"
toc_1767_light:   L1 y=303 h=48 x=919..1179 "הלכה א"
toc_1767_light:   L2 y=352 h=42 x=919..1179 "קטע ב"
toc_1767_light:   L2 y=395 h=42 x=919..1179 "קטע ג"
toc_1767_light:   L1 y=438 h=48 x=919..1179 "הלכה ב"
toc_1767_light:   L2 y=487 h=42 x=919..1179 "קטע ב"
toc_1767_light:   L1 y=530 h=48 x=919..1179 "הלכה ג"
toc_1767_light:   L2 y=579 h=42 x=919..1179 "קטע ג"
toc_1767_light:   L2 y=622 h=42 x=919..1179 "קטע ח"
toc_1767_light:   L1 y=665 h=48 x=919..1179 "הלכה ח"
toc_1767_light:   L2 y=714 h=42 x=919..1179 "קטע ב"
toc_1767_light:   L0 y=757 h=48 x=919..1179 "פרק ב"
toc_1767_light: tiles per level (built)={0: 2, 1: 4, 2: 6}
ready toc_1767_light window=1280x800
toc_1767_dark: indexing=[] progress=0 dialogs=0 snackbars=0 nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] dark=Brightness.light
toc_1767_dark: visible NavTreeTile rows=12
toc_1767_dark:   L0 y=254 h=48 x=919..1179 "פרק א"
toc_1767_dark:   L1 y=303 h=48 x=919..1179 "הלכה א"
toc_1767_dark:   L2 y=352 h=42 x=919..1179 "קטע ב"
toc_1767_dark:   L2 y=395 h=42 x=919..1179 "קטע ג"
toc_1767_dark:   L1 y=438 h=48 x=919..1179 "הלכה ב"
toc_1767_dark:   L2 y=487 h=42 x=919..1179 "קטע ב"
toc_1767_dark:   L1 y=530 h=48 x=919..1179 "הלכה ג"
toc_1767_dark:   L2 y=579 h=42 x=919..1179 "קטע ג"
toc_1767_dark:   L2 y=622 h=42 x=919..1179 "קטע ח"
toc_1767_dark:   L1 y=665 h=48 x=919..1179 "הלכה ח"
toc_1767_dark:   L2 y=714 h=42 x=919..1179 "קטע ב"
toc_1767_dark:   L0 y=757 h=48 x=919..1179 "פרק ב"
toc_1767_dark: tiles per level (built)={0: 2, 1: 4, 2: 6}
ready toc_1767_dark window=1280x800
DONE before
```
