READY
QA בלתי תלוי של libupd2 (וסבב libupd שלפניו, באותו ענף). אין issue; הבקשה מהמתחזק.
ענף: feat/library-update-fewer-requests-libupd @ 46e05e23a — ללא שינוי, לא נדחפו קומיטים.
כותרת PR: עדכון ספרייה: בדיקה חוזרת בלי בקשות ל-api.github.com — הפניית releases/latest לספרייה ולרכיבים הנלווים, ומטמון מניפסטים
אימות כשל על dev (b038fc184):
- companion_release_redirect_test: על dev 4 עוברות / 5 נכשלות; בענף 9/9.
- cached_library_release_client_test עם GithubLibraryReleaseClient של dev: 3 עוברות / 6 נכשלות (האחרון כלל לא מתקמפל על dev בלי הלקוח החדש); בענף 9/9.
סוויטה (library_update, app_scope, update, external_catalog, empty_library, magic_dictionary, biographies x3), -j 1:
- ענף +1653 ~51 -7; dev +1635 ~51 -7. אותן 7 כשלונות בדיוק (root/SQLITE_READONLY, gpg חי, ניקוי גיבוי) — סביבה. ההפרש = 18 הבדיקות החדשות.
analyze נקי, format נקי (9 קבצים, 0 שינויים), ui_lint: 0 חדשות.
merge-tree מול dev נקי. מתוך 100 PRs פתוחים רק #6890 נוגע בקובץ משותף (app_scope_providers) — 0 קונפליקטים לפני ואחרי.
סקירת קוד: כל מסלול נפילה (הפניה חסומה/429/מקור כונן/מטמון פגום) חוזר ל-API כמו קודם; ביטול נזרק ונתפס כמו קודם; ביוגרפיות שומרות "לעולם אינו זורק"; הקטלוג מוריד version.txt מאותה כתובת קבועה כמו קודם. טענות "לא שונה" (וקטורים סמנטיים רק כש-!upToDate, תלמוד בבלי רק בהתקנה ראשונה) אומתו בקוד.
אין הגדרה חדשה, אין שרת אוצריא. וידאתי שהבדיקות לא כותבות ל-~/.local/share/otzaria אמיתי.
להחלטת המתחזקים: הקבועים 24 שעות / שעה; רישום המילון נשמר בשורש הנתונים (לא ליד lexical.db), כך שגם החלפת נכס בתוך אותו release נקלטת רק תוך 24 שעות.
אין שינוי חזותי. בדיקה מקומית מומלצת: Windows מאחורי NetFree, "עדכן ספרייה" פעמיים, לוודא ב-Fiddler שבפעם השנייה אין אף בקשה ל-api.github.com.
