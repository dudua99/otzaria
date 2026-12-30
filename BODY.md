# topbar30: הסרגל העליון נפרס שוב בגלילה — דיווח בלבד

לא נפתח PR. הממצאים והאפשרויות ב-VERDICT.md.

## מה נבדק
- מי מסמן את `_RenderAdaptiveTopBar` לפריסה בזמן גלילה בקורא הטקסט (תצוגה רגילה ותצוגת טורים) וב-PDF.
- בדיקת ספירה (`debugPrintMarkNeedsLayoutStacks`) בתוך מסך הקורא האמיתי (`TextBookViewerBloc`) עם bloc שמוחלף בו המצב.

## התוצאה
| מצב | פריסות הסרגל ב-dev |
|---|---|
| 3 עדכוני גלילה, linksLoading מתחלף, כותרת זהה | 3 |
| אותו דבר עם שמירת מרכז הסרגל (ניסוי 65034ba05) | 3 (פעולות הסיום) |
| שינוי כותרת | ≥1 (נדרש) |

## בדיקות
- `flutter test test/text_book/view/text_book_toolbar_overflow_test.dart --plain-name 'גלילה שלא'` על dev+הבדיקה: נכשלת (Expected 0, Actual 3).
- `dart analyze` על הקבצים שנגעתי בהם: נקי.
<!-- SUITE -->
