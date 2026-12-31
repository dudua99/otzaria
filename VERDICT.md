NOT READY
ALREADY FIXED: 5acf9a271 (ypl, 28.12, ישירות ל-dev: "ספרייה, איתור וחיפוש כחלוניות בצד במקום מסך ודיאלוגים") — אין PR, הקומיט נמצא ב-first-parent של dev.
הסיבה בקוד: הקפיצה של #7050 הייתה ברשת הישנה ב-library_browser.dart: PageStorageKey(category) ו-ObjectKey(category) לפי אובייקט, והשלב השני של היברובוקס (deferHebrewBooks ואז ExternalBooksChanged) בונה עותק חדש של הקטגוריות (copyOf ב-mergeHebrewBooksIntoLibrary), ולכן כל הרשת נבנתה מחדש והגלילה התאפסה (הוכח ב-7050h על dev 5d9aabf7e). 5acf9a271 מחק את library_browser.dart כולו (4057 שורות).
בעץ החדש (library_panel.dart + library_drawer_motion.dart:99) מפתח השורה הוא (parentPath, kind, category.path או זהות ה-Book, copy), ומפתח הרשימה קבוע ValueKey('library-tree'). המיזוג משאיר את אותם אובייקטי Book, ולכן אף מפתח לא משתנה בשלב השני. _rebuildVisibleTree (library_bloc.dart:280) לא פולט isLoading, ו-"טוען את הספרייה" מוצג רק כשהעץ עדיין placeholder.
הוכחה (dev aa70ad07f), ענף test/library-hebrewbooks-second-phase-7050b @ e45e8051b (בדיקות בלבד, קומיט אחד):
- test/library/bloc/library_hebrewbooks_second_phase_test.dart: LoadLibrary אמיתי עם נתיב היברובוקס: שלב א' בלי ספרי היברובוקס, אחר כך העץ הממוזג; אחרי שהעץ הוצג אין אף מצב isLoading, searchResults נשאר null, כל נתיבי התיקיות נשמרים וכל ספר הוא אותו אובייקט. עובר על dev.
- test/library/view/library_hebrewbooks_second_phase_test.dart: חלונית הספרייה האמיתית, מדף פתוח, גלילה, ואז העץ הממוזג (ספרים בלי מקום ותיקיית היברובוקס בסוף / ספרים ליד מהדורת אוצריא במדף סגור): 10 פריימים בלי "טוען את הספרייה", שורת ספר ושורת מדף באותו מיקום בדיוק ועם אותם אובייקטי State. עובר על dev.
- רגישות: מוטציה של המפתח לזהות הקטגוריה (כמו בקוד הישן) מכשילה את בדיקת החלונית ("מדף 6 לא נבנית מחדש"); מוטציה של emit(isLoading: true) בשלב השני מכשילה את בדיקת ה-bloc.
בדיקות: test/library בענף ‎+491, 0 כשלים, 0 דילוגים (flutter test -j 1). הענף מוסיף רק 3 בדיקות ולא נוגע ב-lib, כך שהבסיס הוא אותן 488.
analyze ו-format נקיים על שני הקבצים.
הערה: בעיצוב החדש הספרייה היא חלונית צד שנסגרת בהפעלה, וזיכרון הפתיחה והגלילה (LibraryPanelMemory) הוא לחיי ההפעלה בלבד, כך שבזמן השלב השני בהפעלה אין עץ גלוי שיכול לקפוץ. ספר שנוסף למדף פתוח מעל הנראה מוסיף שורה ומזיז את מה שמתחתיו, וזה שינוי תוכן ולא בנייה מחדש.
לרשימת הסגירה: #7050 נפתר בגרסה הבאה שתכלול את 5acf9a271. המדווח השתמש בגרסה ישנה (עם הרשת). ענף fix/library-hebrewbooks-second-phase-7050 כבר לא רלוונטי (הקובץ שהוא מתקן נמחק).
הבדיקות יכולות להיכנס כ-PR נעיצה (Refs #7050) אם המתאם רוצה; אין צורך בתיקון קוד.
אין הגדרה חדשה. אין PR, אין תגובות.
