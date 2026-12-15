## מה היה שבור
אחרי "חזרה למיקום הקודם" מופיע חץ הקדימה, אבל הקשה אחת על חץ למטה/למעלה, PageUp/PageDown, או גרירת פס הגלילה (גם לחיצה על המסילה) מחקה מיד את מסלול הקדימה והחץ נעלם. גלילה בגלגלת, במשטח מגע או לחיצה על שורה לא מחקו אותו. מבחינת הקורא זו אותה פעולה – המשך קריאה – ולכן "אין דרך לחזור שוב למיקום ב'" (#7279).

## הסיבה
שתי החלטות שהצטרפו:
- 7fc0322b8 / 7fbdb448d (21.10): גרירת פס הגלילה והקשות הניווט במקלדת שומרות נקודת חזרה אחת דרך `LineScrollController.beginUserNavigation`.
- f776d3ad7 (10.11, כפתור הקדימה): כל `_rememberPosition` מוחק את `_forwardAnchors`, כמו ניווט חדש בדפדפן.

כך גלילה רגילה במקלדת/בפס הגלילה נחשבה ל"ניווט חדש" ומחקה את הקדימה. ב-PDF אותו דבר: פסי הגלילה קוראים ל-`RememberPdfLocation`, ו-`PdfLocationHistory.remember` מוחק את הקדימה.

## התיקון (ברירת מחדל)
- `beginUserNavigation` עדיין שומר נקודת חזרה, אבל לא מוחק את מסלול הקדימה (`_rememberPosition(keepForward: true)`). זה מכסה את החצים ו-PageUp/PageDown ב-`ProgressiveScroll`, את PageUp/PageDown בצורת הדף (`simple_text_viewer`), ואת גרירת פס הגלילה והמסילה.
- ב-PDF: פס הגלילה האנכי והאופקי שולחים `RememberPdfLocation(keepForward: true)`; קפיצות (מעבר לעמוד, תוכן עניינים, הערה אישית, חיפוש) ממשיכות למחוק את הקדימה.
- קפיצה אמיתית (קישור, תוכן עניינים, איתור, `scrollToLine`, "הקטע הבא/הקודם") עדיין מוחקת את הקדימה, כמו היום.
- אין הגדרה חדשה.

**להחלטת המתחזקים:** האם חיצים/PageUp-PageDown/פס הגלילה אחרי "חזרה" צריכים לשמור את הקדימה (מה שמומש כאן, כמו הגלגלת), או להמשיך למחוק אותה כמו "ניווט חדש" בדפדפן. הערה: גם גלילה לכרטיס מפרש מתחת לשורה (`_revealCommentaryCardBelow`, שעוברת דרך `beginUserNavigation`) שומרת עכשיו את הקדימה.

## בדיקות
- `test/text_book/utils/reading_navigation_history_test.dart`: חדשה – אחרי `goBack`, PageDown אמיתי דרך `ProgressiveScroll` שומר `forward=200` ומוסיף נקודת חזרה; `beginUserNavigation` (פס הגלילה) שומר את הקדימה; `goForward` מגיע ל-200; קפיצה חדשה (`scrollToLine`) עדיין מוחקת. נכשלת על dev (`Expected: <200> Actual: <null>`), עוברת בענף.
- `test/pdf_book/pdf_location_history_test.dart`: `remember(..., keepForward: true)` ו-`RememberPdfLocation(keepForward: true)` דרך ה-BLoC שומרים את הקדימה; `RememberPdfLocation` רגיל עדיין מוחק.
- חבילת הבדיקות הקשורות (200 קבצי `_test.dart` שמייבאים את הקבצים שנגעו בהם או את המסכים שמשתמשים בהם), Flutter 3.50.1 כמו ה-CI, `flutter test -j 1`: בענף +2400 ~1 -0; על הבסיס 04dd3bb51 עם קבצי הבדיקה של הענף +2394 ~1 -2. שני הכשלים בבסיס הם בדיוק הבדיקות של התיקון: הבדיקה החדשה ב-`reading_navigation_history_test.dart` (`Expected: <200> Actual: <null>`), וקובץ `pdf_location_history_test.dart` שלא נטען בבסיס כי אין בו `keepForward`.
<!-- SUITE -->
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעו בהם: נקי. `tool/ui_lint_cli.dart`: ללא הפרות חדשות.

## צילומים מהאפליקציה
בניית Linux אמיתית על Xvfb עם הספרייה האמיתית. לפני = dev, אחרי = הענף. אחרי "חזרה" ואז PageDown אחד:

| לפני (dev): חץ הקדימה נעלם | אחרי: חץ הקדימה נשאר |
|---|---|
| ![](https://raw.githubusercontent.com/dudua99/otzaria/64d2165894fb153fc93162259a3cf1e5ccf3b3f0/before_after_pagedown.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/64d2165894fb153fc93162259a3cf1e5ccf3b3f0/after_after_pagedown.png) |

מיד אחרי "חזרה" (לפני ה-PageDown) שני המצבים זהים, וחץ הקדימה מוצג בשניהם:
![](https://raw.githubusercontent.com/dudua99/otzaria/64d2165894fb153fc93162259a3cf1e5ccf3b3f0/after_after_back.png)

Refs #7279
