READY
QA בלתי תלוי ל-prbody/ta5-7-fix לפי notes/testaudit.md סעיף 4. אין קומיטים חדשים.
ענף: test/audit-utils-file-ta5-7, ראש f68344f7d (בסיס 8e7cad385). ‏merge-tree מול upstream/dev 1b20b6096 נקי.
כותרת PR: בדיקות utils/file/docx_golden: הסרת כפילויות
1. כל 4 ההסרות אומתו בקריאה. ה-golden של כל תרחיש משווה את הפלט המלא, ובדיקת 'כל תרחיש מכוסה בדיוק ב-golden אחד' מבטיחה שאין תרחיש בלי golden. לכן h1 בשורה 0, ‏data URI (kTinyPngDataUri = data:image/png;base64), ‏behindDoc בלי img/div ודטרמיניזם נובעים כולם מההשוואות המדויקות.
2. מוטציות ב-lib/utils/file/docx_to_otzaria.dart, כולן נתפסו:
   - ‎<h2> בכותרת: ‎+5 -36
   - http במקום data: URI: ‎+35 -6
   - ביטול הדילוג על behindDoc: ‎+39 -2
   - פלט שונה בכל קריאה שנייה: ‎+30 -11
3. "מי משתמש בו" נכון: docxToText מיובא מ-lib, למשל דרך document_converter.
4. רק test/ השתנה (קובץ אחד, ‎-36 שורות). הקובץ אינו ב-testaudit-openprs.txt, אף אחד מ-89 ה-PR הפתוחים שעודכנו מאז 14.12 לא נוגע בו, ולא הוסרו תגי issue. ‏analyze ו-format נקיים.
בדיקות: ‏test/utils/file בענף 1425 עוברות, 43 דולגו, 0 נכשלות; בבסיס 1429 עוברות, 43 דולגו. ‏docx_golden_test בענף 41 ובבסיס 45. ההפרש הוא בדיוק 4.
את טענת הכיסוי (1092 מול 1092) לא מדדתי מחדש. היא סבירה, כי הנתיבים שהוסרו מכוסים כולם על ידי לולאת ה-golden.
התנגשויות: אין. החלטות פתוחות: אין. בדיקה חזותית: לא נדרשת.
