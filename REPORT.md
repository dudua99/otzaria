DONE

8296s real-app shots. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu, 15 GB; Flutter 3.50.1; rustc 1.101.0 (4fe83d837 2026-12-22) (+ 1.99.0 for super_native_extensions); WPE 2.48.7 (tool/ci/download_verified_wpe_sdk.sh, release-URL fallback, sha256 verified) + lunar libicu72 / libavif15 / libdav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib; clang-14; CMakeCache from prepare_native_build_dependencies.py with CMAKE_INSTALL_PREFIX = build/linux/x64/debug/bundle.
BEFORE: 5d32e38bf (upstream/dev, after #8296 merged). AFTER: 983c4dcb8 = head of refactor/shared-reader-book-title-8296s (4 commits on 5d32e38bf).
Library: v41-20261126162443 seforim.db (parts and archive sha256 verified). No search index; auto index update off. Window sizes 1280/1000/900/760 x 800, DPR 1, light theme, LANG=he_IL.UTF-8, Hebrew nav rail in every shot, font NotoSansHebrew-Regular.ttf.
Data: two PDFs of my own, made by the harness with package:pdf (2 pages, outline heading on page 1), opened as PdfBookTab(PdfBook(title, path)): 'קובץ שיעורים' / 'פרק ג: בישול' (pdf_*) and 'קובץ שיעורים בהלכות שבת ומועדים, חלק ראשון' / 'פרק שלישי: הלכות בישול בשבת' (pdflong_1280). Text book: 'משנה ברורה' from the library, TextBookTab(index: 4000) -> 'סימן קסב' (opens with 'ביאור הלכה' in the combined view).

Pixel comparison BEFORE vs AFTER (compare -metric AE; bbox of the difference):
- pdf_1280: AE=0 bbox=0x0+1280+800
- pdf_1000: AE=1718 bbox=201x18+524+61
- pdf_900: AE=0 bbox=0x0+900+800
- pdf_760: AE=0 bbox=0x0+760+800
- pdflong_1280: AE=2367 bbox=275x17+524+61
- text_1280: AE=0 bbox=0x0+1280+800
- text_1000: AE=0 bbox=0x0+1000+800
- text_900: AE=0 bbox=0x0+900+800
- text_760: AE=0 bbox=0x0+760+800

Did not go as planned:
- BEFORE run 1 (first app start on this data root) showed the 'אינדוקס ספרים' toast; repeated, only the clean runs are used.
- AFTER on c04135564 (before the 4th commit): PDF 1280 with the short title differed by 244 px in 47x13+478+62 = the page counter, which moved ~28 px away from the title because the split name/location Row of ReaderBookTitle had mainAxisSize.max (it came from the text reader, where the title width is tight anyway). This broke #4945 (counter next to the title). Fixed in f7ede0a52 (failing widget test, gap 34 px) + 983c4dcb8 (mainAxisSize.min). The final AFTER run is on 983c4dcb8: PDF 1280 is pixel-identical to dev.
- PDF at 760: the title box is 0 px wide in BOTH builds (the page counter and arrows take the centre on dev too); not touched here.
- The test process exits 79 after exit(0) in the harness (all shots taken), as in 8278/8279. FLUTTER ERROR lines: before=0 after=0.

## before log
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
phase=before
text book "משנה ברורה" author=רבי ישראל מאיר הכהן מראדין
[pdf] pdf /root/otzaria-8296s/קובץ שיעורים.pdf bytes=2751
[pdf] page=1 currentTitle="פרק ג: בישול"
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
[before_pdf_1280] AppTopBarTitle=1
[before_pdf_1280] title rect=552,57 221x23 texts=["קובץ שיעורים, פרק ג: בישול"] paragraphs=[full w=221] tooltip=0 selectableAncestors=0
pre-shot before_pdf_1280 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_pdf_1280 window=1280x800 view=1280x800 dpr=1.0
[before_pdf_1000] AppTopBarTitle=1
[before_pdf_1000] title rect=524,57 201x23 texts=["קובץ שיעורים, פרק ג: בישול"] paragraphs=[CUT w=201] tooltip=0 selectableAncestors=0
pre-shot before_pdf_1000 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_pdf_1000 window=1000x800 view=1000x800 dpr=1.0
[before_pdf_900] AppTopBarTitle=1
[before_pdf_900] title rect=524,57 101x23 texts=["קובץ שיעורים, פרק ג: בישול"] paragraphs=[CUT w=101] tooltip=0 selectableAncestors=0
pre-shot before_pdf_900 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_pdf_900 window=900x800 view=900x800 dpr=1.0
[before_pdf_760] AppTopBarTitle=1
[before_pdf_760] title rect=493,57 0x23 texts=["קובץ שיעורים, פרק ג: בישול"] paragraphs=[CUT w=0] tooltip=0 selectableAncestors=0
pre-shot before_pdf_760 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_pdf_760 window=760x800 view=760x800 dpr=1.0
[pdflong] pdf /root/otzaria-8296s/קובץ שיעורים בהלכות שבת ומועדים, חלק ראשון.pdf bytes=2781
[pdflong] page=1 currentTitle="פרק שלישי: הלכות בישול בשבת"
[before_pdflong_1280] AppTopBarTitle=1
[before_pdflong_1280] title rect=524,57 276x23 texts=["קובץ שיעורים בהלכות שבת ומועדים, חלק ראשון, פרק שלישי: הלכות בישול בשבת"] paragraphs=[CUT w=276] tooltip=0 selectableAncestors=0
pre-shot before_pdflong_1280 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_pdflong_1280 window=1280x800 view=1280x800 dpr=1.0
[text] lines=18119 currentTitle="סימן קסב"
[before_text_1280] AppTopBarTitle=2
[before_text_1280] title rect=785,56 253x33 texts=["משנה ברורה, ", "סימן קסב", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[full w=108, full w=76, full w=253] tooltip=0 selectableAncestors=0
[before_text_1280] title rect=152,56 83x33 texts=["ביאור הלכה", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[CUT w=83, CUT w=83] tooltip=1 selectableAncestors=0
pre-shot before_text_1280 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_text_1280 window=1280x800 view=1280x800 dpr=1.0
[before_text_1000] AppTopBarTitle=2
[before_text_1000] title rect=647,56 111x33 texts=["משנה ברורה, ", "סימן קסב", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[CUT w=35, full w=76, CUT w=111] tooltip=1 selectableAncestors=0
[before_text_1000] title rect=64,56 77x33 texts=["ביאור הלכה", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[CUT w=77, CUT w=77] tooltip=1 selectableAncestors=0
pre-shot before_text_1000 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_text_1000 window=1000x800 view=1000x800 dpr=1.0
[before_text_900] AppTopBarTitle=2
[before_text_900] title rect=570,56 88x33 texts=["סימן קסב", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[full w=88, CUT w=88] tooltip=1 selectableAncestors=0
[before_text_900] title rect=64,56 44x33 texts=["ביאור הלכה", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[CUT w=44, CUT w=44] tooltip=1 selectableAncestors=0
pre-shot before_text_900 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_text_900 window=900x800 view=900x800 dpr=1.0
[before_text_760] AppTopBarTitle=2
[before_text_760] title rect=435,56 83x33 texts=["סימן קסב", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[full w=83, CUT w=83] tooltip=1 selectableAncestors=0
[before_text_760] title rect=64,56 72x33 texts=["ביאור הלכה", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[CUT w=72, CUT w=72] tooltip=1 selectableAncestors=0
pre-shot before_text_760 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready before_text_760 window=760x800 view=760x800 dpr=1.0
done
```

### watch.log (before)
```
04:56:11 watching /tmp/w/shots_before
04:57:06 captured before_pdf_1280 wid=8388611 size=1280x800
04:57:11 captured before_pdf_1000 wid=8388611 size=1000x800
04:57:17 captured before_pdf_900 wid=8388611 size=900x800
04:57:22 captured before_pdf_760 wid=8388611 size=760x800
04:57:37 captured before_pdflong_1280 wid=8388611 size=1280x800
04:57:54 captured before_text_1280 wid=8388611 size=1280x800
04:58:00 captured before_text_1000 wid=8388611 size=1000x800
04:58:06 captured before_text_900 wid=8388611 size=900x800
04:58:11 captured before_text_760 wid=8388611 size=760x800
04:58:12 finished
```

## after log (983c4dcb8)
```
lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he
phase=after
text book "משנה ברורה" author=רבי ישראל מאיר הכהן מראדין
[pdf] pdf /root/otzaria-8296s/קובץ שיעורים.pdf bytes=2751
[pdf] page=1 currentTitle="פרק ג: בישול"
xwininfo:  Absolute upper-left X: 0 Absolute upper-left Y: 0 Width: 1280 Height: 800 
window origin x=0 y=0
[after_pdf_1280] AppTopBarTitle=1
[after_pdf_1280] title rect=552,58 221x20 texts=["קובץ שיעורים, ", "פרק ג: בישול"] paragraphs=[full w=119, full w=102] tooltip=0 selectableAncestors=0
pre-shot after_pdf_1280 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_pdf_1280 window=1280x800 view=1280x800 dpr=1.0
[after_pdf_1000] AppTopBarTitle=1
[after_pdf_1000] title rect=524,58 201x20 texts=["קובץ שיעורים, ", "פרק ג: בישול"] paragraphs=[CUT w=99, full w=102] tooltip=1 selectableAncestors=0
pre-shot after_pdf_1000 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_pdf_1000 window=1000x800 view=1000x800 dpr=1.0
[after_pdf_900] AppTopBarTitle=1
[after_pdf_900] title rect=524,58 101x20 texts=["קובץ שיעורים, פרק ג: בישול"] paragraphs=[CUT w=101] tooltip=1 selectableAncestors=0
pre-shot after_pdf_900 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_pdf_900 window=900x800 view=900x800 dpr=1.0
[after_pdf_760] AppTopBarTitle=1
[after_pdf_760] title rect=493,58 0x20 texts=["קובץ שיעורים, ", "פרק ג: בישול"] paragraphs=[CUT w=0, full w=102] tooltip=1 selectableAncestors=0
pre-shot after_pdf_760 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_pdf_760 window=760x800 view=760x800 dpr=1.0
[pdflong] pdf /root/otzaria-8296s/קובץ שיעורים בהלכות שבת ומועדים, חלק ראשון.pdf bytes=2781
[pdflong] page=1 currentTitle="פרק שלישי: הלכות בישול בשבת"
[after_pdflong_1280] AppTopBarTitle=1
[after_pdflong_1280] title rect=524,58 276x20 texts=["קובץ שיעורים בהלכות שבת ומועדים, חלק ראשון, ", "פרק שלישי: הלכות בישול בשבת"] paragraphs=[CUT w=24, full w=252] tooltip=1 selectableAncestors=0
pre-shot after_pdflong_1280 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_pdflong_1280 window=1280x800 view=1280x800 dpr=1.0
[text] lines=18119 currentTitle="סימן קסב"
[after_text_1280] AppTopBarTitle=2
[after_text_1280] title rect=785,56 253x33 texts=["משנה ברורה, ", "סימן קסב", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[full w=108, full w=76, full w=253] tooltip=0 selectableAncestors=0
[after_text_1280] title rect=152,56 83x33 texts=["ביאור הלכה", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[CUT w=83, CUT w=83] tooltip=1 selectableAncestors=0
pre-shot after_text_1280 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_text_1280 window=1280x800 view=1280x800 dpr=1.0
[after_text_1000] AppTopBarTitle=2
[after_text_1000] title rect=647,56 111x33 texts=["משנה ברורה, ", "סימן קסב", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[CUT w=35, full w=76, CUT w=111] tooltip=1 selectableAncestors=0
[after_text_1000] title rect=64,56 77x33 texts=["ביאור הלכה", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[CUT w=77, CUT w=77] tooltip=1 selectableAncestors=0
pre-shot after_text_1000 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_text_1000 window=1000x800 view=1000x800 dpr=1.0
[after_text_900] AppTopBarTitle=2
[after_text_900] title rect=570,56 88x33 texts=["סימן קסב", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[full w=88, CUT w=88] tooltip=1 selectableAncestors=0
[after_text_900] title rect=64,56 44x33 texts=["ביאור הלכה", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[CUT w=44, CUT w=44] tooltip=1 selectableAncestors=0
pre-shot after_text_900 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_text_900 window=900x800 view=900x800 dpr=1.0
[after_text_760] AppTopBarTitle=2
[after_text_760] title rect=435,56 83x33 texts=["סימן קסב", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[full w=83, CUT w=83] tooltip=1 selectableAncestors=0
[after_text_760] title rect=64,56 72x33 texts=["ביאור הלכה", "רבי ישראל מאיר הכהן מראדין"] paragraphs=[CUT w=72, CUT w=72] tooltip=1 selectableAncestors=0
pre-shot after_text_760 navRail he={ספרייה: 1, איתור: 1, עיון: 1, חיפוש: 1, כלים: 1, הגדרות: 1} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready after_text_760 window=760x800 view=760x800 dpr=1.0
done
```

### watch.log (after)
```
05:03:33 watching /tmp/w/shots_after
05:04:35 captured after_pdf_1280 wid=8388611 size=1280x800
05:04:41 captured after_pdf_1000 wid=8388611 size=1000x800
05:04:46 captured after_pdf_900 wid=8388611 size=900x800
05:04:51 captured after_pdf_760 wid=8388611 size=760x800
05:05:05 captured after_pdflong_1280 wid=8388611 size=1280x800
05:05:20 captured after_text_1280 wid=8388611 size=1280x800
05:05:26 captured after_text_1000 wid=8388611 size=1000x800
05:05:31 captured after_text_900 wid=8388611 size=900x800
05:05:36 captured after_text_760 wid=8388611 size=760x800
05:05:36 finished
```

## PNGs (qa-shots/8296s-real @ 2fdf3e4d6)
- after_pdf_1000.png 1000x800
- after_pdf_1280.png 1280x800
- after_pdf_760.png 760x800
- after_pdf_900.png 900x800
- after_pdflong_1280.png 1280x800
- after_text_1000.png 1000x800
- after_text_1280.png 1280x800
- after_text_760.png 760x800
- after_text_900.png 900x800
- before_pdf_1000.png 1000x800
- before_pdf_1280.png 1280x800
- before_pdf_760.png 760x800
- before_pdf_900.png 900x800
- before_pdflong_1280.png 1280x800
- before_text_1000.png 1000x800
- before_text_1280.png 1280x800
- before_text_760.png 760x800
- before_text_900.png 900x800
- crop_pdf_1000.png 1000x108
- crop_pdflong_1280.png 1280x108
