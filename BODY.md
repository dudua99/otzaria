READY (scout, no code): NO CHANGE. שתי הבדיקות נכשלות רק כי הסביבה בענן רצה כ-root.
dev d568bacbfc, Flutter 3.50.4, flutter test -j 1 על שני הקבצים:
- כ-root: ‏335 עברו, 1 דולגה, 2 נכשלו (אותן שתיים של stack0101b).
- כ-root בלי היכולות שעוקפות הרשאות (capsh --drop=cap_dac_override,cap_dac_read_search,cap_fowner): ‏337 עברו, 1 דולגה, 0 נכשלו.
הסיבה: שתי הבדיקות בודקות התנהגות מול הרשאה חסרה. plugin_bridge_adapter: ‏chmod 555 לתיקייה, והכתיבה אמורה להיכשל. wal_fallback_connection: ‏chmod 444 לקובץ המסד, וה-INSERT אמור להיכשל ב-SQLITE_READONLY. root עוקף את שתי ההרשאות, ולכן הכתיבה מצליחה והשגיאה הצפויה לא מגיעה.
משתמש לא נתקל בזה: אצל משתמש רגיל ההרשאה נאכפת, וזה בדיוק מה שהבדיקות מצפות לו. בדיקת המסד מדולגת ב-Windows.
הודעות "disk I/O error" בלוג מופיעות 7 פעמים בשתי הריצות: אלה שגיאות שהבדיקות מזריקות בכוונה.
להריץ כאן בלי הכישלונות: capsh כמו למעלה (צריך chown root ל-SDK של Flutter) או משתמש שאינו root.
אין קוד, אין PR, אין תגובות.
