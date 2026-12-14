## מה נבדק
test/pdf_book/ — קובץ אחד נבדק לעומק (pdf_book_full_journey_test.dart, 8 בדיקות) מול pdf_book_bloc_test.dart; בנוסף סריקת כל התיקייה (בדיקות בלי קביעות, שמות/גופים כפולים — לא נמצאו). פסקי דין בקובץ: הסרת כפילות 3, חיזוק 1, שאר 4 נשארו (ניווט טאבים של TabsBloc ו-DocumentLoadFailed).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 2ef718f19 | test/pdf_book/pdf_book_full_journey_test.dart:111 "מסע קריאה שלם: פתיחת PDF, חיפוש, חלוניות, זום, תצוגה, הגדרות, סגירה" | `PdfBookBloc` (lib/pdf_book/bloc/pdf_book_bloc.dart) — נוצר ב-PDF tab בכל פתיחת PDF | כל שלב נבדק בנפרד עם אותן קביעות; הצעדים `LoadPerBookSettings/Save/Reset` ו-`ZoomIn/Out/Reset` בלי קביעה בכלל | pdf_book_bloc_test.dart:146,163,245,383,462,665,731,773,904,1337 | הסרה |
| 2 | 2ef718f19 | :254 "אירועים על Initial לפני DocumentReady → מוזנחים" | אותו bloc | אותה קביעה (המצב נשאר Initial) | pdf_book_bloc_test.dart:395 (UpdateZoom), :709 (ToggleLeftPane) עם `expect: () => []` | הסרה |
| 3 | 2ef718f19 | :275 "spacingValues מעדכן מרווחים בין מילים" | אותו bloc | אותו קלט וקביעה | pdf_book_bloc_test.dart:822 | הסרה |
| 4 | e64c20abf | :296 "מחזור searchMode: exact → fuzzy → advanced" | `UpdateSearchOptions` ב-pdf_book_bloc.dart:710 | קבעה רק את המצב הסופי exact — שהוא גם ההתחלתי, ולכן עברה גם כשהאירוע התעלם מ-searchMode | pdf_book_bloc_test.dart:789 (fuzzy בלבד; לא כולל advanced) | חיזוק: איסוף כל המצבים וקביעה של [fuzzy, advanced, exact]. מוטציה: pdf_book_bloc.dart:710 `event.searchMode ?? current.searchMode` ← `current.searchMode`: הישנה עוברת, החדשה נכשלת |

## בדיקות
- test/pdf_book כולה: בסיס 1279 עברו; ענף 1276 עברו, 0 נכשלו. ההפרש 3 = בדיוק שלוש ההסרות.
- כיסוי lib/pdf_book/bloc/pdf_book_bloc.dart (עם bloc_test+journey): 385 שורות מכוסות בבסיס ובענף.
- dart analyze ו-dart format נקיים (הוסרו ייבואים שנשארו לא בשימוש); רק קובץ אחד תחת test/ שונה.

- QA בלתי-תלוי (Flutter 3.50.1): מוטציות ב-`lib/pdf_book/bloc/pdf_book_bloc.dart` מול הבדיקות שנשארו — `sidebarWidth`, `loadSucceeded`, `spacingValues`, `searchMode` — כולן נכשלות. מוטציית "אותו layoutMode" (הסרת ה-return) שורדת גם בבסיס עם מסע הקריאה המקורי, כי Bloc לא פולט מצב שווה (Equatable) — לא אבד כיסוי. בדיקת searchMode הישנה עוברת תחת המוטציה, החדשה נכשלת.
- כיסוי `pdf_book_bloc.dart` מהבדיקות (bloc_test + journey) בענף: 385 שורות — תואם.

<!-- SUITE -->
