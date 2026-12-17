## מה היה שבור
בזמן אינדוקס, לחיצה על "מצב חסכוני" בחלונית ההתקדמות לא הפעילה את המצב החסכוני על האינדוקס שרץ, והלחצן לא נראה לחוץ. כך גם במעבר חזרה למצב רגיל. הבחירה רק נשמרה, ונכנסה לתוקף רק בריצת האינדוקס הבאה.

## הסיבה
בקומיט 5beb7e1cc (התאמת משאבי האינדוקס לחומרה) הלחצן בחלונית הפסיק לשלוח `SetEconomyIndexing` ל-`IndexingBloc`. במקומו הוא שולח `UpdateIndexingResourceMode` ל-`SettingsBloc`, שרק שומר את ההגדרה (`settings_bloc.dart`, `_onUpdateIndexingResourceMode`).
מאז אף קוד ב-lib לא שולח `SetEconomyIndexing`. בגלל זה הבחירה לא מגיעה למנוע הרץ, ו-`state.isEconomy`, שקובע אם הלחצן נראה לחוץ, לא מתעדכן.
אותה בעיה קיימת גם בבחירה של "חסכוני" או "רגיל" בהגדרות ← ספרייה ← "משאבי אינדוקס" בזמן אינדוקס.

## התיקון
- `lib/indexing/indexing_resource_mode_listener.dart` (קובץ חדש): listener אחד על שינוי `indexingResourceMode` ב-`SettingsBloc`. כשאינדוקס רץ, בחירה מפורשת עוברת ל-`IndexingBloc` כ-`SetEconomyIndexing`: "חסכוני" שולח true ו"רגיל" שולח false. זה האירוע הקיים והבדוק, שמחליף את מצב המנוע ופולט מחדש את מצב הלחצן.
- `main_window_screen.dart`: ה-listener נוסף ל-`MultiBlocListener`, ליד ה-listener של `indexUpdateMode`.
- הלחצן וההגדרות לא השתנו. שניהם ממשיכים לשלוח `UpdateIndexingResourceMode`, וההגדרה שמוצגת בהגדרות נשארת מסונכרנת.
- כשאין אינדוקס רץ, הבחירה רק נשמרת, כמו קודם. כך המנוע לא נפתח בעליית התוכנה. "אוטומטי" נבחר מחדש בתחילת הריצה הבאה, כמו שכתוב בהגדרה עצמה ("מתאים למעבד ולזיכרון הזמין בתחילת האינדוקס").
- אין הגדרה חדשה.

הערה על "האינדוקס נתקע" מהדיווח: ב-dev לא נשלחה שום קריאה למנוע בלחיצה על הלחצן, ולכן בקוד אין הסבר לעצירה שהמדווח תיאר. אחרי התיקון, החלפת המצב קוראת שוב ל-`set_economy_indexing` של המנוע (otzaria_search_engine 7.6.1). הקריאה מבצעת commit ל-writer וממתינה לסיום המיזוגים (`wait_merging_threads`) לפני שהיא יוצרת writer בגודל החדש. לכן ייתכנו כמה שניות של המתנה ברגע ההחלפה. זו התנהגות המנוע מאז #834, ולא מדדתי אותה על אינדקס מלא.

Closes #7735

## בדיקות
- בדיקה חדשה `test/indexing/indexing_resource_mode_listener_test.dart` (3 בדיקות): SettingsBloc אמיתי עם IndexingBloc מדומה.
  - בחירת "חסכוני" ואחר כך "רגיל" בזמן אינדוקס שולחת `SetEconomyIndexing(true)` ואחר כך `SetEconomyIndexing(false)`.
  - בחירת "אוטומטי" לא שולחת דבר.
  - כשאין אינדוקס רץ לא נשלח שום אירוע.
  - על upstream/dev הבדיקה נכשלת, כי אין שם listener.
- הבדיקות הקשורות הן test/indexing, test/work_status ו-test/settings/engine, ועוד 30 קבצים שמייבאים את main_window_screen, את indexing_work_status או את indexing_resource_policy. הורצו עם `flutter test -j 1`:
  - ענף: 960 עברו, 1 נכשל, 0 דולגו.
  - בסיס (upstream/dev 796a8aa69): 957 עברו, 1 נכשל, 0 דולגו.
  - הכישלון זהה בשניהם: `test/navigation/small_screens/small_screens_fixture.dart` הוא קובץ עזר בלי main, ולא בדיקה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.

<!-- SUITE -->
