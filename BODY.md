## פיצול talmud_daf_view.dart (צורת הדף), סבב split29a

הקובץ `lib/tzurat_hadaf/view/talmud_daf_view.dart` (2,446 שורות) חולק לפי נושאים. **רק העברה של קוד, בלי שינוי לוגיקה.**

| קובץ | שורות | מה יש בו |
|---|---|---|
| `talmud_daf_view.dart` | 267 | `TalmudDafView` (מעטפת ה-bloc ומצבי הטעינה), `TalmudDafNavigator`. מייצא את השמות הציבוריים שעברו |
| `talmud_daf_pager.dart` | 1,677 | `TalmudDafPager` ו-`TalmudDafPagerState`: מחזור החיים, המטמון, הבחירה בעכבר ובמגע, הבנייה. גם `DafSegmentTap`, `dafMarkSegmentSource`, `_DelayedLoading`, `_Edge` |
| `talmud_daf_pager_toolbar.dart` | 133 | סרגל הכלים הצף |
| `talmud_daf_pager_zoom.dart` | 135 | הגדלה, התאמה, גרירה, גלגלת, ושמירת קנה המידה |
| `talmud_daf_pager_context_menu.dart` | 115 | תפריט ההקשר וסמן העכבר |
| `talmud_daf_pager_keyboard.dart` | 169 | קיצורי המקלדת (חצים, PageUp/Down, Home/End, Ctrl+A/C/P) |

- `TalmudDafPager` עבר לקובץ Dart נפרד עם ייבואים משלו.
- ארבעת קובצי ה-`part` הם extensions פרטיים על `TalmudDafPagerState`. הם צריכים את המצב הפרטי של אותה מחלקה.
- מתודות שקוראות ל-`setState` נשארו במחלקה: מ-extension הקריאה מסומנת `invalid_use_of_protected_member`, ולכן אי אפשר להעביר אותן בלי לשנות קוד.
- נתיב הייבוא הציבורי לא השתנה. `talmud_daf_view.dart` מייצא את `TalmudDafPager`, `TalmudDafPagerState`, `DafSegmentTap` ו-`dafMarkSegmentSource`. לא נגעתי באף קורא.
- השינוי היחיד בקוד: `maxScale` נכתב `TalmudDafPagerState.maxScale` בשני מקומות בקובץ ה-zoom. extension חייב לציין את שם המחלקה כשהוא ניגש לחבר סטטי שלה.

`lib/printing/view/printing_screen.dart` לא פוצל: PR פתוח #3036 משנה אותו.

## בדיקות
- `split_check.py upstream/dev HEAD`: שמות ברמה העליונה 11 → 11, אף שם לא נעלם. MISSING code 2: שתי שורות ה-`maxScale` שלמעלה.
- ספירת מזהים בכל הקוד: כל מזהה מופיע אותו מספר פעמים לפני ואחרי. ההבדלים הם רק בשורות import/part/export ובכותרות ה-extension.
- `flutter analyze` על כל הפרויקט נקי. `dart format` נקי. ui_lint: 0 הפרות חדשות, ה-baseline לא השתנה.
- `flutter test` מלא, ענף מול dev: ראו VERDICT.
- הפעלה אמיתית ב-Linux תחת Xvfb: האפליקציה עלתה עם ספרייה v44 בלי שגיאות Flutter. בנוסף, `tool/perf_probe/tzurat_hadaf_probe.dart` פתח בסביבה הזו את `TalmudDafView` האמיתי, על מסד עמודים שנבנה מה-fixture של ברכות ב., ודפדף, הגדיל וגרר בלי שגיאות.

<!-- SUITE -->
