READY
QA עצמאי של prbody/split31c-fix (לקחתי את התביעה qa-split31c אחרי 86 דקות בלי פעימה, מעובד 00-F). אין קומיטים חדשים מה-QA.
ענף: refactor/split31-c @ cec4c071c, שלושה commits מעל upstream/dev aa70ad07f. העברה בלבד.
הוכחה 1: split_check.py aa70ad07f..HEAD הורץ מחדש: MISSING code 0, MISSING other 0, ADDED code 0, names 78->78, RUNS בלוק אחד לכל קובץ חדש. בדקתי כל אחת מ-14 השורות שנוספו: import/export/part בלבד.
הוכחה 2: ספירת הפניות בכל lib/test/integration_test/tool לכל שם שעבר (גם _crc24, _armor*, _UserIndexOfBackend ושדות פרטיים): זהה לפני ואחרי. אין שמות כמחרוזת, אין @visibleForTesting.
הוכחה 3: dart analyze lib test נקי אחרי כל commit לבד (5bca0b9c0, 54689057a, cec4c071c). dart format נקי על 5 הקבצים. baseline.json של ui_lint לא נוגע בקבצים האלה. נתיבי workflows הם globs (lib/update/signature/**) ותופסים את הקובץ החדש. docs/search_documentation.md מזכיר את seforim_backend.dart, שעדיין קיים.
הוכחה 4: קראתי בעצמי את יומני ה-CI, 52980792641 (branch) מול 52972018728 (dev aa70ad07f): בכל רסיס אותו מספר (7438/56, 8319/35, 8256/22, 8064/68, 8442/14 ו-Windows 25/16). סך הכול 40519 עברו ו-195 דולגו, 0 נכשלו בשני הצדדים. מקומית: 42 קבצי בדיקה שמזכירים את הקבצים, יחד עם test/update/signature: 630 עברו, 1 דולגה, 8 נכשלו בשני הצדדים, אותם 8 בדיוק (4 קבצי עזר שאינם בדיקות שהכנסתי לרשימה, ו-4 בדיקות הרשאה שנכשלות כ-root).
dev לא שינה את lib/search/seforim ואת lib/update/signature מאז aa70ad07f. merge-tree מול dev 7c7efc06c נקי. מול 74 ה-PR הפתוחים: אין התנגשות חדשה, ואף אחד מהם לא נוגע בשני הקבצים.
הוכחה 5 (האפליקציה עולה): לא חזרתי עליה. היא נעשתה אצל המחבר, ושינוי שהוא העברה בלבד שעובר analyze לא משנה את ההתנהגות.
להחלטת המתאם (כמו אצל המחבר): ה-commit השלישי נוגע ב-lib/update/signature, ולכן Signing Guard ו-signing_openpgp ירוצו על ה-PR. אם לא רוצים לגעת שם, משאירים בחוץ את cec4c071c. שני הראשונים עומדים בפני עצמם.
BODY.md: הגוף של המחבר, עם שתי שורות QA מתחת ל"בדיקות". TABLE.tsv: כמו אצל המחבר, נבדק מול split_check.
