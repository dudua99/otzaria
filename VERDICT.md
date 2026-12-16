READY
QA בלתי תלוי ל-7029r2 (worker 00-D). לא נדחפו קומיטים, כי לא נמצא מה לתקן.
ענף: fix/pdf-missing-file-focus-7029 @ 908e2e3ecd0cc092a89668d222436318eaa740fb (2 קומיטים מעל upstream/dev 161265224).
כותרת PR: תיקון issue #7029 — כרטיסיית PDF בלי צפיין (קובץ חסר) מקבלת מיקוד, ו-Ctrl+W לא אובד. Closes #7029 (פתוח, אין PR פתוח שמכסה אותו).
הוכחת כשל: pdf_missing_file_focus_test.dart על upstream/dev 161265224 נכשל (focusedInside: Expected true, Actual false). בענף הוא עובר, וגם pdf_tab_switch_focus_test (#7109) עובר.
הבדיקה עוברת במסלול האמיתי: PdfBookBloc עד PdfBookError, וה-requester האמיתי של FocusRepository.
שורש: אומת. 886c13501 (#7109) רושם requester שממקד את _pdfViewFocusNode. אבל מאז 9ad627a27 הבונה מחזיר SizedBox.shrink כש-_resolvedPdfPath == null, ולכן הצומת לא מחובר והבקשה לא עושה כלום.
התיקון שורשי ומינימלי (6+/1-): בשני הענפים של ה-builder השורש הוא Focus עם אותו צומת. לכן ה-element מתעדכן במקום, ובמעבר מטעינה או משגיאה לצפיין המיקוד לא מתנתק. בדקתי שזה לא פוגע ב-PDF רגיל.
ב-shrink אין onKeyEvent, ולכן Ctrl+W עולה לקיצורים. canRequestFocus עדיין מוגבל לחלונית הפעילה (_isActivePane), כך שבתצוגה משולבת אין גניבת מיקוד.
הנקודה מ-notes ("מקום משותף אחד"): ב-reading_screen אין צומת ברמת הכרטיסייה. הוספת צומת כזה משנה את המיקוד בכל הכרטיסיות. ההחלטה על תיקון נקודתי סבירה, ו-TextBookError מתועד ב-BODY כמחוץ להיקף.
סוויטות (61 נתיבים: pdf_book, shortcuts, tabs, ומייבאי pdf_book_screen/keyboard_shortcuts/focus_repository/reading_screen):
- ענף: 4176 עברו, 3 דולגו, 0 נכשלו.
- dev 161265224 עם הבדיקה: 4175 עברו, 3 דולגו, 1 נכשלה (החדשה בלבד).
dart analyze ו-dart format --set-exit-if-changed נקיים. ui_lint זהה לבסיס (רק היסט של 5 שורות באזהרה קיימת).
merge-tree נקי מול upstream/dev 832400ee1. אין קונפליקט חדש מול 101 ה-PRs הפתוחים.
אין שינוי חזותי ואין הגדרה חדשה. מומלץ לבדוק ב-Windows: תוסף ממוקד, אחר כך פתיחת PDF אישי שהקובץ שלו נמחק, ואז Ctrl+W בלי קליק.
