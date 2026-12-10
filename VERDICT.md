READY
QA עצמאי ל-7057r (notes/7057q.md); כל ההערות תוקנו כקומיטים חדשים על אותו ענף, בלי rebase או force.
ענף: fix/deferred-verify-locked-not-corrupt-7057 @ 8aa8003e0b4c07ad598d8f26f8784ab3bf12b707 (4 קומיטים מעל upstream/dev 2e78cbd90; נוספו e822c9b6f, 8aa8003e0).
כותרת PR (ללא שינוי): תיקון issue #7057 — DB נעול בזמן גלגול journal אינו נרשם כפגום. Refs #7057.
מה תוקן: (1) העותק המקומי של quick_check הוחלף ב-checkDbHealthAfterCrashAsync של החבילה הנעוצה (lock/read-only זורקים ולא נשמרים; IOERR/CANTOPEN נבדקים שוב בעלייה הבאה — כתוב ב-BODY). (2) הוסרו הפניות issue מהערות קוד (main.dart, startup_recovery_check.dart, הערה בבדיקה). (3) נוספה בדיקת סדר על lib/main.dart. (4) _startDeferredRecoveryVerification אוחדה ל-_runDeferredRecoveryVerification. (5) הגורם ב-BODY: 9e9135a19 יחד עם b10f2c460 (נבדק: הגלגול עבר ל-Isolate.run ב-journal_mode.dart), שניהם ב-0.9.98.3+809.
הוכחת כישלון: בדיקת ה-BUSY נכשלת על dev וגם כשמחזירים את ברירת המחדל הישנה (LibraryDbRecoveryService.checkDbHealthAfterCrash). בדיקת הסדר נכשלת על dev. שתיהן עוברות בענף.
בדיקות (37 קבצים): ענף 604 עברו / 7 דולגו / 4 נכשלו. בסיס 602 / 7 / 6. ארבעת הכשלונות זהים ונובעים מהרצה כ-root.
flutter analyze על כל הפרויקט נקי; format נקי; ui_lint ללא חדשות. merge-tree נקי מול dev העדכני (2e78cbd90); אין קונפליקט חדש מול 37 ה-PR הפתוחים.
lib: startup_recovery_check.dart −11 נטו, main.dart +6 נטו מול הקומיט הקודם.
פתוח (ללא שינוי): הצעת FAT32 כ-PR נפרד; חלון עם הודעה בזמן הגלגול — החלטה למתחזקים. אין הגדרה חדשה. אין שינוי חזותי.
