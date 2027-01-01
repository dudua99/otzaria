READY
ענף refactor/func38 @ b96408d2b (בסיס upstream/dev ca66bd5a2; merge-tree מול dev החדש 23f98fdfd נקי), 3 commits:
- 1d7e92303 PluginInstallerService._finalizeInstall: 137 → 78 (_checkPermissionDecisions, _newInstalledPlugin, _savePluginRecord, _deleteReplacedRelease)
- 7e543af59 crossCheckLegacyManifest: 128 → 70 (_legacyManifestComponents, _checkSplitAsset)
- b96408d2b TikkunVectorPdfWriter._writePage: 143 → 58 (_writeTextOp)
העברה בלבד, באותו סדר. כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם.
בחירה: המתודות הארוכות ביותר שאינן עץ וידג'טים, שאינן בקבצים של 77 ה-PR הפתוחים או של ענפי refactor/perf שלנו, שאינן בטבלאות של func32 עד func37, ושאינן בתחומים של speed43/44/45 שעובדים עכשיו. את המתודות שבדקתי ולא נגעתי בהן, עם הסיבה, כתבתי ב-TABLE.tsv.
split_check: ‏MISSING code 3, כולן מוסברות (return במקום final, ושורה שאוחדה ב-dart format). שמות 46 → 48. הפלט ב-SPLIT_CHECK.txt.
אפיון ה-PDF של תיקון קוראים: זרמי התוכן זהים בייט-בייט ל-dev, עם כל האפשרויות של מילה.
בדיקות קשורות: ענף = dev = ‏+3989 ~19 -1, אותו כשל של הרשאות root.
analyze של כל הפרויקט נקי, format נקי, ui_lint 0 חדשות, baseline.json לא השתנה.
קונפליקטים: אין קונפליקט חדש מול 77 ה-PR הפתוחים.
את האפליקציה לא הרצתי תחת Xvfb: אף מסך לא השתנה (כמו ב-func36 וב-func37).
כותרת PR מוצעת: ארגון קוד: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות (func38)
