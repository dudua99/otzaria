READY
צילומים מהאפליקציה האמיתית (7500sh, worker 00-C): qa-shots/7500-real2 @ 089d64835 — before_note_popup.png, after_note_popup.png, compare_popup_edge.png. BODY.md = BODY של 7500s16-qa, וההערה REAL SHOTS הוחלפה בסעיף "## צילומים מהאפליקציה". הקוד לא השתנה: fix/popup-scrollbar-gutter-7500 @ 53a49fd6b8.
מדידה (עץ ה-render ופיקסלים): לפני — האגודל 18 פיקסלים משולי החלונית, 2 מהטקסט; אחרי — 2 פיקסלים מהשוליים, 6 מהטקסט, הטקסט 16 מהשוליים משני הצדדים. תואם את הבדיקה.
הערה: qa-shots/7500-real כבר היה קיים (04:33Z, ריצה אחרת), לכן הצילומים האלה ב--real2.
QA בלתי תלוי (worker 00-B) ל-prbody/7500s16-fix. לא נדרשו תיקונים, ולא נדחפו קומיטים.
ענף: fix/popup-scrollbar-gutter-7500, ראש 53a49fd6b8 (ללא שינוי), 2 קומיטים מעל upstream/dev 4a51d40eb (בדיקה, תיקון).
כותרת PR: תיקון issue #7500 — פס הגלילה בחלונית הערה יושב בשולי החלונית ולא צמוד לטקסט
Closes #7500. ה-issue פתוח (נבדק 16.12), ואין PR פתוח שמכסה אותו.
נכשל על הבסיס: קובץ הבדיקה הועתק ל-worktree של upstream/dev: 4 המקרים החדשים נכשלים; בענף 4/4 עוברים.
שורש ותיקון: נבדקו. הריווח 16 של _LinkPreviewPanel עוטף את ה-SingleChildScrollView, ולכן הפס יושב בתוכו. התיקון מעביר רק את הריווח בצד הפס (ימין פיזי, כמו EdgeScrollbarBehavior.right של האפליקציה) לתוך אזור הגלילה. הוא חל רק כש-contentScrolls: true. כל 5 הקוראים של InlineBookNotePreviewContent ו-PersonalNotesListView בחלונית מעבירים אותו, ובשאר המקומות (הדיאלוג של PersonalNotesListView, showContent אחר, show, חלונית התפריט) הריווח הוא EdgeInsets.zero וההתנהגות זהה.
רגרסיות: תוכן קצר (בלי פס) נראה כמו קודם. במובייל אין פס, והפריסה זהה. גלגלת בריווח עכשיו גוללת. ב-PersonalNoteContentView אין אזור גלילה פנימי, ולכן reserveGutter:false לא משפיע עליו.
בדיקות קשורות (122 קבצים, flutter test -j 1, Flutter 3.50.1): בענף 1465 עברו, 0 נכשלו, 0 דולגו. בבסיס 1461 עברו ו-4 נכשלו (רק החדשים), 0 דולגו.
dart analyze על 6 הקבצים: נקי. dart format --set-exit-if-changed: נקי (0 שינויים). ui_lint --check: תקין, 0 חדשות.
קונפליקטים: merge-tree נקי מול upstream/dev 4a51d40eb. אין קונפליקט חדש מול אף אחד מ-114 ה-PR-ים הפתוחים.
אין הגדרה חדשה.
להחלטת המתחזקים (ב-BODY): חלונית המפרש (LinkHoverPreviewContent) לא שונתה. ה-triage של הבוט מזכיר "הערה או מפרש", ומהצילום/הספר ("חברותא על מנחות") נראה שזו חלונית ההערה.
REAL SHOTS NEEDED: גם ב-QA לא צולמה האפליקציה האמיתית. המצבים המדויקים מופיעים בהערה בסוף BODY.md. מומלצת בדיקה חזותית מקומית או משימת צילומים (notes/linuxshots/SHOTS.md) לפני ה-PR.
