READY
ענף: perf/toc-from-reader-btn-toc @ f7c6559378 (fast-forward מ-d02e9fe2b6; בסיס upstream/dev 4d8293300). כותרת: העתקה עם כותרת: הנתיב מעץ הכותרות שכבר בקורא, בלי לטעון אותו שוב מהמסד. Refs #1692.
מקרה שבו התוצאה הייתה גרועה יותר, ותוקן ב-QA: קורא שעץ הכותרות שלו ריק אף שבספרייה יש עץ. getBookTocFromDb מחזיר null על כל שגיאת SQL, loadBookTocFallback מחזיר אז [], והקורא נפתח עם עץ ריק. בענף ההעתקה קיבלה רק `ספר, הלכה א`, וב-dev (קריאה חוזרת) `ספר, פרק א, הלכה א`.
  - 4b6de40c4 בדיקה (reader_paragraph_copy_test: "a reader whose TOC read failed (empty) still reads the book's TOC"): נכשלה על d02e9fe2b, עוברת עכשיו.
  - f7c655937 תיקון: העץ שבקורא נלקח רק כשאינו ריק; אחרת קוראים מהספרייה כמו ב-dev. ספר בלי כותרות בכלל מתנהג כמו ב-dev, ולכן אין רגרסיה.
‼ לפני הצירוף ל-#8160: בסימניות (f5eb18c8f) יש אותו דפוס: `refFromTocList(index, state.tableOfContents)` עם עץ ריק נותן סימנייה עם שם הספר בלבד, וב-dev `refFromIndex(index, state.book.tableOfContents)` קרא שוב. הצעה (section_bookmark.dart ו-commentators_tab_screen.dart): `state.tableOfContents.isEmpty ? await refFromIndex(index, state.book.tableOfContents) : refFromTocList(index, state.tableOfContents)`, כולל החזרת בדיקת mounted במסלול הזה. לא נגעתי בענף של #8160.
נבדק ונמצא תקין: Markdown (העץ והתוכן שניהם מהשורות המוצגות: עקבי, טוב מ-dev); ספר שהוחלף בעדכון ספרייה בזמן שהקורא פתוח (העץ והתוכן מאותה גרסה); תצוגה רציפה (אותו index ואותו content); צורת הדף התלמודית (state.book/state.content/state.tableOfContents מאותו מצב); עמודת צורת הדף עם reportBook (null, כמו dev); מפרש = ספר אחר (null, כמו dev); חלון שני (לכל חלון בלוק ועץ משלו); אף אירוע לא מחליף את tableOfContents במצב (רק פתיחה/טעינה מחדש).
השוואה משלי (זרע 2412, v44 לקריאה בלבד + עותק לאפליקציה, דרך TextBookRepository.getTableOfContents האמיתי מול book.tableOfContents): 100 ספרים, 61 בלי כותרת רמה 2, 800 מקומות (חלון 100 שורות + ספר מלא): 0 הבדלים בנתיב, 0 הבדלים בעץ, 0 עצים ריקים. (ההשוואה של המחבר השוותה dbToc מול dbToc, כלומר זהות מובנית; שלי עוברת במסלול של הבלוק.)
לוח: plain ו-HTML נבנים מאותו finalText/כותרת (formatTextWithHeaders) — השינוי רק בנתיב, ולכן שניהם זהים ל-dev בכל מקום שהנתיב זהה.
בדיקות: 115 קבצים שמייבאים את הקבצים שנגעו בהם — ענף 1,393 עברו / 0 נכשלו; בסיס 4d8293300 1,390 / 0. בדיקת Ctrl+C של המחבר נכשלת על הבסיס (Actual 'ספר, הלכה א').
dart analyze נקי; dart format נקי על 9 הקבצים; ui_lint exit 0. pubspec.lock לא השתנה.
קונפליקטים: git merge-tree נקי מול upstream/dev b872addec ומול fix/bookmark-address-memory-r24-dup (f5eb18c8f).
BODY.md: גוף משותף ל-#8160 (סימניות + העתקה). את טבלת המספרים של הסימניות מהטקסט הנוכחי של #8160 (לא היה לי גישה אליו: api.github.com חסום) יש להעתיק לחלק "סימניות", יחד עם שורות ה-Refs שלו.
בדיקה חזותית: לא נדרשת (אין שינוי UI).
