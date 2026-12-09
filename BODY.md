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
- חדשות: `calendar_events_order_test.dart` (במצב מנותק אין "חבר ל-Google"; במצב מחובר הוא נשאר), `calendar_top_bar_focus_test.dart` (במצב מנותק אין תג "Google"; במצב מחובר הוא מוצג). על upstream/dev הן נכשלות.
- `flutter test -j 1 test/tools/calendar/ test/design_system/responsive/personal_tools_responsive_test.dart`:
  - ענף: 855 עברו, 12 דולגו, 0 נכשלו
  - בסיס (upstream/dev): 851 עברו, 12 דולגו, 0 נכשלו (ההפרש = 4 הבדיקות החדשות)
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם — נקי; `dart tool/ui_lint_cli.dart` — אין הפרות חדשות.

<!-- SUITE -->
