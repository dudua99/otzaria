SCOUT DONE
אין דליפה בצד Dart, ואין שינוי קוד. אין ענף perf/mem-3012 (שום חיסכון שנמדד לא עבר 20MB לעשר לשוניות בקוד שמותר לגעת בו).
נמדד על upstream/dev bcaafd11b, בניית profile ללינוקס (flutter drive --profile), ספרייה v44, 1400x900, semantics כבוי (ב-testWidgets הוא דלוק כברירת מחדל ומנפח את ה-heap בכ-15MB).
15 לשוניות טקסט + צורת הדף (ברכות) + 2 PDF: אחרי עלייה RSS 1201MB / heap של Dart ‏180MB; אחרי פתיחה 1527/302; אחרי מעבר על כולן 1585/276; אחרי סגירת כולן חוץ מאחת 1474/199; אחרי 5 דקות 1355/197.
ה-heap של Dart חוזר לרמת העלייה (+17MB, זה הספר שנשאר פתוח: 21,032 Link של בראשית). 20 מחזורי פתיחה/סגירה: שיפוע heap ‎-0.17MB למחזור. המחלקות שגדלות (Bookmark/TextBook/ReadingAnchor, _ClosedTabEntry, BookOpenAttempt, Breadcrumb) הן רשימות עם תקרה: היסטוריה 200, לשוניות שנסגרו 10, ניסיונות פתיחה (capacity).
ה-RSS כן גדל: ‎+24.5MB למחזור (RssAnon 828 -> 1338MB עד מחזור 14, ואז שטוח 1254-1308). זה זיכרון נייטיבי: malloc_trim(0) במחזור 16 החזיר רק 52MB מתוך 1330MB.
לפי סוג לשונית (10 מחזורים כל אחד, תהליך נפרד): PDF בלבד (2 קבצים) ‎+15.6MB למחזור, ובפתיחה הראשונה ‎+237MB שלא חוזרים; צורת הדף ‎+8.4; 6 לשוניות טקסט ‎+6.5 עם ירידות באמצע (מתנהג כמו פיצול של ה-allocator ולא כדליפה ליניארית).
מועמד לשורת באג (לא ודאי שזו דליפה, צריך ייחוס נייטיבי): ROW: pdfmem30 bug (Linux/Windows: פתיחה וסגירה של PDF משאירות ~240MB נייטיבי אחרי הפעם הראשונה ו-~8MB לכל קובץ אחר כך; למדוד עם heaptrack/ETW מי מחזיק: pdfrx/pdfium document cache, raster cache, PdfrxEngineWorker).
malloc_trim אחרי סגירת 17 לשוניות החזיר 142MB (RssAnon 867 -> 726). זה זיכרון ש-glibc שומר אצלו, לינוקס בלבד. המקום הטבעי (lib/core/sqlite_memory_release.dart) נמצא ב-PR הפתוח #3036 של mmichaelush, ולכן לא נגעתי בו. ההחלטה היא של המתחזקים.
שחזור: wip/fix-perf30-mem @ 1447113c7 (mem30_test.dart -> integration_test/, gen_pdfs.js, analyze.py, כל ה-logs וה-heap.jsonl). הפקודה ב-BODY.md.
