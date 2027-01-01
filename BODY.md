## צורת הדף: התצוגה לא נבנית מחדש בכל דפדוף

### מה היה
בכל דפדוף בצורת הדף `_refreshPagesProtection` (lib/tzurat_hadaf/view/talmud_daf_strategy.dart) מחשב את ההגנה של העמודים המוצגים, ובסוף קורא ל-`setState`, גם כשההגנה שיצאה שווה לזו שכבר מוצגת. כמעט תמיד היא `BookProtection.none` לפני הדפדוף ואחריו. כך כל דפדוף בנה מחדש את כל `TalmudDafBookView`: ה-FutureBuilder, את `TalmudDafView`, את הסרגל, ובלשונית של ספר גם את `AdaptiveSidePane` ואת חלונית המפרשים. במסך לא השתנה כלום.
ההתנהגות קיימת מאז efdd0759c (15.12, "צורת הדף הקבועה: בחירה, תפריט הקשר, העתקה וקיצורים במסלולי הקורא").

### התיקון
`setState` נקרא רק כשההגנה החדשה שונה מהקודמת. `BookProtection` הוא `Equatable`, ולכן מספיקה השוואה. כשעמוד עם ספר מוגן נכנס לתצוגה או יוצא ממנה, התצוגה נבנית כמו קודם והכיתוב מתעדכן.
כל השדות האחרים שהבנייה קוראת משתנים דרך `setState` משלהם (`_paneOpen`, `_refreshCommentary`, `_location`), ולכן הם לא נשענו על הבנייה הזאת.

### מספרים
- בדיקת הספירה: בשלושה דפדופים, שבאחד מהם ההגנה משתנה, `TalmudDafBookView` נבנה בכל דפדוף ב-dev (`[1, 1, 1]`). בענף הוא נבנה רק בדפדוף שמשנה את ההגנה (`[0, 1, 1]`).
- ספירה מקומית של כל הרכיבים שנבנים מחדש (debugOnRebuildDirtyWidget, בדיקת ווידג'ט בלי לשונית, 3 דפדופים): 1,192 ב-dev ו-597 בענף. `TalmudDafPager` וכפתורי הסרגל נבנים פעם אחת בכל דפדוף במקום פעמיים. עם לשונית החיסכון גדול יותר, כי גם החלונית כבר לא נבנית.
- זמן באפליקציה האמיתית לא נמדד.

## בדיקות
- `test/tzurat_hadaf/talmud_daf_turn_rebuild_test.dart` (חדש): נכשל על dev (`Expected: [0, 1, 1]`, `Actual: [1, 1, 1]`) ועובר בענף.
- `test/tzurat_hadaf` ו-`test/text_book/bloc/text_book_bloc_test.dart`: בענף 721 עברו, 8 דולגו, 1 נכשל. על dev ‏720 עברו, 8 דולגו, 1 נכשל. הכישלון זהה בשניהם: `daf_selection_actions_test.dart` לא מתקמפל ב-dev (`DafBookLayout.pairs` הוסר ב-#8577, התיקון ב-#8584). ההפרש הוא הבדיקה החדשה.
- `dart analyze` על lib/tzurat_hadaf ועל הבדיקה: נקי. `dart format`: נקי. ui_lint: ‏exit 0, ה-baseline לא השתנה.
<!-- SUITE -->
