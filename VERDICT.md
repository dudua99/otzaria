READY
QA בלתי תלוי ל-ta5-9 לפי סעיף 4. לא נדרשו קומיטים.
ענף: test/audit-utils-root-ta5-9 @ 481c3b869 (קומיט אחד על 8e7cad385; מתמזג נקי עם upstream/dev 1b20b6096).
כותרת PR: בדיקות utils: הסרת text_encoding_test.dart — כפילות של קורפוס הקידודים
הוסרו 10 בדיקות (קובץ שלם). decodeTextBytesSmart היא עטיפה של שורה אחת (decodeTextBytesSmartDetailed(bytes).text), שהקורפוס בודק עם קידוד/טקסט/BOM/ביטחון.
מוטציות שבוצעו: Windows-1255 קצר (<8 בתים) → CP862: נכשלת read_file_backed_book_text_test; BOM של UTF-16BE → LE: נכשל הקורפוס (utf16be_bom.txt).
כיסוי: 986/986 שורות lib שהקובץ שהוסר הריץ מכוסות על ידי text_encoding_*_test שנשארו.
test/utils/: בסיס 1b20b6096 2647/46 דולגו/0 נכשלו, ענף 2637/46/0 (‎-10 = ההסרה).
dart analyze/format: אין קבצי dart ששונו (רק מחיקה). רק test/ שונה; הקובץ לא ברשימת ה-PRs הפתוחים; אין תגי issue בשמות שהוסרו.
הערה: tool/ci/test_timings.json מזכיר את הקובץ — לא מזיק (test_shards.dart מתעלם מקובץ חסר; כבר 9 כאלה ב-dev).
בדיקה חזותית: לא רלוונטי.
