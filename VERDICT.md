READY
ענף refactor/func37 @ cb3a70e2a (בסיס upstream/dev 0cb9cc1b4), 4 commits:
- 54bed3828 UpdatePackageManifest.fromJson: 172 → 85 (_parseEntry, _parseRemoval)
- 8dafca881 GematriaSearchScreenState._performSearch: 165 → 118 (_withoutDuplicates, _screenResults)
- 29d8a1830 פורמט בלבד של generator.dart (שורה ריקה בייבוא; dev לא מפורמט)
- cb3a70e2a DatabaseGenerator.createAndProcessBook: 164 → 119 (_updateExistingBook)
העברה בלבד, באותו סדר. כל המתודות החדשות פרטיות. אין שם ציבורי חדש ואין שם ציבורי שנעלם.
בחירה: המתודות הארוכות ביותר שאינן עץ וידג'טים, שאינן בקבצים של 73 ה-PR הפתוחים ושאינן בענפים שלנו (func32/35/36, speed34-41, split33-35). בתחומים של speed39/41/42, שעובדים עכשיו, לא נגעתי (TABLE.tsv).
split_check: שמות 25 → 25. כל ה-MISSING מוסברים (לולאה או השמה שהפכו לקריאה או ל-return). הפלט ב-SPLIT_CHECK.txt.
בדיקות קשורות, ענף = dev: ‏1131 עברו / 3 דולגו / 3 נכשלו (אותם כשלים של הרשאות root). צריך zstd מותקן, אחרת 63 בדיקות של חבילת העדכון מדלגות.
update בלבד: ‏127+1 = dev. גימטריה: 552 עברו.
analyze של כל הפרויקט נקי, format נקי, ui_lint 0 חדשות, baseline.json לא השתנה.
קונפליקטים: merge-tree מול dev נקי. אין קונפליקט חדש מול 73 ה-PR הפתוחים ומול 11 הענפים שלנו של הסבב.
הערה: לבדיקות של מסך הגימטריה אין כיסוי של המיון והסינון. ההעברה מילולית (diff ב-SPLIT_CHECK), ולכן לא הוספתי בדיקה.
את האפליקציה לא הרצתי תחת Xvfb: אף מסך לא השתנה. מתאים ל-PR המאוחד של ארגון הקוד.
