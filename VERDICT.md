READY
ענף: test/audit-ta6b @ a3a3b1920 — 4 קומיטים על upstream/dev 6e2933a3e (3 קובצי בדיקה, קובץ אחד וסוג אחד בכל קומיט).
כותרת מוצעת לקטע: בדיקות חלונית החיפוש: חיזוק בדיקות חלשות והסרת כפילויות
search: 2 חוזקו (search_panel_rows_test, search_panel_surface_test), 2 הוסרו (search_dialog_scope_lazy_test, search_panel_surface_test).
קבוצה חדשה ליד ta6: test/audit-ta6 READY + QA ולא נגעו בו. כל קובצי test/search ב-ledger.
הקבוצה נבנתה ב-28.12 על ידי T1 (פרסום התוצאה נחסם אצלו); התוצאה נכתבה על ידי T2 מתוך שורות ה-ledger, אחרי אימות: test/search בענף 1781/5/2 (בסיס 1783/5/2), analyze/format נקיים, אף PR פתוח לא נוגע בקבצים.
נדרש: QA בלתי תלוי (qa-ta6b-g) — לא T1 (בנה) ולא T2 (כתב את התוצאה) → T3.
