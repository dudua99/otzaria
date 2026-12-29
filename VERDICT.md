READY
QA קבוצה עצמאית (T3, 25.12) של prbody/ta13c-g-fix ‏02d8b805e — ענף test/audit-ta13c, ראש 59da6b8f8 (קומיט אחד על upstream/dev e1fe5c102). לא נוספו קומיטים לענף.
כותרת הקטע: בדיקות find_ref: חיזוק בדיקת שם המסכת המלא באיתור
שינוי יחיד: test/find_ref/find_ref_tractate_initials_tail_test.dart (+16/-9) — בדיקה אחת חוזקה (קלט נוסף בלי "דף"), 0 הוסרו.
חיזוק (1 מתוך 1) — המוטציה שוחזרה: find_ref_repository.dart:4419 ‎!_namesTractate(queryTokens, titleTokens)‎ → true. בבסיס הבדיקה הישנה עוברת (9/9); בענף הקלט החדש "…עבודה זרה עז" נכשל (Expected true, Actual false), הקלט הישן עובר.
"נשקל ונדחה" (הסרה) שוחזר: 4419+4420 שניהם → true על כל test/find_ref — נכשלים רק שני הקלטים של הבדיקה הזו; כלומר היא לא כפולה.
"מי משתמש היום": תוקן ב-BODY — יש 2 קריאות ל-_getRemainingTokens (שורות 2207, 3532; המופע השלישי הוא הערה ב-3948), לא 3; שתיהן בדרך של findRefs שנקרא מ-find_ref_bloc.dart:221.
ספירות test/find_ref: בסיס 1331/0/6 ← ענף 1332/0/6 — שוחזר בדיוק.
כיסוי (--coverage test/find_ref): בסיס = ענף = 14202 שורות lib; 0 אבדו (המחבר מדד 14201 בבסיס — שורה מכוסה לסירוגין ב-attached_find_ref_worker.dart:337; תוקן ב-BODY).
dart analyze: אין בעיות; dart format --set-exit-if-changed: נקי. רק test/ השתנה; הקובץ לא ברשימות ה-PR-ים הפתוחים (testaudit-openprs / -fresh).
שם הבדיקה: נוספה לו סיומת ": <query>" — השם הישן נשאר תחילית של שני המקרים. אין תג issue בשם (התג #8181 בהערת הקובץ נשאר).
התמזגות: merge-tree מול upstream/dev 546c1101b נקי; הקובץ ו-find_ref_repository.dart לא השתנו ב-dev מאז e1fe5c102.
סעיף 8 של QA.md לא רלוונטי — שינוי בבדיקה בלבד.
BODY.md הוא סעיף אחד ב-PR המאוחד; אפשר לצרף.
29.12 (T1): מיזוג upstream/dev cfbd210aa לענף (7924004be) בגלל קונפליקט עם #8298 — הקונפליקט היה רק עטיפת פורמטר של אותה בדיקה; נשמר צד הענף, והשינוי נטו מול dev זהה לחיזוק שעבר QA. אומת מחדש: המוטציה (:4563) — הקובץ מ-dev עובר, הקלט החדש נכשל; test/find_ref ‏1366/0/6 ← 1367/0/6. ראש לשילוב: 7924004be.
