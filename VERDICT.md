READY
QA בלתי תלוי ל-prbody/ta10-11-fix (בדיקות test/update/signature/) — לא נדרשו קומיטים.
ענף: test/audit-update-sig-ta10-11, ראש f95dbe9dc (3 קומיטים, רק test/).
כותרת PR: בדיקות update/signature: הסרת כפילויות
4 שורות בטבלה אומתו: הבדיקות המקבילות (openpgp_fuzz_test:305, release_data_test:82, openpgp_test:96) מריצות אותו מסלול עם טענות שוות/חזקות יותר; כל קלט מהבדיקה שהוסרה ב-release_verification_test מכוסה ב«refuses every trap» (63 תווים הועבר לשם).
מוטציות (3): maxArmoredChars → fuzz נכשלת; {63,64} → refuses every trap נכשלת; regexp של normalizeFingerprint → openpgp_test נכשלת.
הערה: שם הבדיקה «OpenPgpException is not swallowed into a pass» מבטיח לכאורה התנהגות של אימות release, אך הקלט שלה קרא רק ל-normalizeFingerprint, ו-release_verification.dart אינו לוכד OpenPgpException כלל — לכן הסרה (ולא חיזוק) מוצדקת.
בדיקות test/update/signature/ (dev 1b20b6096): בסיס 279/1 כישלון → ענף 276/1; הכישלון זהה ותלוי סביבה (gpg חי).
כיסוי: בענף אין קובץ lib שאיבד שורה. ריצת הכיסוי בבסיס בסביבה הזו לא רשמה את openpgp.dart/release_data.dart כלל (פעמיים), לכן ההשוואה לשני הקבצים האלה נעשתה דרך המוטציות.
analyze/format על 3 הקבצים: נקי. אין קבצים מרשימת ה-PRs הפתוחים (#6890 נוגע רק ב-library_metadata), אין תגיות issue בשורות שהוסרו.
merge-tree מול upstream/dev הנוכחי: נקי.
בדיקה חזותית: לא רלוונטית.
