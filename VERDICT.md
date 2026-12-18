READY
ענף: test/audit-text-book-page-shape-ta1-12, ראש 8caefa6d0 (בסיס upstream/dev 1ac6201a7). השינוי רק ב-test/text_book/view/page_shape/, 2 קבצים, 30 שורות נמחקו.
כותרת PR: בדיקות text_book/view/page_shape: הסרת שתי בדיקות כפולות
23 קבצים שבפנקס היו רשומים כ-kept(scan) נקראו במלואם. הוסרו 2 בדיקות שחוזרות על קלט וציפייה של בדיקה קיימת. כל אחת מוכחת ב-2 מוטציות, שנתפסות גם בלי הבדיקה שהוסרה.
התיקייה (44 קבצים): בבסיס 387/0/0, בענף 385/0/0. כיסוי: לא אבדה אף שורה. analyze ו-format נקיים.
אף קובץ לא מופיע ברשימת הקבצים של PR-ים פתוחים.
מועמדים שלא הוכחו, ולכן לא שונו (פירוט ב-BODY תחת "נבדקו ונשארו"):
- copy_after_right_click מול dynamic_copy.
- simple_text_viewer_test:2216, שנשאר ירוק גם בלי התנאי _isMenuFocused.
