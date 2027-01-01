# speed51 — סגירת התוכנה ושמירה: אין עבודה כפולה להסיר

נבדק על upstream/dev 23f98fdfd: כל מסלול הסגירה ב-`lib/core/window_listener.dart` (`_handleWindowClose`, `_shutdownProcessUpToFlush`, `_closeWindowScoped`, `_shutdownProcessAfterFlush`) וכל מה שנרשם ב-`PreCloseRegistry` (TabsBloc, HistoryBloc, AppReportBloc, BookReportDraftCubit, SemanticDwellBinding).

## מדידה (ספירה)
בדיקת probe מקומית (לא נדחפה) ב-`test/tabs/bloc/tabs_bloc_test.dart` עם `_CountingTabsRepository`, ‏20 כרטיסיות:
- `PreCloseRegistry.runAll()` בלי שינוי מאז השמירה האחרונה: **1** שמירה מלאה.
- מיד אחרי החלפת כרטיסייה: **1** (הכתיבה של האינדקס בלבד מבוטלת, אין כתיבה כפולה).
- `TabsBloc.close()` אחרי ה-flush: שמירה נוספת ב-bloc, אבל בסגירת חלון משני `suspend()` מבטל את המשבצת ו-`saveTabs` חוזר בלי לכתוב. ביציאה מהתוכנה `close()` לא נקרא בכלל.

## למה לא נשאר מה להסיר
- שמירת הכרטיסיות בסגירה נדרשת: דפדוף בתוך כרטיסייה לא מפעיל שמירה (יש על זה בדיקה קיימת).
- כתיבת ההיסטוריה בסגירה מעדכנת את createdAt של הספר הנוכחי. ההיסטוריה מקובצת לפי תאריך, ולכן דילוג עליה משנה את מה שהמשתמש רואה.
- Hive.close ו-WindowPersistence.saveNow כבר הוסרו בעבר (ההערה ב-window_listener.dart).
- שום צעד לא נכתב פעמיים לאותו מקום.

פירוט בטבלה ב-TABLE.tsv. אין ענף perf/close-0101 ואין שינוי קוד.
לא נמדד: זמן קיר של סגירה באפליקציה האמיתית (Xvfb). בלינוקס רוב הזמן הוא בכיבוי WebView/HTTP, שאינם כתיבה כפולה.

## בדיקות
- probe: ‎+1 (עבר, הודפסו הספירות למעלה). הוסר מהעץ אחרי הריצה.
<!-- SUITE -->
