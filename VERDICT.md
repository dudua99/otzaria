NOT READY
כבר תוקן ב-upstream/dev — אין צורך ב-PR. אומת בבדיקה אמיתית (לא ניחוש).
התקלה: קיצור "חיפוש בספר הפתוח" שהוגדר לאות בודדת (א = המקש הפיזי T) הופעל מתוך שדה החיפוש של חלונית המפרשים בספר, ופתח את חלונית החיפוש בספר.
שורש: ב-_handleGlobalKeyEvent (lib/text_book/view/text_book_screen.dart) לא הייתה בדיקת "עריכת טקסט" לפני התאמת הקיצורים; ה-Focus של הספר עוטף גם את חלונית המפרשים, ולכן אות רגילה בשדה הפעילה את openSearchFromToolbar.
תוקן ב-9622c2bc1 ("תקן מסירת קיצורי ספר ושמור על AltGr וקדימות Escape", yom-chadash, 25.11 09:17 UTC) שהוסיף ShortcutHelper.shouldIgnoreWhileEditing בראש ה-handler. הדיווח נשלח לפני כן (תגובה ראשונה בשרשור 25.11 08:43 UTC; גרסה 0.9.98+99803 — אותו מספר גרסה עדיין ב-dev).
הוכחה: בדיקת widget זמנית (TextBookScreen במצב מפוצל, פתיחת "הצג מפרשים" → "חיפוש" במפרשים, קיצור currentWindowSearchKey='t', שליחת KeyT עם התו 'א'):
 - על 9622c2bc1^ — נכשלת: נשלח ToggleLeftPane(true) (חלונית החיפוש בספר נפתחת).
 - על upstream/dev 9f63ecafc3a5 — עוברת: אין אירוע, הפוקוס נשאר בשדה המפרשים.
מסלולים נוספים ב-dev מוגנים: handleCommentatorsTabShortcuts (כרטיסיית מפרשים נפרדת, מאז 971a3fa53 מ-19.10), ה-Focus של ספר PDF (pdf_book_screen.dart:4574), _handleKeyEvent וה-early handler הדינמי ב-keyboard_shortcuts.dart.
ענף עבודה: לא נדחף (אין שינוי קוד). קובץ הבדיקה הזמנית מצורף כאן: verify6013-dev.patch (מול upstream/dev).
מומלץ: לסגור את #6013 כ"תוקן ב-9622c2bc1" (או לבקש מהמדווח לאמת בגרסה הבאה). אם רוצים בדיקת רגרסיה קבועה — אפשר להוסיף את הבדיקה המצורפת כ-PR קטן של בדיקה בלבד.
אין הגדרה חדשה. אין בדיקה חזותית נדרשת.
