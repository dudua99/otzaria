READY
ענף refactor/func-3112 @ 84f719d33 (בסיס dev 7c7efc06c), 3 commits, אחד לכל מתודה:
- ab1acee2b CfbFile.parse: 241 → 184 (_readDirectorySlots, _rootChildrenInOrder)
- 87ab7af3a PluginPackager.packDirectory: 256 → 176 (_readManifest, _validate, _skipDirs/_isMetadataDir/_isMetadataFile)
- 84f719d33 PluginBookCorrectionService.submit: 212 → 165 (_loadMatchingSources, _selectionStart, _mappedCorrection)
העברה בלבד, בלי שינוי בסדר. כל המתודות החדשות static. אין שם ציבורי חדש ואין שם ציבורי שנעלם.
split_check: שמות 9 → 9, אף שם לא נעלם. ה-MISSING הוא רק שינויי השמות לפרטיים (skipDirs → _skipDirs וכו'), correction= → return, // → ///. הפלט ב-SPLIT_CHECK.txt.
analyze (כל הפרויקט) נקי, format נקי, ui_lint: 0 חדשות.
חבילה מלאה: בענף 42252 עברו / 450 דולגו / 27 נכשלו. ב-dev אותם 27 כשלים (הרשאות root, סקריפטי שחרור). ההרצה על dev נקטעה ב-9 הבדיקות האחרונות בגלל הפעלה מחדש של הקונטיינר. pdf_page_keys נכשל בטעינה רק ב-dev ועבר לבד (35/35).
בדיקות קשורות: utils/file 1427+42 דולגו, packager 143, correction 94: הכל עבר.
קונפליקטים: אף PR פתוח (73) ואף ענף של הסבב לא נוגעים בקבצים. merge-tree מול dev נקי.
מה לא חולק ולמה: ב-TABLE.tsv. paginateAllTokens: closures על מצב משותף. initPluginHost: callbacks של גשר התוסף (#8548). השאר: עץ וידג'טים אחד. pdf_scrollbar: speed32a עובדת שם.
את האפליקציה לא הרצתי תחת Xvfb: אף מסך לא השתנה (קורא CFB, אורז תוספים, שירות תיקון מתוסף). מתאים ל-PR המאוחד של ארגון הקוד.
