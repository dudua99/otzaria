NOT READY
NEEDS REPORT: בדוח 85333897 לחפש: (1) טקסט ההודעה המדויק שהמשתמש ראה בעדכון — האם "גרסת ה-DB המקומי אינה ידועה (חסר schema_meta.db_version), ואין DB מלא זמין להורדה" (תוכנית blocked) או רק "גרסת ספרייה לא ידוע" בכרטיס ההגדרות; (2) שורות checkForUpdate / LibraryUpdate / "Error reading library version" ביומנים; (3) האם יש סימון DB פגום (corruptDatabaseDetected / SQLITE_CORRUPT / NOTADB) ביומן; (4) databaseSizeBytes, ואם אפשר — האם ל-seforim.db של המשתמש יש טבלת schema_meta עם db_version (מעיד על התקנה ישנה/לא רשמית) או שהקריאה נכשלה (WAL בתיקייה לקריאה בלבד ב-ProgramData).

ממצאים (בדיקה בקוד, בלי ניחוש):
- גם בבילד של המדווח (463030539, updater 05d6585) וגם ב-dev (updater e873c68) — גרסה לא ידועה (hasVersionMeta=false) אמורה להוביל להורדה מלאה (LibraryUpdatePlanner._fullOrBlocked → fullDownload → needsFullConfirmation). אין הבדל בלוגיקה בין הבילדים.
- המשתמש נתקע רק כשהתוכנית blocked: אין DB מלא ב-release האחרון (LibraryUpdateDiscovery: fullMatchesLatest דורש DB מלא בגרסה האחרונה בדיוק), או שפענוח DB מפוצל נכשל. זה מצב של ה-releases/ספריית ה-updater, לא של אוצריא.
- "version": null באבחון יכול לנבוע מ-4 מקורות שונים: אין schema_meta/db_version, DB פגום, כשל פתיחה לקריאה-בלבד (WAL בתיקייה בלי הרשאת כתיבה), או נעילה. DataCollectionService.readLibraryVersion מחזיר 'unknown' לכולם ו-debugPrint לא נרשם ב-release — לכן אי אפשר להבחין ביניהם מהטקסט.
- לא נמצא תיקון קודם ב-dev (git log 463030539..upstream/dev על הקבצים הרלוונטיים — אין שינוי בטיפול בגרסה לא ידועה).
- לא ניתן לבדוק כאן אם ל-release האחרון של Otzaria/SeforimLibrary יש DB מלא (api.github.com ו-github.com/releases חסומים, 403).

לא נוצר ענף קוד. אין החלטות פתוחות מעבר לנתוני הדוח.
