READY
QA בלתי תלוי ל-8045w. ענף fix/index-run-engine-wait-8045 @ c570c3b7c, מעל upstream/dev 4ba95a19d (dev הנוכחי). ב-QA לא נוספו קומיטים.
כותרת PR: תיקון issue #8045 — מדידת ההמתנה למנוע לפני ריצת אינדוקס ב-Work times. Refs #8045. נשאר: דוח מגרסה עם התיקון.
הקוד: שלושת ה-await על engine (requiresManualReindex, _blockIndexingOnTempFallback, indexedBooksReady) עטופים ב-measure(engineWait). וידאתי שכל אחד מהם אכן ממתין ל-engine.
סדר ה-return המוקדמים לא השתנה. הקנרית ו-forgetIndexed נספרים ב-preparation עם Stopwatch. אין מדידה בתוך מדידה, ולכן אין ספירה כפולה.
מקומות שמשתמשים ב-IndexingStage: רק indexing_failure_reporter, שכותב את stageTimes.entries לפי שם. אין שימוש ב-values או ב-index, ואין שמירה לפי מספר.
הוספה בראש ה-enum בטוחה. engineWait נכתב ראשון בדוח, לפי סדר ההכנסה.
fail-on-base: עם indexing_repository.dart של dev שתי הבדיקות נכשלות (Actual: <null>). עם lib כולו של dev הבדיקה לא מתקמפלת. בענף הבדיקות עברו 20 מתוך 20 ריצות (סף c570c3b7c).
test/indexing: בענף 543/0, ב-dev 541/0. 15 קבצים קשורים מחוץ ל-test/indexing: +225 ~1 בשניהם.
analyze על כל הפרויקט, format ו-ui_lint (0 חדשות): נקיים.
merge-tree: נקי מול dev. מול 45 ה-PR הפתוחים אין קונפליקט חדש. #6283 מתנגש גם מול dev.
הערה, לא חוסם: ה-Duration בדוח נמדד ב-bloc (runClock) וכולל גם את hasUnindexedBooks אחרי הריצה. החלק הזה לא נמדד באף שלב.
אחרי ריצה המנוע כבר פתוח, ולכן זה בעיקר מעבר על רשימת הספרים. אם דוח עתידי יראה פער, כדאי לבדוק שם.
אין שינוי חזותי ואין הגדרה חדשה. אין צורך בבדיקה חזותית מקומית.
