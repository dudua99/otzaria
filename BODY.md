## איכות קוד: פירוק שלוש מתודות ארוכות (func44)

העברה בלבד, בלי שינוי התנהגות. כל מתודה בקומיט משלה, וכל החלקים שהוצאו הם מתודות פרטיות באותו קובץ, באותו סדר פעולות.

| מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|
| `NotificationService.requestPermissions` | 141 | 19 | `_requestAndroidPermissions`, `_requestApplePermissions` |
| `_readPage` (חיפוש ההערות האישיות) | 163 | 85 | `_addTextClauses`, `_encodedBookFilter`, `_addOptionClauses`, `_readHits` |
| `_CategoryQueryResolver._facetsForName` | 174 | 134 | `_exactTitleMatches`, `_fuzzyMatches` |

## בדיקות
- 111 קבצי בדיקה קשורים: בענף 1,587 עברו, 12 דולגו, 0 נכשלו. בבסיס אותו דבר.
- flutter analyze על כל הפרויקט: נקי. dart format: נקי. ui_lint: אין הפרות חדשות.
- אין שם ציבורי שנעלם או נוסף.

<!-- SUITE -->
