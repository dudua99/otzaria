NOT READY
SCOUT DONE: אין שינוי קוד ואין ענף perf/closedtabs-0101. לשונית שנסגרת לא משאירה זיכרון של Dart, ואין עבודה מיותרת להסיר.
נמדד על ראש #8678 ‏0b92e019e (הבסיס של שורות המהירות), בניית profile ללינוקס, Xvfb, ספרייה v44-20261218123905 (sha256 תקין), 1400x900, semantics כבוי, Flutter 3.50.1.
כלי המדידה הוא mem30_test של perf30-mem בלי שינוי (wip/fix-speed77 @ 63a832d43: mem77_test.dart, run.sh, full_log.txt, full_heap.jsonl).
ה-heap של Dart: עלייה 174.2MB, 18 לשוניות 302.8, אחרי סגירת כולן חוץ מאחת 195.5, ו-12 מחזורי פתיחה וסגירה: 200.7 -> 195.6 (שטוח). אותה תמונה כמו perf30-mem על bcaafd11b.
מה שנשאר אחרי סגירה: הספר הפתוח, ההיסטוריה (תקרה 200), 10 הלשוניות לשחזור (תקרה 10, בלי bloc ובלי תוכן: ניקוי שלהן החזיר 0.3MB). אין _PdfViewerState ואין TextBookBloc של לשונית סגורה.
ה-RSS גדל בכ-40MB למחזור: זה הזיכרון הנייטיבי ש-glibc שומר בזירות, שכבר נבדק ב-pdfmem30 (heaptrack שטוח, MALLOC_ARENA_MAX=2 שטוח). ההחלטה על mallopt/malloc_trim היא של המתחזקים, והמקום של malloc_trim נמצא ב-PR הפתוח #3036.
ביקורת קוד של המסלול של סגירת לשונית מאז bcaafd11b: ‏_tabViewCache מנוקה לפי הלשוניות הפתוחות, ‏_ClosedTabEntry עם תקרה ו-dispose, ‏_disposeTabLater בכל מסלולי ההסרה, ‏ReaderLocationTracker מתנתק, רשימת הקפיצה של Windows מסירה חלון, המטמונים הסטטיים החדשים (Link._loadedLines 400, RangeAnchorText, IdenticalTextGroups 4) עם תקרה.
ממצא קטן של pdfmem30 (ReadingScreenState._paneBeforeModal מחזיק לשונית אחת שנסגרה בזמן שחלונית פתוחה): נשאר. הלשונית כבר משוחררת, זה אובייקט אחד, ותיקון דורש מצב או האזנה חדשים, מה שהמתחזק ביקש לא להציע (11:10Z).
UpdateIndexingProgress גדל ב-74 מופעים למחזור כי האינדוקס רץ ברקע במכונה בלי אינדקס מוכן; זה לא קשור ללשוניות, והגודל זניח. לא נבדק לעומק.
