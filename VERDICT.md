READY
ענף refactor/func43 @ 5b32e57c7 (בסיס 02cbf251d = refactor/split-round-0101 @ b81219b95 + merge של refactor/split39 @ f2f30c489 + merge של refactor/func42 @ e65c3d60a, לפי jan01). שלושה commits, מתודה אחת בכל commit:
- 7cd41b928 DeclarativeProgramCompiler._validateValue: ‏108 → 61 (_referenceKind)
- e48f0f90e locateTalmudDaf: ‏115 → 84 (_entriesCoveringLine, _locationFromSources)
- 5b32e57c7 planPersonalNotesQuery: ‏115 → 42 (_unsupportedOptions, _supportedPlan)
העברה בלבד, באותו סדר, אותן שגיאות. כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם.
בחירה: המועמדים שב-TABLE.tsv של func42, שאינם עץ וידג'טים ושאף PR פתוח (72) לא נוגע בקבצים שלהם. PdfFontFallback.documentRef נשאר (closures רקורסיביים). split40 (00-C) עובד במקביל — הקבצים שלי רשומים ב-claim/fix-func43.
split_check: ‏MISSING code 10, כולן מוסברות ב-BODY.md.
בדיקות קשורות: ענף = בסיס = ‏+3826 ~15 -2 (אותם שני כישלונות root ב-library_index_life_test).
flutter analyze: נקי. format נקי, ui_lint 0 חדשות, baseline.json לא השתנה.
merge-tree: נקי מול dev. אין התנגשות חדשה מול אף PR פתוח.
אין שינוי במסך, ולכן אין צילומים.
כותרת PR מוצעת: ארגון קוד: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות (func43)
