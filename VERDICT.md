READY
QA בלתי תלוי ל-ta12-1 לפי notes/testaudit.md, סעיף 4. לא נוספו commits.
ענף: test/audit-plugins-services-ta12-1 @ 4cbb94f41, מעל 85421b55e.
כותרת PR: בדיקות plugins/services: חיזוק בדיקות חלשות (asset scheme, context menu)
6 שורות FIX-WEAK, 0 הסרות. שתי המוטציות שבטבלה שוחזרו, ונוספה מוטציה משלי לכל קובץ. בכל הארבע הבדיקות הישנות עוברות והחדשות נכשלות:
- asset: index.html במקום הקובץ, ישנות 15/15, חדשות -2.
- asset: קובץ מהשורש במקום מתת-התיקייה, ישנות 15/15, חדשה -1.
- ctx: פעולה קבועה אחרת, ישנות 41/41, חדשות -3.
- ctx: רק type, ישנות 41/41, חדשות -2.
עמודת "מי משתמש היום" נכונה: ל-resolvePluginAssetFile יש קורא יחיד, ו-_parseAction נקרא רק מבניית פריט.
רק שני קבצי test/ השתנו. אף אחד מהם לא ברשימת testaudit-openprs (שבה ל-plugins/services רק plugin_network_optional, #7301).
test/plugins/services: בענף 2263 עברו, 12 דולגו, 0 נכשלו. בבסיס אותם מספרים.
analyze ו-format נקיים.
merge-tree מול upstream/dev 3130a612c נקי. אף אחד מ-71 ה-PR הפתוחים לא נוגע בשני הקבצים.
אין צורך בבדיקה ויזואלית.
