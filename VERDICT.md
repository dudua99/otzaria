READY
בקרה בלתי תלויה (QA) של תוצאת ביקורת הבדיקות test/plugins/storage/plugin_system_database_migration_test.dart.
ענף: test/audit-plugins-storage-ta2-12 — ראש ed2514451 (ללא קומיטים חדשים מה-QA).
כותרת PR: בדיקות plugins/storage/migration: הסרת כפילות ואיחוד בדיקות חוזרות
- שתי ההסרות (:89 pinned_to_nav_rail, :154 user_order): אותו קלט ואותן הצהרות (נעדרת לפני, קיימת אחרי) כלולים במלואם ב-:203. מוטציה בשם העמודה ב-ALTER של כל אחת — הבדיקה המשותפת (ועוד) נכשלת. אושר.
- האיחוד: שלוש בדיקות idempotent זהות → לולאה שמייצרת 3 בדיקות, אותן הצהרות (returnsNormally + עמודה אחת בדיוק). מוטציה if(true) לכל עמודה — הלולאה נכשלת. אושר.
- "מי משתמש": ensureSchemaUpgrades נקרא ב-plugin_system_database.dart:122 בפתיחת המסד — נבדק.
- תיקייה: בסיס (dev 1b20b6096) 130 עברו; ענף 128 עברו; 0 כשלים. כיסוי זהה. analyze/format נקיים.
- רק test/; אין תגי issue בשורות שהוסרו; הקובץ אינו ברשימת קבצי PR פתוחים (groups_test כן, לא נגעו בו). merge-tree מול dev נקי; אף PR פתוח לא נוגע בקובץ.
