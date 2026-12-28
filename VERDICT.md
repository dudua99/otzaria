READY
QA ‏(T2, 28.12) של test/audit-ta8e @ c84e48924 (קומיט אחד על upstream/dev 6e2933a3e, test/navigation/title_bar_flyout_test.dart ‏+3 −1).
מוטציה חוזרה: history_time.dart:21 ‏-1 ← 0 — הבדיקה מ-dev עוברת (17/17), הבדיקה בענף נכשלת ב"היסטוריה: קבוצות ימים, שעה בשורה…".
החיזוק יציב: 'ברכות' בחצות היום → '00:00' תמיד; 'שבת' = היום פחות 12 שעות → שעה של אתמול, ולכן regex ‏dd:dd ולא שעה מדויקת (מעבר שעון).
"מי משתמש": historyTimeLabel ← trailingTextBuilder ב-history_screen.dart:450 (נבדק ב-git grep) — נכון.
ספירות: test/navigation בסיס 830 עברו / 1 נכשלה ← ענף 830 / 1; אותו כשל root בשני הצדדים (navigation_repository_test #1483).
analyze/format נקיים; רק test/; אף PR פתוח (79, 28.12) לא נוגע בקובץ.
כותרת לקטע: בדיקות פס הכותרת: חיזוק בדיקת השעה בשורות ההיסטוריה
