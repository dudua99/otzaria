READY
ענף: test/audit-ta12 — ראש 9aafc254e, על upstream/dev 12f37c22c (5 קומיטים, קובץ אחד וסוג אחד בכל קומיט).
כותרת PR: בדיקות plugins/services: הסרת כפולות וחיזוק בדיקות חלשות
plugins/services: crash_guard — 4 הוסרו, 1 חוזקה; file_server — 2 הוסרו, 1 חוזקה; fs_service — 1 חוזקה. 3 קבצים נוספים נקראו ונשארו כמו שהם.
כל קבצי האזור (122) רשומים: ברשומות של ta12, או של ta2 לקבצים שעברו ממנו.
החלטה לרכז: 6 הקבצים שנבדקו בריצה הזו (ו-plugin_extended_validator_startup_test) כבר רשומים ב-claim/ta2 (אצוות ta2-1/ta2-2 מ-14.12: "kept"/תוקן). T3 לא הצליב מול claim/ta2 ובדק אותם מחדש בטעות. הממצאים הוכחו במוטציה, ולכן הם נשארים כאן. לא נגעתי בקבוצה של ta2, שכבר קיבלה QA ‏READY. אפשרויות: PR אחד לקבוצה ta12 מהענף הזה (עד היום לא היה לה PR קבוצתי), או להעביר את 5 הקומיטים ל-test/audit-ta2 ולהריץ QA מחדש. plugin_extended_validator_startup_test לא נבדק מחדש.
test/plugins/services: dev ‏2265/0/12 → ענף 2259/0/12 (‎-6 = ההסרות). כיסוי: 0 שורות אבדו.
analyze/format נקיים; רק test/; אף PR פתוח (מתוך 55) לא נוגע בקבצים.
נדרש QA לענף (qa-ta12-g).
