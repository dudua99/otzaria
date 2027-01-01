READY
ענף refactor/func39 @ af25171d93 (בסיס upstream/dev 23f98fdfd9), 3 commits:
- c39d7b38b1 processTorah: 157 → 63 (_tokenizeTorahBooks, _setPageWidths, _shareShiraPageWidths)
- 140f335329 readMetadataSync: 136 → 46 (_readFaceDirectory, _compactMetadata)
- af25171d93 SemanticVectorsReleaseLocator._parseRelease: 127 → 94 (_pickManifestAsset, _publishedManifestSha256)
העברה בלבד, באותו סדר. כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואף שם לא נעלם.
בחירה: המתודות הארוכות ביותר שאינן עץ וידג'טים, שאינן בקבצים של ה-PR הפתוחים או של ענפי refactor/perf שלנו, ושאינן בטבלאות של func32 עד func38. את המתודות שבדקתי ולא נגעתי בהן, עם הסיבה, כתבתי ב-TABLE.tsv.
split_check: ‏MISSING code 7, כולן מוסברות (continue → return null, faces.add → return, final → return). שמות 35 → 40. הפלט ב-SPLIT_CHECK.txt.
אפיון: processTorah על התורה כולה זהה ל-dev ב-16 צירופים (רוחב × שיטה × נוסח). readMetadataSync זהה בייט-בייט על 126 גופנים.
בדיקות קשורות: ענף = dev = ‏+3206 ~56 -1, אותו כשל של הרשאות root.
analyze של כל הפרויקט נקי, format נקי, ui_lint 0 חדשות, baseline.json לא השתנה.
קונפליקטים: אין קונפליקט חדש, חוץ מ-#3925, #5515 ו-#6540 הישנים, שכבר מתנגשים עם dev ביותר מ-6,700 קבצים.
את האפליקציה לא הרצתי תחת Xvfb: אף מסך לא השתנה (כמו ב-func36 עד func38).
כותרת PR מוצעת: ארגון קוד: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות (func39)
