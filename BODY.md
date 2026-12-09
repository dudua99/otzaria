## מה היה שבור
במצב מנותק (הגדרות ← מצב מנותק) מסך לוח השנה עדיין הציג את חיבור Google:
- בחלונית האירועים — כפתור "חבר ל-Google" (או "סנכרן Google"), שלחיצה עליו פותחת התחברות לחשבון Google;
- בסרגל העליון — תג הסטטוס "Google".

זה סעיף 2 ברשימה של #6996: "במצב מנותק עדיין מופיעה התחברות לגוגל (לוח שנה)".

## סיבת השורש
קומיט 8e30ba341 ("הרחבת מצב 'מנותק' להקפאת סינכרון היומן") הקפיא את Google רק בהגדרות לוח השנה (`calendar_settings_panel.dart`: המתג מושבת וכפתורי ההתחברות מוסתרים בתנאי `googleCalendarEnabled && !isOfflineMode`).
רכיבי מסך לוח השנה עצמו — `CalendarEventsPanel` ו-`CalendarTopBar` (מעיצוב הלוח, 272d44e9e) — בודקים רק `googleCalendarEnabled` ולא יודעים על מצב מנותק, ולכן ממשיכים להציג את פקדי Google.

## התיקון
- `CalendarWidget` קורא את `isOfflineMode` מ-`SettingsBloc` (‏`context.select`, כך שהמסך נבנה מחדש כשמצב מנותק משתנה) ומעביר אותו לשני הרכיבים.
- `CalendarEventsPanel` ו-`CalendarTopBar` מסתירים את כפתור Google ואת תג הסטטוס באותו תנאי כמו ההגדרות: `googleCalendarEnabled && !isOfflineMode`.

אין הגדרה חדשה; מצב מחובר לא השתנה.

Refs #6996

## צילומים מהאפליקציה
זו בניית Linux אמיתית של אוצריא שרצה על Xvfb עם ספרייה v41, ממשק בעברית, חלון בגודל 1536x864. לוח השנה פתוח עם חלונית האירועים, וסנכרון Google מופעל בהגדרות (לא מחובר לחשבון).

מצב מנותק — לפני התיקון (כפתור "חבר ל-Google" בחלונית האירועים ותג "Google" בסרגל העליון):
![מצב מנותק לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v2-real/before_calendar_offline.png)

מצב מנותק — אחרי התיקון (שניהם מוסתרים):
![מצב מנותק אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v2-real/after_calendar_offline.png)

מצב מחובר — אחרי התיקון (ללא שינוי: הכפתור והתג מוצגים):
![מצב מחובר אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6996v2-real/after_calendar_online.png)

## בדיקות
- חדשות:
  - `calendar_events_order_test.dart`: במצב מנותק אין "חבר ל-Google", ובמצב מחובר הכפתור נשאר.
  - `calendar_top_bar_focus_test.dart`: במצב מנותק אין תג "Google", ובמצב מחובר התג מוצג.
  - `calendar_widget_focus_test.dart`: מסך הלוח המלא (`CalendarWidget`) עם `SettingsBloc` אמיתי. במצב מנותק תג Google לא מוצג, ובמצב מחובר הוא מוצג. הבדיקה הזו בודקת את החיבור מ-`SettingsBloc` עד הרכיבים.
  - על upstream/dev שתי הבדיקות הראשונות לא מתקמפלות, כי אין להן את הפרמטר החדש. השלישית מתקמפלת ונכשלת: במצב מנותק תג Google מוצג.
- `flutter test -j 1` על 60 קבצים: כל `test/tools/calendar` וכל קובץ שמייבא את `calendar_screen.dart`, `calendar_events_panel.dart` או `calendar_top_bar.dart`:
  - ענף: 857 עברו, 12 דולגו, 0 נכשלו.
  - בסיס (upstream/dev): 851 עברו, 12 דולגו, 0 נכשלו. ההפרש הוא 6 הבדיקות החדשות.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים ששונו. הפלט של `dart tool/ui_lint_cli.dart` זהה ל-dev.

<!-- SUITE -->
