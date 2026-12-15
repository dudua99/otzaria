READY
QA בלתי תלוי ל-ta10-6, לפי סעיף 4 ב-notes/testaudit.md. ענף test/audit-update-ta10-6, ראש 5e9989dfc (שני קומיטים על 04dd3bb51). אין צורך בקומיטים נוספים.
כותרת PR: בדיקות update: חיזוק בדיקה חלשה והסרת בדיקה ריקה
- רק test/ השתנה: ‏2 קבצים (‏+4/−20). אף אחד מהם לא מופיע ב-notes/testaudit-openprs.txt. מחבר dudua99, בלי ייחוס AI.
- FIX-WEAK ‏(differential_update_service_test, 'אין חבילה לגרסה הזאת — אין מסלול מצומצם'): הרצתי מוטציה ב-prepare: ‏download('https://x/probe.bin') לפני הזריקה של DifferentialUpdateUnavailable. הבדיקה הישנה עוברת (+1). הבדיקה החדשה נכשלת (Expected: empty, Actual: ['probe.bin']). בלי המוטציה הקובץ עובר 12/12.
- REMOVE ‏(openpgp_matrix_test, 'summary of the table'): אישרתי שזה NOOP. ה-expect היחיד שלה (same+bothReject+stricter == cases.length) נכון תמיד, כי כל מקרה נספר בדיוק בקטגוריה אחת. מוטציה ב-lib: ‏verifyDetachedPinned זורקת OpenPgpException תמיד. הבדיקה שהוסרה (בקובץ הבסיס) עדיין עוברת. בקבוצה "verdict table" שנשארה בענף נכשלות 29 בדיקות (+40 −29), כך שהבדיקה המקבילה באמת מכסה את המסלול.
- עמודת "מי משתמש בזה היום": ‏tryPrepareDifferentialUpdate (my_update_widget.dart:148, נקרא בשורה 1176) מגיע ל-prepare. העמודה נכונה.
- ספירות: openpgp_matrix בענף 68/1 ובבסיס 69/1. ההפרש הוא בדיוק הבדיקה שהוסרה. הכישלון ב-live gpg זהה בשניהם (סביבה, gpg 2.4.4).
- analyze ו-format נקיים. המיזוג עם upstream/dev ‏8e7cad385 נקי. אין שינוי ויזואלי.
