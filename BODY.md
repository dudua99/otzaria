## מה היה שבור
במצב מנותק לוח השנה המשיך לפנות לרשת ברקע. #7006 הסתיר את פקדי Google במסך הלוח, אבל ה-`CalendarCubit` עצמו לא בדק את המצב: בכל עליית אפליקציה, אם סנכרון Google הופעל לפני כן, הוא משך אירועים מ-Google (`syncGoogleCalendar`) ורענן את כל מנויי ה-ICS (`refreshIcsSubscriptions`), אף שהמשתמש בחר במצב מנותק.

## הסיבה
כש-8e30ba341 הוסיף את "הקפאת סינכרון היומן" במצב מנותק, הוא שינה רק את ממשק הגדרות היומן. מסלולי הרשת שה-cubit מריץ בעלייה (סנכרון Google, ורענון ICS מאז b3a198783) לא נבדקו מעולם מול `keyOfflineMode`. לא מדובר בנסיגה: הבדיקה הזו פשוט אף פעם לא הייתה קיימת.

## התיקון
- `syncGoogleCalendar` ו-`refreshIcsSubscriptions` לא פונים לרשת במצב מנותק. הבדיקה זהה לזו של `DownloadNetworkPolicy`: `Settings.isInitialized && keyOfflineMode`.
- כשחוזרים למצב מקוון, ה-cubit משלים את הסנכרון שהוקפא. הוא מאזין ל-`Settings.changes` של המפתח הזה, באותו דפוס כמו `LibraryBloc`.
- אין הגדרה חדשה.

לא שיניתי את שמירת אירוע או מחיקתו בזמן מצב מנותק (`_upsertGoogleEvent` / `_deleteGoogleEvent`). אילו דילגנו גם עליהן, הסנכרון הבא אחרי החזרה למצב מקוון היה מחזיר מ-Google את הגרסה הישנה של אירוע שנערך במצב מנותק, ואירוע שנמחק היה חוזר, כי המיזוג מעדיף את Google. זה היה יוצר באג חדש, ולכן נשאר להחלטה נפרדת.

הענף בנוי על הענף של #7006 (`fix/offline-hide-google-calendar-6996v2`), ויש למזג אחריו.

Refs #6996

## בדיקות
- בדיקה חדשה `test/tools/calendar/bloc/calendar_offline_sync_test.dart` רצה דרך `Settings` האמיתי ו-`CalendarCubit` האמיתי, ומונה פניות ל-Google ולשרת ה-ICS:
  - במצב מנותק העלייה לא פונה ל-Google ולא מורידה ICS. לפני התיקון: פנייה אחת ל-Google והורדת ICS אחת.
  - חזרה למצב מקוון משלימה את הסנכרון. לפני התיקון: 0 פניות.
- `flutter test -j 1` on 121 files: every test under `test/tools/calendar` plus every file that imports `CalendarCubit`.
  - On the branch: 2920 passed, 14 skipped, 3 failed.
  - On the base (the #7006 head, 02b2c9173): 2918 passed, 14 skipped, 3 failed.
  - The difference is the 2 new tests. The 3 failures are the same on both sides: two support files that the list picked up although they contain no tests (`calendar_cubit_fakes.dart`, `meal_times_fixture.dart`), and one file-permission test in `plugin_bridge_adapter_test.dart` that fails because the run is as root.
- `dart analyze` and `dart format --set-exit-if-changed` are clean on the touched files. The `ui_lint` output is identical on the branch and on the base.

<!-- SUITE -->
