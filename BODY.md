# speed77: זיכרון שנשאר אחרי סגירת לשוניות

אין שינוי קוד. הדוח בלבד.

## שיטה
- ראש #8678 ‏0b92e019e, ‏Ubuntu 24.04 (4 ליבות, 15GB), ‏Flutter 3.50.1, בניית profile ללינוקס, Xvfb, ספרייה v44-20261218123905, חלון 1400x900, semantics כבוי.
- הכלי של perf30-mem בלי שינוי: `flutter drive --profile -d linux --driver=test_driver/integration_test.dart --target=integration_test/mem77_test.dart --dart-define=MEM_OUT=/tmp/w/mem --dart-define=CYCLES=12 --dart-define=WAIT_MIN=2`. בכל נקודה: VmRSS/RssAnon/RssFile, ו-getMemoryUsage + getAllocationProfile(gc: true) של ה-isolate הראשי.
- התרחיש: 15 ספרי טקסט + צורת הדף + 2 PDF, מעבר על כולן, סגירת כולן חוץ מאחת, המתנה של 2 דקות, ואז 12 מחזורים של 6 טקסט + צורת הדף + PDF.

## תוצאות
- heap של Dart: עלייה 174.2MB, פתוחות 302.8MB, אחרי סגירה 195.5MB, אחרי 2 דקות 200.8MB. ‏12 מחזורים: 200.7 -> 195.6MB. **אין דליפה ב-Dart.**
- מה שנשאר אחרי סגירה הוא הספר שנשאר פתוח ורשימות עם תקרה: היסטוריה (200), לשוניות לשחזור (10). הלשוניות לשחזור אינן מחזיקות bloc או תוכן: ניקוי הרשימה החזיר 0.3MB.
- אחרי הסגירה: ‏TextBookTab ‏11 (10 לשחזור + הפתוחה), ‏TextBookBloc ‏1, ‏_PdfViewerState ‏0.
- ה-RSS הנייטיבי גדל (RssAnon ‏1361 -> 1796MB ב-12 מחזורים). זה הזיכרון ש-glibc שומר בזירות שלו, לינוקס בלבד, כפי ש-pdfmem30 הראה עם heaptrack ועם MALLOC_ARENA_MAX=2.

## ביקורת קוד
כל מה שמחזיק לשונית אחרי סגירה נבדק ב-0b92e019e: ‏_tabViewCache (מנוקה), ‏_ClosedTabEntry (תקרה 10 ו-dispose), ‏_disposeTabLater (בכל מסלולי ההסרה), ‏ReaderLocationTracker (מתנתק), ‏WindowsJumpListService (מסיר חלון), והמטמונים הסטטיים שנוספו מאז bcaafd11b (Link._loadedLines 400, ‏RangeAnchorText, ‏IdenticalTextGroups 4): לכולם יש תקרה.

## להחלטת המתחזקים
- mallopt(M_MMAP_THRESHOLD) או malloc_trim בלינוקס (pdfmem30). המקום של malloc_trim נמצא ב-PR הפתוח #3036.

## שחזור
wip/fix-speed77 @ 63a832d43: mem77_test.dart, run.sh, gen_pdfs.js, full_log.txt, full_heap.jsonl.

<!-- SUITE -->
