## איכות קוד: פירוק שלוש מתודות ארוכות (func44)

העברה בלבד, בלי שינוי התנהגות. כל מתודה בקומיט משלה, וכל החלקים שהוצאו הם מתודות פרטיות באותו קובץ, באותו סדר פעולות.

| מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|
| `NotificationService.requestPermissions` | 141 | 19 | `_requestAndroidPermissions`, `_requestApplePermissions` |
| `_readPage` (חיפוש ההערות האישיות) | 163 | 85 | `_addTextClauses`, `_encodedBookFilter`, `_addOptionClauses`, `_readHits` |
| `_CategoryQueryResolver._facetsForName` | 174 | 134 | `_exactTitleMatches`, `_fuzzyMatches` |

## בדיקות
- בדיקות קשורות (test/personal_notes, test/search, test/tools/calendar, test/book_aliases ושתי בדיקות ההתראות של התוספים): בענף 3,815 עברו, 19 דולגו, 2 נכשלו. בבסיס בדיוק אותו דבר, אותם שני כישלונות (בדיקות הרשאות ב-library_index_life_test שנכשלות רק כשמריצים כ-root; כמשתמש רגיל כל 46 הבדיקות של הקובץ עוברות).
- flutter analyze על כל הפרויקט: נקי. dart format: נקי. ui_lint: אין הפרות חדשות.
- אין שם ציבורי שנעלם או נוסף.

<!-- SUITE -->
