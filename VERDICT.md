NOT READY
covered: אין מה לבנות מחדש. 4490b לא נשאר בלי PR — הוא מוזג כ-#6086 (מיזוג 92b5e6d2d, 27.11), כולל קומיט נוסף של המתחזק 145f226bf (שמירת תוצאת עדכון כשהרענון נכשל תחת עומס).
ההנחה בתור ("never PR'd") שגויה: git cherry upstream/dev origin/test/db-busy-refresh-reset-4490 מסמן את שלושת הקומיטים של הענף (e90d57de7, a194b1886, 65961f495) כ-"-", כלומר הם כבר ב-dev (ae51b6a22, 26ffa636a, 145f226bf).
הראש 0911d1b4f שמופיע ב-prbody/4490b-fix כבר לא קיים בענף; הענף ב-origin הוא 65961f495 = התוכן שמוזג.
אחר כך #6666 של palmoni5 (מוזג 4.12, 16829cea0) הוסיף את מה שנשאר בביקורת של yom-chadash מ-28.11:
- a89c6ef06 / 4644abe1f: בדיקות התאוששות lifecycle אחרי שליחת lifecycleState, ושתי תשובות התאוששות (סעיפים 1-2).
- 0310ba16a: הודעה ברורה כשהשחרור נדחה ברענון ובאיפוס (callers ישירים: navigation_bloc, library_setup_dialog, app_runtime_reset).
- da72a3ad7 / bf8ab4b59: ביטול העברת ספרייה כשהמסד לא שוחרר.
אימות על upstream/dev 7c1e54762 (Flutter 3.50.1, -j 1): library_replace_worker_busy_test + library_update_bloc_test + db_read_worker_test + library_runtime_refresh_service_test — 190 עברו, 0 נכשלו. הבדיקות של 4490b (Bad state בתור מלא) נמצאות ב-dev ועוברות.
לא נוצר ענף test/db-busy-refresh-reset-4490-v2: אין בדיקה כושלת שאפשר לכתוב מתוך 4490b.
מצב האישו: #4490 עדיין פתוח. ייתכן שנשאר רק תרחיש FindRef אמיתי שנשאר פתוח בזמן רענון אחרי שמירת דלתא (סעיף 3 בביקורת של yom-chadash). הבדיקה ב-dev משתמשת בחריגת רענון מבוקרת. לא נמצא שחזור של כשל.
המלצה: לשאול את palmoni5 אם #4490 אפשר לסגור אחרי #6086 + #6666. לא נדרשת עבודה נוספת מצד ה-workers.
