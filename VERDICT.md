NOT READY
NEEDS REPORT: בדוח של #8689 (496948d2): איך נסגרה אוצריא בפעם האחרונה (X רגיל, או כיבוי/הפעלה מחדש של Windows כשהיא פתוחה, או "סיום משימה"/קריסה); הגודל ושעת השינוי של user_state.db-wal ו--shm לעומת שעת הסגירה; האם יש %TEMP%\otzaria_shutdown_errors.log; האם AppCrashSession סימן יציאה לא מסודרת.
אין קוד ואין ענף. הסגירה הרגילה מוחקת את שני הקבצים, גם ב-Linux וגם ב-Windows. זה נבדק בפועל:
- אפליקציה אמיתית ב-Linux (build debug של dev 1c6c0fe91, Xvfb+openbox, strace): בזמן ריצה יש user_state.db-wal (82432) ו--shm (32768). סגירת החלון (WM_DELETE) מריצה unlink ל--shm ול--wal מיד לפני exit_group, ונשאר רק user_state.db (45056).
- Windows: ריצה על windows-latest (run 53095947916 ב-dudua99/otzaria) של UserStateDatabase האמיתי: 20 כתיבות ב-isolate, קריאה ב-isolate, flushWrites ו-close. לפני הסגירה: wal=234872 ו-shm=32768. אחרי הסגירה נשאר רק user_state.db=45056, גם inline וגם ב-isolate.
לכן הקבצים נשארים רק כשהתהליך מסתיים לפני UserStateDatabase.close(). בקוד של dev יש שלושה מסלולים כאלה ב-Windows (אלו עובדות מהקוד, לא אבחנה של המקרה של המדווח):
1. סיום סשן של Windows כשהתוכנה פתוחה: prepareForSessionEnd עובר ל-_flushForSessionEnd (window_listener.dart:97), שמריץ רק _closeWindowScoped. אין שם flushWrites ואין close של user_state.
2. ה-watchdog של 15 שניות נדרך בתחילת הסגירה (window_listener.dart:453). לצעדים שלפני הסגירה של user_state יש timeouts שמצטברים ל-25 שניות: hide 1, canary 1, http 1, plugins 2, shutdownForAppExit 8, flushUserStateWrites 10, closeWritableDatabases 2. סגירה איטית נקטעת לפני close. לפי ההוראות לא נגעתי ב-watchdog.
3. קריסה או "סיום משימה".
בשלושת המקרים לא אובדים נתונים: ה-WAL עמיד, SQLite ממזג אותו בפתיחה הבאה, והסגירה התקינה הבאה מוחקת את הקבצים. קבצים שנשארים הם סימן לסגירה לא מסודרת, לא תקלה בפני עצמה.
אם הדוח יראה שזה מסלול 1: תיקון אפשרי הוא flushWrites ו-close של user_state בסוף _flushForSessionEnd. זו החלטה על מסלול הכיבוי, ולא תיקון לפי ניחוש.
ענף זמני tmp/wal8689 (orphan, רק workflow אחד שרץ על push לענף הזה בלבד) לא נמחק: ה-proxy דחה את המחיקה עם HTTP 403. צריך למחוק אותו ידנית.
