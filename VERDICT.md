READY
QA לפי notes/testaudit.md סעיף 4 ל-ta11-6. לא נדחפו קומיטים, הענף נכון כמו שהוא.
ענף: test/audit-core-diagnostics-ta11-6 @ c723351a9 (2 קומיטים על 04dd3bb51). מתמזג נקי על upstream/dev 1b20b6096, ושם הוא 109/3/0.
כותרת PR: בדיקות core/diagnostics: איחוד והסרת בדיקות כפולות של דגימת עץ התהליכים
1. הסרות (2/2 נבדקו):
- ‏#1 מכוסה בבדיקה "sums all readable…": אותו מסלול ב-buildProcessTreeSample, עם טענות חזקות יותר.
- סוג שכל קריאותיו נכשלו (GPU בלי מדידה) מכוסה גם ב-Linux coverage: ‏webview['GPU']!.privMb isNull.
- ‏#2 מכוסה ב-"missing measurements are not serialized as zero", שהורחבה ב-observed/measured/coverage.
מוטציות ב-lib (כל אחת הפילה את הסוויטה שנשארה):
- השמטת סוג שאין לו אף מדידה: 5 כשלים.
- observedCount=measured: ‏8 כשלים.
- privMb=0 כשאין מדידה: 2 כשלים.
- ביטול measured==0 ב-_memoryCoverage: ‏2 כשלים.
2. אין שורות FIX-WEAK.
3. עמודת "מי משתמש": git grep מאשר developer_diagnostics.dart ו-frame_stats_overlay.dart (וגם plugin_webview_diagnostics.dart). הבדיקות המקבילות קיימות בשורות 13 ו-140.
4. רק שני קבצים תחת test/ השתנו. אין קובץ מ-testaudit-openprs.txt, ובבדיקות שהוסרו לא היו תגי issue.
ספירות test/core/diagnostics: בסיס 04dd3bb51 ‏111/3/0, ענף 109/3/0. הכיסוי שוחזר באותו בסיס: 0 שורות lib איבדו כיסוי (390 קבצים).
analyze ו-format נקיים. אין קונפליקט חדש מול 325 ה-PR-ים של upstream מ-#6700.
אין החלטות פתוחות. בדיקה מקומית לא נדרשת.
