READY
WINDOWS-CHECK (מקומי, לא חובה): PDF פתוח, אחרי מזעור ושחזור העמודים מצוירים מחדש; הפעלה מקיצור דרך במצב "ממוזער" (LoadLibrary מחכה לפריים, ולכן ירוץ רק בשחזור; ראו למטה).
ענף: perf/minimised-3012 @ 574229d45, בלי קומיטים של QA. מתמזג נקי ל-dev העדכני 9d6985205e.
כותרת PR: ביצועים: חלון ממוזער ב-Windows מוסתר בעיני המנוע ומפסיק לצייר. ‏Refs #1692.
סקירת הקוד (flutter_window.cpp, 14 שורות): ההודעות WM_SIZE (מזעור, שחזור, הגדלה) ו-WM_SHOWWINDOW עוברות ל-ProcessExternalWindowMessage עם ה-HWND של ה-view, לפני ש-window_manager בולע אותן. בשחזור רגיל מגיע SIZE_RESTORED, ובשחזור לחלון מוגדל SIZE_MAXIMIZED, ושניהם מחזירים את ה-view. SIZE_RESTORED חוזר בכל שינוי גודל, אבל הפעולה אידמפוטנטית. חלון Dart נוסף שגלוי משאיר את האפליקציה גלויה.
נכשל ב-dev ועובר בענף, ב-windows-2025 (הרצות 52751402372 ו-52753633728): הבדיקה של הענף עוברת. התרחישים שלי עוברים בענף, וב-dev נכשלים כבר במזעור (inactive).
התרחישים שלי (QA): שינוי גודל; Timer ממשיך לרוץ במזעור; endOfFrame מסתיים אחרי שחזור; הגדלה, מזעור ושחזור; hide ואז show. כולם עוברים. במסך מלא window_manager.minimize() לא עושה כלום, וכך גם ב-dev.
סקירה של מי שמגיב ל-hidden ב-lib/: ‏sqlite_memory_release (נכתב בשביל זה), ‏pdf_book_screen (משחרר תמונות), ‏reading_screen (שמירה, קרתה כבר ב-inactive). התוספים מטופלים ב-AppWindowListener, וב-dev הם כבר מושהים במזעור. ‏indexing_yield בודק framesEnabled, ולכן האינדוקס לא נעצר.
שינוי התנהגות (לא נסיגה, וכך כבר בלינוקס): כל await endOfFrame שמתחיל בזמן שהחלון מוסתר מחכה לשחזור. לדוגמה, חימום התוכן של ספר (text_book_bloc:3496) נעצר. ובהפעלה ממוזערת, LoadLibrary שמחכה ל-endOfFrame אחרי presentMainWindow (main_window_screen.dart:955-971) ירוץ רק בשחזור. אם רוצים שהקטלוג ייטען גם בהפעלה ממוזערת, צריך timeout כמו ב-searching_tab.dart:131.
dart analyze על בדיקת ה-QA נקי. merge-tree מול dev ‏9d6985205e נקי.
ניקוי לרכז: מחיקת ענף tmp/qa-min30-1798634218 החזירה 403 מכאן, וגם tmp/min30-* של הכותב.
worker: 99-U7
