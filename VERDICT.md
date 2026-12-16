READY
7029r2: שוחזר בבדיקה במסלול האמיתי של PdfBookBloc (קובץ חסר → PdfBookError) ותוקן בשורש. Closes #7029 (פתוח, משויך ל-dudua99, אין PR פתוח שמכסה).
ענף: fix/pdf-missing-file-focus-7029 @ 908e2e3ecd0cc092a89668d222436318eaa740fb. 2 קומיטים מעל upstream/dev 161265224: בדיקה (f68fd2651), תיקון (908e2e3ec, 6+/1-).
כותרת PR: תיקון issue #7029 — כרטיסיית PDF בלי צפיין (קובץ חסר) מקבלת מיקוד, ו-Ctrl+W לא אובד
שורש: 886c13501 (#7109) ממקד את _pdfViewFocusNode, אבל ה-Focus שלו נבנה רק כש-_resolvedPdfPath != null (9ad627a27). בקובץ חסר הוא נשאר null, והבקשה לא עושה כלום.
תיקון: כשאין צפיין, Focus עם אותו צומת סביב SizedBox.shrink. זה אותו Focus באותו מקום, ולכן אין שינוי כשהצפיין נבנה.
עובדה מהבדיקה (לפי notes, סעיף 1): ניתוק הצומת הממוקד לא משאיר primaryFocus == null. Flutter (FocusAttachment.detach → unfocus(previouslyFocusedChild)) מעביר את המיקוד ל-FocusScopeNode של ה-route. גם הוא מעל מאזין הקיצורים, ולכן Ctrl+W אובד באותה דרך. בדוח 'none' פירושו null או root scope (describeFocus: context == null).
בדיקות: ענף 4180/3 דולגו/0 נכשלו. dev 4179/3/1, ונכשלה רק החדשה (62 נתיבים: pdf_book, shortcuts, tabs ומייבאי pdf_book_screen/keyboard_shortcuts/focus_repository).
analyze, format ו-ui_lint נקיים. merge-tree נקי. אין קונפליקט חדש מול 119 PR פתוחים (#3036, #6220, #7505 ו-#7528 נוגעים בקובץ, לא באזור הזה).
התאום שנבדק ולא תוקן (מתועד ב-BODY): TextBookError. בו אין מבקש בכלל, כי CombinedView לא נבנה. זה דפוס אחר, ולא היה בדוח.
מקום משותף אחד: אין ב-reading_screen צומת ברמת הכרטיסייה. הוספת צומת כזה משנה את המיקוד בכל הכרטיסיות, ולכן נבחר התיקון הנקודתי בשורש.
אין שינוי חזותי ואין צילומים. מומלץ לבדוק ב-Windows: תוסף ממוקד, אחר כך פתיחת PDF אישי שהקובץ שלו נמחק, ואז Ctrl+W בלי קליק.
