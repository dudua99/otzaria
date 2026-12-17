## מה היה שבור
בזמן אינדוקס, לחיצה על "מצב חסכוני" בחלונית ההתקדמות (או בחירה בהגדרות ← ספרייה ← "משאבי אינדוקס") לא סימנה את הלחצן כלחוץ. הסימון הופיע רק אחרי שהמנוע הוחלף בפועל, וזה קורה בסוף הספר או האצווה הנוכחיים, ואחר כך רק בדיווח ההתקדמות הבא. בספר גדול או בקובץ PDF ארוך הלחצן נשאר לא לחוץ זמן רב, ונראה כאילו הלחיצה לא נקלטה. גם לחיצה שנייה בזמן הזה לא החזירה את הבחירה, כי כיוון ההחלפה חושב לפי המצב הישן שהוצג.

## הסיבה
בקומיט 5beb7e1cc (התאמת משאבי האינדוקס לחומרה) הלחצן עבר לשמור את הבחירה ב-`SettingsBloc` (`UpdateIndexingResourceMode`). המנוע מוחלף רק בגבול של ספר או אצווה (`_applyResourcePolicy` ב-`indexing_repository.dart`). זה מכוון: ההחלפה מבצעת commit ל-writer, ו-commit באמצע ספר היה חותם ספר חלקי. אבל הסימון של הלחצן (`IndexingInProgress.isEconomy`) נלקח רק ממצב המנוע בפועל (`isEconomyIndexing`), ושום דבר לא עדכן את `IndexingBloc` בזמן הבחירה.

## התיקון
- הלחצן מסומן לפי הבחירה: `IndexingRepository.requestsEconomyIndexing` מחזיר "חסכוני" או "רגיל" לפי הבחירה השמורה. כשהבחירה היא "אוטומטי", הוא מחזיר את מצב המנוע. `_applyResourcePolicy` קוראת את הבחירה מאותו מקום (`_resourceMode`).
- אירוע `IndexingResourceModeChanged` פולט מחדש את מצב ההתקדמות. ה-listener ב-`main_window_screen.dart` (`indexingResourceModeListener`) שולח אותו בכל שינוי של `indexingResourceMode`.
- המנוע לא מוחלף באמצע ספר. ההחלפה נשארת בגבול הספר או האצווה, בדיוק כמו ב-dev.
- אין הגדרה חדשה.

ב-diagnostics, השדה `economy` במצב האינדוקס מציג עכשיו את הבחירה. מצב המנוע בפועל ממשיך להופיע ב-`economy` של ספק החיפוש.

על "האינדוקס נתקע" מהדיווח: מדדתי את `set_economy_indexing` (‏commit + wait_merging_threads) של otzaria_search_engine 7.6.1 על אינדקס שנבנה מ-1,582,312 שורות אמיתיות של ספרייה v43 (אינדקס של 678MB). 26 החלפות באמצע הבנייה לקחו בין 44ms ל-871ms. על אינדקס מלא (כ-2.4GB) לא מדדתי. בגודל שנבדק ההחלפה עצמה אינה עצירה ארוכה. ההמתנה המורגשת היא עד סוף הספר הנוכחי, וזה מה שהתיקון מסתיר מהמשתמש כשהלחצן מסומן מיד.

Closes #7735

## להחלטת המתחזקים
- האם להוסיף ל-tooltip של הלחצן משפט "נכנס לתוקף בסיום הספר הנוכחי", כמו בלחצן ההשהיה? לא הוספתי.

## בדיקות
- `test/indexing/bloc/indexing_bloc_test.dart`, קבוצה חדשה "בחירת משאבי האינדוקס בזמן ריצה" עם IndexingBloc אמיתי:
  - "חסכוני" מסמן את הלחצן מיד ולא קורא למנוע.
  - "רגיל" משחרר את הלחצן מיד, גם כשהמנוע עדיין חסכוני.
  - "אוטומטי" משאיר את מצב המנוע.
  - ריצה שמתחילה מציגה את הבחירה השמורה עוד לפני החלפת המנוע. על upstream/dev 796a8aa69 הבדיקה הזאת נכשלת התנהגותית (isEconomy=false).
- `test/indexing/indexing_resource_mode_listener_test.dart`: כל שינוי ב-SettingsBloc מגיע ל-IndexingBloc, ולא נשלח `SetEconomyIndexing`.
- הבדיקות הקשורות הן test/indexing, test/work_status ו-test/settings/engine, ועוד 67 קבצים שמייבאים את הקבצים שנגעתי בהם. הורצו עם `flutter test -j 1`:
  - ענף: 2365 עברו, 1 דולג, 1 נכשל.
  - בסיס: 2360 עברו, 1 דולג, 1 נכשל.
  - הכישלון זהה בשניהם: `test/support/personal_notes_search_host.dart` הוא קובץ עזר בלי main.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. `dart tool/ui_lint_cli.dart --check` תקין (0 חדשות).

<!-- SUITE -->
