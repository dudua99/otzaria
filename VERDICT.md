READY
QA בלתי תלוי של 7876b. ענף fix/leave-wal-findref-not-released-7876 @ a159628a63 (זה ה-PR #8121). לא נדרשו קומיטים מתקנים.
כותרת PR: תיקון issue #7876 — עדכון שנשמר אינו נכשל כשאיתור המקורות לא משחרר את המסד
Refs #7876 בלבד (נכון: היעלמות הקישורים עצמה לא הוסברה; התיקון סוגר רק את "עדכון שנשמר מדווח כנכשל").
- כשל על הבסיס: ב-28debbd3c (הבדיקה + ה-seam על dev 4ba95a19d) הבדיקה החדשה נכשלת עם "מסד הספרייה בשימוש כרגע ולא ניתן לשחרר אותו..." מ-closeForExternalWrite; ב-a159628a6 עוברת.
- שורש: d2967fc20 (palmoni5) סבל ב-finally רק DbReadWorkerNotReleased; כשל FindRef נזרק כ-LibraryDbNotReleased (sqlite_data_provider.dart closeForExternalWrite). LibraryDbNotReleased היא מחלקת הבסיס, ולכן catch עליה = מילה אחת, פחות שורות אי אפשר.
- רגרסיות: עברתי על ה-finally. ה-catch רחב יותר תופס גם LibraryDbNotReleased מ-_dispose (worker עסוק) — אותה משמעות: העדכון כבר נשמר, רק המעבר ל-DELETE נמנע, נרשם ב-errors.txt, ו-reopenAfterExternalWrite רץ תמיד. במסלול שבו ההחלה נכשלה (failure != null) גם קודם השגיאה רק נרשמה. lifecycleCommandTimeout נחשף כ-@visibleForTesting כמו ב-DbReadWorker; ערך 10ש' לא השתנה.
- טענת המפיק על סעיף 4 (fallback של linksRange אינו רשימה ריקה) נבדקה בקוד dev: ה-fallback רץ ב-isolate זמני (_batchOnFreshIsolate / runOnFreshIsolate).
- בדיקות (-j 1, test/library_update test/find_ref test/data_providers test/empty_library test/navigation test/core): ענף 5200/22 דילוג/8 כשל; בסיס dev 5199/22/8. אותם 8 כשלים בדיוק (תיקייה חסומה / READONLY / מסד לא קריא, נכשלים כ-root).
- dart analyze + dart format --set-exit-if-changed על 3 הקבצים: נקי. ui_lint: exit 0, אין חדשות. pubspec.lock לא שונה. אין הגדרה חדשה. אין שינוי ויזואלי — אין צורך בבדיקה חזותית.
- קונפליקטים: merge-tree מול dev 4ba95a19d נקי; מול כל ראשי ה-PR ב-upstream מ-#7700 (201): רק #8121 (הענף הזה) נוגע באותם קבצים, ללא קונפליקט.
- פתוח ב-#7876: סיבת ההיעלמות — צריך מהמדווח שם ספר + שורה, או המסד שלו.
