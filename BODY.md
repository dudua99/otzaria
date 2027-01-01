## מה השתנה

חזרה ל-`pdfrx` מ-pub.dev במקום ה-override ל-fork `Otzaria/pdfrx` @ `b6f53307`.

ה-override נוסף רק כדי לקבל את espresso3389/pdfrx#939 (שחרור ה-crop של מסמך קודם אחרי שהמסמך החדש מיצה את ניסיונות הרינדור) עד שישוחרר. #939 מוזג ב-`9d5dbaf8` ושוחרר ב-pdfrx 3.9.0, ולכן ה-TODO שבשורות 229-235 של `pubspec.yaml` נסגר.

### ההשוואה בין ההצמדה ל-3.9.0
- ל-`b6f53307` יש קומיט אחד בלבד מעל `5ac52cd8` (ה-merge-base), ו-`5ac52cd8` נמצא ב-3.9.0. אין קומיט אחר של ההצמדה שחסר ב-3.9.0.
- הקומיט הזה ו-`0cfe4095` (#939 כפי שמוזג) זהים שורה בשורה; upstream רק העביר את הקוד ל-`internals/pdf_viewer_image_cache.dart` ו-`internals/pdf_viewer_rendering.dart`. קובץ הבדיקה `pdf_viewer_visible_render_state_test.dart` זהה בבית.
- תיקיית `lib/` של החבילה שפורסמה ב-pub.dev (3.9.1) זהה בבית לתג `pdfrx-v3.9.1`.

### מה נכנס יחד עם זה (3.8.1 ← 3.9.1)
- pdfrx 3.9 דורש `pdfrx_engine ^0.11.0`, ולכן גם האילוץ באפליקציה עודכן (`^0.10.7` ← `^0.11.0`). ב-`pubspec.lock` השתנו רק שתי הרשומות: pdfrx 3.9.1 (hosted) ו-pdfrx_engine 0.11.1. שאר הנעילה, כולל `pdfium_flutter 0.4.4`, לא זזה.
- 3.8.2: עמוד הפתיחה והזום נקבעים כבר בפריסה הראשונה, לא ב-microtask אחריה (espresso3389/pdfrx#935). לחיצה ארוכה על עמוד מגיעה רק ממגע ומעט (#937); האפליקציה כבר מניחה את זה (`pdf_book_screen.dart`, "לחיצה ארוכה של ה-PDF מגיעה ממגע").
- 3.8.2: `pdf_viewer.dart` פוצל ל-part files תחת `internals/` (שינוי מבני בלבד).
- 3.9.0: `PdfPageImageObject.clipped` חדש במנוע (#938, תוספת).
- 3.9.1: עצירת `loadOutline` על תוכן עניינים מעגלי (#940).

### בדיקות שהותאמו
- `pdf_reader_position_test` ("קפיצה אחרי חישוב הפריסה גוברת על עמוד הפתיחה"): הבדיקה הניחה שב-post-frame הראשון אחרי טעינה מחדש `pageNumber` עוד null. מ-3.8.2 עמוד הפתיחה כבר 2 באותו frame. התנאי המקדים עודכן; הקפיצה לעמוד 6 עדיין גוברת, וזו הדרישה של הבדיקה.
- `pdf_render_duplication_probe_test`: מזהה את מקור הרינדור לפי נתיב בקובץ ב-stack, והרינדור של הצופה עבר ל-`internals/pdf_viewer_*.dart`. נוסף הנתיב הזה.

אין שינוי בקוד האפליקציה.

## להחלטת המתחזקים
- Otzaria/pdfrx#26 (בשביל #8332, בחירת טקסט בגרירה ב-PDF) פתוח ומבוסס על `b6f53307`. הוא לא מוחל על 3.9 (`pdf_viewer.dart` פוצל; cherry-pick מתנגש). אם רוצים אותו ב-fork, צריך להעביר אותו ל-`internals/pdf_viewer_text_selection.dart` על בסיס `pdfrx-v3.9.1` ולהצמיד שוב, או לשלוח אותו ל-espresso3389/pdfrx. ה-PR הזה לא חוסם את זה, אבל אם #26 ייכנס ל-fork לפני ה-PR הזה, צריך להעביר אותו קודם.
- 3.10.0 כבר יצא (עריכת הערות, PDFium chromium/8244 ב-3.9.2). האילוץ `^3.9.0` מאפשר אותו ב-`pub upgrade`; הנעילה נשארת על 3.9.1.


## בדיקות
כל קבצי הבדיקה שמייבאים pdfrx, וכל `test/pdf_book` ו-`test/printing` (230 קבצים), `flutter test -j 1`, Flutter 3.50.4, Linux:
- dev `8bd2d6a12`: 2764 עברו, 0 נכשלו.
- הענף `fix/pdfrx-390` @ `a55ccaeae` ממוזג עם dev `8bd2d6a12`: 2764 עברו, 0 נכשלו.
- לפני התאמת הבדיקות (על dev `b4e720777`): 2 נכשלו — שתי הבדיקות שלמעלה.
- בדיקה נוספת של QA (לא בענף): פתיחה בעמוד 7 ורענון המסמך, רגיל ותצוגת ספר — העמוד לא עובר דרך 1 בשום פריים, על dev ועל הענף.

`flutter analyze` על כל הפרויקט אחרי מיזוג עם dev: אין בעיות. `dart format` על שני קבצי הבדיקה: נקי.
`flutter pub get` עם Flutter 3.50.4 משאיר את pdfrx 3.9.1 ו-pdfrx_engine 0.11.1; `tool/release/check_lock_hosted_names.py` עובר.
merge-tree מול 62 ה-PR הפתוחים: אין התנגשות חדשה לעומת dev.

<!-- SUITE -->
