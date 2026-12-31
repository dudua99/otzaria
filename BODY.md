# func35: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות עם שם (העברה בלבד)

המשך של func32, באותם כללים: רק לוגיקה, לא עצי ווידג'טים; רק קבצים שאף PR פתוח לא נוגע בהם; העברה בלבד, בלי שינוי בסדר.

## מה השתנה

| קובץ | מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|---|
| lib/core/external_uri_router.dart | ExternalUriRouter._parseOpen | 225 | 68 | `_parseTab`, `_parseSingleSegment`, `_parseBook`, `_parsePdf` |
| lib/user_content_import/services/user_sidecar_sync.dart | UserSidecarSync._applyFile | 208 | 145 | `_applyVersions` |
| lib/plugins/services/plugin_startup_contributions_service.dart | PluginStartupContributionsService._syncInternal | 206 | 51 | `_applyRegistrations`, `_syncActivation` |

השורות נספרו ב-analyzer (צומת ההצהרה כולו, כולל הערת התיעוד).

- **`_parseOpen`**: כל ענף לפי סוג הכתובת עבר כמו שהוא:
  - `tab/<index>`.
  - כתובת של מקטע אחד: חיפוש, איתור, מסכים, כלים, דיאלוגים.
  - `book/<id>`.
  - `pdf/<id>`.

  ב-`_parseOpen` נשארו סדר הבדיקות והענפים הקצרים (`settings/...`, `tool/`, `plugin/`). כל ענף שהועבר החזיר ערך בכל מסלול, ולכן `return _parseX(...)` שקול לו.
- **`_applyFile`**: הענף של קובץ גרסאות עבר ל-`_applyVersions`: פענוח, איתור הספרים, חתימה ושמירה. קריאת הקובץ, הענף של הקישורים וקובצי הכותרות נשארו במקום.
- **`_syncInternal`**: לכל תוסף בלולאה:
  - הרישומים לפי ההרשאות (סרגל, תפריט, קיצורים, חיפוש, מהדורות חיצוניות, ספרים) עברו ל-`_applyRegistrations`.
  - הדלקת המנוע ברקע עברה ל-`_syncActivation`.
  - הנתונים המפורסמים (`await`) נשארו בין השתיים, באותו מקום.
  - שני ה-`continue` שבסוף גוף הלולאה הפכו ל-`return` בסוף `_syncActivation`. אחריהם לא היה דבר בגוף הלולאה, ולכן זו אותה התנהגות.

כל המתודות החדשות פרטיות. אין שם ציבורי חדש, ואף שם לא נעלם.

## הוכחות
- `split_check.py upstream/dev HEAD` (SPLIT_CHECK.txt):
  - NAMES: ‏35 → 35, אף שם לא נעלם.
  - MISSING code: ‏9 שורות, כולן מוסברות:
    - `continue;` ×2: הפכו ל-`return;`, כמוסבר למעלה.
    - שלושה ביטויים ש-`dart format` איחד לשורה אחת, כי הוזזו שתי עמודות שמאלה: `final page = ...`, `register: (_, item) => ...`, `versionTitle: ...`.
  - ADDED: רק החתימות של המתודות החדשות, הקריאות אליהן והערות התיעוד.
- `flutter analyze` על כל הפרויקט: נקי.
- `dart format`: נקי.
- ui_lint: אין קבצים אלה ב-baseline.json, והוא לא השתנה.
- בדיקות קשורות, בענף מול dev 7c7efc06c:

  | בדיקות | ענף | dev |
  |---|---|---|
  | 11 הקבצים שמייבאים את external_uri_router | 374 עברו | 374 עברו |
  | test/user_content_import (כולל user_sidecar_sync) | 286 עברו | 286 עברו |
  | 3 הקבצים של plugin_startup_contributions_service | 149 עברו | 149 עברו |
- החבילה המלאה בענף: ‏42,337 עברו, 372 דולגו, 20 נכשלו. אותם 20 כשלים בדיוק על dev (15 הקבצים שלהם הורצו שם): הרשאות כשרצים כ-root, סקריפטי שחרור.
- merge-tree מול כל 86 ה-PR הפתוחים (refs/pull/*/merge):
  - אף PR פעיל לא נוגע בשלושת הקבצים.
  - יש התנגשות רק עם #756, #2487, #3925, #5515, #6540. כולם מתנגשים כבר עם dev עצמו, ובהם הקבצים האלה אינם קיימים בבסיס (add/add).
  - #3036 מתמזג בלי התנגשות.

## מה לא נעשה
- מתודות ארוכות נוספות שלא נבדקו, לסבב הבא. כולן מחוץ לקבצים של PR פתוח, ואינן עץ ווידג'טים:
  - `performLibraryMove` ‏(325).
  - `FindRefRepository._rankResults` ‏(283), `_findRefsForQuery` ‏(258), `_searchSecondaryBooks` ‏(250), `_multiWordResults` ‏(223).
  - `BookAcronymRepository._buildTocCacheForBook` ‏(229).
  - `PluginFileDownloadService._downloadToPathOnce` ‏(193).
  - `SearchingTab.fromJson` ‏(198).
- את האפליקציה לא הרצתי תחת Xvfb: אף מסך לא השתנה. השינויים הם בניתוב כתובות otzaria://, בקליטת קובצי גרסאות ובשירות התרומות של תוספים.
