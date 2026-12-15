## בדיקות

- `flutter test test/plugins/storage/`: בבסיס (dev הנוכחי, 1b20b6096) 130 עברו; בענף 128 עברו; ההפרש בדיוק שתי הבדיקות שהוסרו; אפס כשלים.
- מוטציות (עותק זמני של `lib/`, הוחזרו), מורצות על הקובץ בענף:
  - שם העמודה ב-ALTER של `pinned_to_nav_rail` משתנה — 6 בדיקות נכשלות (כולל `both pinned_to_nav_rail and user_order added together…`).
  - שם העמודה ב-ALTER של `user_order` משתנה — 5 בדיקות נכשלות (כולל הבדיקה המשותפת).
  - הסרת ההגנה (`if (true)`) לכל אחת משלוש העמודות בנפרד — בדיקות ה-idempotent שבלולאה נכשלות (3 כשלים בכל מוטציה).
- כיסוי (`--coverage` על קובץ הבדיקה, בענף ובבסיס): אותן שורות מכוסות ב-`lib/plugins/storage/plugin_system_database.dart`; אין שורה שכוסתה בבסיס ואינה מכוסה בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי. השינוי רק ב-`test/`; אין התנגשות עם dev ולא עם אף PR פתוח (אף PR פתוח לא נוגע בקובץ).

<!-- SUITE -->
