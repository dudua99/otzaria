READY
QA עצמאי של prbody/func35-fix. ענף refactor/func35 @ 756c624e1c (בסיס 7c7efc06c), בלי commits חדשים של QA: לא נמצא מה לתקן.
- כל שלוש המתודות: העברה בלבד. נבדק כל return / continue / await בקטעים שהועברו: _applyRegistrations סינכרוני גם במקור; ה-return המוקדם של _applyVersions שקול; כל ענף של _parseOpen מחזיר בכל מסלול גם ב-dev.
- בדיקות קשורות (27 קבצים), ענף = dev: ‏824 עברו / 0 דולגו / 0 נכשלו בשניהם.
- analyze + format על שלושת הקבצים נקי; baseline.json לא השתנה ואין בו את הקבצים.
- merge-tree מול dev 0cb9cc1b4 נקי; מול 79 PR פתוחים אין התנגשות חדשה (#3036 נוגע ב-external_uri_router ומתמזג נקי).
- את החבילה המלאה לא הרצתי שוב (המחבר הריץ: אותם 20 כשלים של root כמו ב-dev).
- אין הגדרה חדשה, אין שינוי במסך; בדיקה חזותית לא נדרשת.
כותרות ה-commits בעברית; מתאים ל-PR המאוחד של ארגון הקוד. אין issue: בלי Fixes/Refs.
