READY
ענף: refactor/func46 @ 538ea9efe.
בסיס: c64795f63 = ‏#8693 @ bcb90552c, ועליו מיזוג של refactor/func45 @ 7b9492bf3 ומיזוג של refactor/split42 @ c7d073dfd (לפי jan01: "base = that head plus split42 / func45 when ready"). שני המיזוגים היו נקיים.
שלושה commits, מתודה אחת בכל אחד:
- 1965724f8 ‏_buildTocCacheForBook: ‏229 → 127
- f0dc12925 ‏buildDafPrintPdf: ‏194 → 154
- 538ea9efe ‏markShamorZachorProgress: ‏162 → 143
העברה בלבד, באותו סדר. השמות החדשים פרטיים, ואין שם ציבורי חדש או חסר. לא היה צורך ב-commit פורמט, כי הקבצים ב-dev כבר מפורמטים.
בדיקות קשורות (130 פריטים): בענף ‎+3625 ~15 -2, בבסיס ‎+3625 ~15 -2. אותם 2 כשלים (הרשאות כ-root).
flutter analyze: נקי. format: 0 שינויים. ui_lint --check: 0 חדשות. baseline.json ללא שינוי.
merge-tree מול dev: נקי. אף PR פתוח (83) לא נוגע בקבצים.
אין שינוי חזותי: ההדפסה של צורת הדף בונה את אותו pw.Page עם אותם ערכים. אין הגדרה חדשה, ו-pubspec.lock לא השתנה.
כותרת PR מוצעת: איכות קוד: שלוש מתודות ארוכות נוספות מפורקות למתודות פרטיות (func46). בלי Fixes/Refs, ל-PR המאוחד של ארגון הקוד.
