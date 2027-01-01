## מה השתנה

ארגון קוד בלבד (func43): שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות עם שם שאומר מה הן עושות. העברה בלבד, באותו סדר, בלי שינוי התנהגות. commit אחד לכל מתודה, וכל commit עומד לבדו.

| קובץ | מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|---|
| lib/plugins/declarative/compiler/declarative_program_compiler.dart | DeclarativeProgramCompiler._validateValue | 108 | 61 | ‏_referenceKind |
| lib/tzurat_hadaf/utils/talmud_daf_locator.dart | locateTalmudDaf | 115 | 84 | ‏_entriesCoveringLine, ‏_locationFromSources |
| lib/search/models/personal_notes_query_plan.dart | planPersonalNotesQuery | 115 | 42 | ‏_unsupportedOptions, ‏_supportedPlan |

- קומפיילר התוכניות של תוסף הצהרתי: כל הענף של אובייקט הפניה (`$literal`, ‏`$context`, ‏`$result`, ‏`$row`, ‏`$concat`) עבר ל-`_referenceKind`, שמחזיר את סוג הערך. כל השמה ל-`actualKind` הפכה ל-`return` של אותו ערך. אותן שגיאות באותו סדר, ו-`_assertKind` נשאר בקורא.
- מיקום דף בצורת הדף: איסוף הרשומות שמכסות את השורה, ובניית המיפוי של המסכת והמיקום הסופי, יצאו לפונקציות. האימות (verifySource) ובחירת העמוד (landsOn) נשארו בקורא באותו סדר.
- תוכנית החיפוש בהערות האישיות: איסוף האפשרויות שאינן נתמכות מחזיר את הקבוצה, וההחזרה המוקדמת נשארה בקורא. בניית התוכנית עברה כמו שהיא.

כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם. אין שינוי במסך ואין הגדרה חדשה.

לא נגעתי ב-`PdfFontFallback.documentRef` ‏(128 שורות): פונקציות מקוננות אסינכרוניות ורקורסיביות שחולקות מצב; הוצאה הייתה רק מעבירה את המורכבות לפרמטרים.

אין issue. מתאים ל-PR המאוחד של ארגון הקוד (הבסיס הוא refactor/split-round-0101 יחד עם split39 ו-func42).

## בדיקות

- split_check ‏(הבסיס מול הענף): ‏MISSING code 10, כולן מוסברות: שש השמות ל-`actualKind` שהפכו ל-`return` (כולל `contextValueKinds[path] ??` שעבר לשורה של ה-return), וארבע השורות של `byPage.putIfAbsent(` שנכנסו לשורה אחת. הפלט ב-SPLIT_CHECK.txt.
- בדיקות קשורות (test/plugins/declarative, ‏test/personal_notes, ‏test/tzurat_hadaf, ‏test/search — כוללות את כל קבצי הבדיקה שמייבאים את שלושת הקבצים), ‏`flutter test -j 2`:
  - ענף: ‏+3826 ~15 -2
  - בסיס: ‏+3826 ~15 -2
  - שני הכישלונות זהים בשניהם: ‏library_index_life_test ‏("an index that could not be removed...", ‏"an update that failed...") — בדיקות הרשאות שנכשלות רק כ-root.
- ‏`flutter analyze` על כל הפרויקט: אין בעיות. ‏`dart format`: 0 שינויים. ‏ui_lint: 0 חדשות, ו-baseline.json לא השתנה.
- קונפליקטים: merge-tree מול dev ‏1c6c0fe91 נקי. מול 72 ה-PR הפתוחים: אין התנגשות חדשה, ואף אחד מהם לא נוגע בשלושת הקבצים.
- בדיקה עצמאית (QA): כל שורה של שלושת ה-commits נקראה מול הקוד הקודם: אותו סדר קריאות, אותן שגיאות, אותם ערכים מוחזרים; `input.configuration` הוא שדה final, ולכן הקריאה השנייה שלו ב-`_supportedPlan` אינה משנה דבר. ‏split_check נתן את אותן 10 שורות MISSING. אותן בדיקות קשורות הורצו שוב בנפרד: ענף ‏+3826 ~15 -2, בסיס ‏+3826 ~15 -2, אותם שני כישלונות. בנוסף plugin_extended_validator_startup_test ‏(test/plugins/services): ‏+104 בשניהם.

<!-- SUITE -->
