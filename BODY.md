# openupd0101: שתי ההערות של speed89 אחרי עדכון ספרייה (סקירה, בלי קוד)

## הערה 1: הצילום "לפני" של LibraryBloc._runRefresh ריק אחרי עדכון
אחרי `resetLibraryRuntimeState` ‏(`invalidateLibraryCache` מנקה את `_lastSuccessfulLibrary`) הפונקציה `librarySnapshotForRefresh()` מחזירה null. לכן ‏`pathsBeforeRefresh` ריק, כל ספר בר-אינדוקס נכנס ל-`newBooksToIndex`, ו-`booksToCheckForIndex` ריק.

**המשתמש לא רואה את זה:**
- ספר של הספרייה ששורת ה-`book` שלו השתנתה (גם `categoryId`) נמצא ב-`booksTouched` של `seforim_library_updater`, ומשם ב-`changedBookKeys`, וזה אינדוקס מחדש מפורש. עמודות תצוגה בלבד (`orderIndex`, ‏`leadsShelf`, ‏`unlisted`) לא נכנסות, ואין בהן צורך.
- שינוי בטבלאות category, ‏topic או author נחשב `hasChangesOutsideBooksTouched`. אז `requiresFullIndexRefresh` דולק, ורץ reconcile על כל הספרייה (`IndexCheckScope.library`).
- הסינון לפי קטגוריה של ספרי הספרייה במנוע החדש נבנה מהקטלוג של האפליקציה (`CatalogBook.facets`, ‏`categoryPath`), ולא מ-facet שנצרב באינדקס.
- לספר אישי, ה-reconcile (`StampChangeDetector`) משווה את `metadataHash`: כותרת, נושאים ו-facets.
- העבודה הנוספת היחידה: `RunIndexing(books: כל הספרים)`, שמסנן את המאונדקסים בזיכרון (`isBookIndexed`). במצב ידני נשלח `CheckIndexStatus` נוסף.

**מאז:** 06bda89a3 ‏(21.10.2026) ו-c8d03ae8f. **אין הצעה לשורה.**

## הערה 2: ספר רשמי פתוח שתוכנו השתנה בעדכון
**זה באג.** אחרי רענון נטען מחדש רק ספר אישי (`_userBookChangedByLibraryReload` ב-`lib/text_book/view/text_book_screen.dart`, ‏fc1091b24, ‏#4609).

הטקסט נטען בחלונות לפי מספר שורה (`getBookContentRange` דרך `_loadContentWindow`), וכל חלון מתמזג לפי אינדקס לתוך התוכן הקיים (`ApplyBookContentRange`). הרשימה רק גדלה.

**מה המשתמש רואה:**
- כשהחימום ברקע (`_warmContentCacheInBackground`) סיים: הטקסט הישן, עד שסוגרים ופותחים את הספר.
- כשהחימום לא סיים: החלונות שנטענים אחרי העדכון באים מהמסד החדש לפי אותו מספר שורה. בספר שנוספו בו שורות לפני המקום בספר, הטקסט מעורב, עם שורה כפולה או חסרה בתפר. כשנמחקו שורות, הרשימה לא מתקצרת.
- החימום כבוי בתצוגה מפוצלת (`allowBackgroundWarming: !isSplit`, ‏9b041b672) ובטאב שלא גלוי. לכן ספר בתצוגה מפוצלת נשאר טעון בחלקו כל הזמן.

**מי נתקל בזה:** רק מי שספר פתוח אצלו בזמן עדכון, והספר הזה השתנה בעדכון. זה קורה בעדכון בזמן שהתוכנה עובדת, ובעדכון בהפעלה אחרי שחזור טאבים.

**מאז:** הטעינה בחלונות קיימת מ-84fdad04c ‏(14.05.2026), והחלפת המסד בזמן ריצה מ-06bda89a3 ‏(21.10.2026).

**לא נבדק:** קישורים ומפרשים שנטענים אחרי העדכון מהמסד החדש, לצד טקסט ישן. ייתכן שמפרש מוצמד בהם לשורה הלא נכונה. צריך למדוד את זה באפליקציה.

## שורה מוצעת
`upd-openbook bug`:
- **שחזור** באפליקציה האמיתית, עם עדכון ממראה v44 ל-v45. ספר מ-booksTouched שנוספו בו שורות, פתוח (א) עם חימום מלא, (ב) בתצוגה מפוצלת. טקסט ומפרשים, לפני ואחרי.
- **תיקון מינימלי:** להרחיב את `_userBookChangedByLibraryReload` לספר רשמי שנמצא ב-`changedBooksToIndex`. ‏`ReplaceTab` עם `clone()` כבר שומר את המקום. אין מצב חדש.
- **לבדוק גם:** הורדה מלאה (שם `changedBookIds` ריק ורץ reconcile), ותיקון טקסט מתוך התוכנה, שגם הוא מדווח `changedBookKeys`.
- **Branch:** `fix/open-book-after-update-0102`.
