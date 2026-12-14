READY
QA עצמאי ל-6828t. ענף fix/selection-before-comma-6828 @ aa18698f0 (מעל upstream/dev aa2dcb38d), בלי קומיטים חדשים מה-QA.
כותרת PR: תיקון issue #6828 — גרירה שמסתיימת באות מנוקדת לא חותכת את הניקוד שלה. Refs #6828 (לא ידוע אם זה המצב המדויק של המדווח).
שורש: אומת. getPositionForOffset של _RenderSelectionFillParagraph (ae655f48f / b14eeb3da) מחזיר את עמדת המנוע כמו שהיא, גם באמצע צירוף (אות+ניקוד). זו לא רגרסיה.
התיקון: הצמדה לגבול הצירוף לפי מרכז תיבת האות. הקואורדינטות עקביות: _glyphBoxesForSelection מחזיר תיבות מתוקנות (unshifted), כמו ה-offset שנכנס; אותה תבנית כמו getOffsetForCaret הקיים (toPlainText + CharacterBoundary בכל קריאה — אותו מחיר כמו הסמן הקיים). צירוף עם \n לא משתנה.
צרכנים אחרים של getPositionForOffset (selection_hit_test, reader_line_render.locate, word_at_position, rtl_selection_shortcuts): העמדה זזה לכל היותר בתוך צירוף אחד; בטקסט מנוקד הם מתנהגים עכשיו כמו בטקסט לא מנוקד. הקישורים (hitTest של RenderParagraph) לא עוברים דרך ה-override.
LTR: גם שם ההצמדה פעילה — לטקסט לטיני בלי סימנים מצורפים אין שינוי (העמדה כבר על גבול).
בדיקת אימות על lib של dev: 0/2 (נבחר "בְּעַצְמָה" בלי המפיק); בענף 2/2.
133 קבצים קשורים: ענף +2208, בסיס +2206 -2 (הבדיקות החדשות). 3 קבצי עזר שאינם בדיקות נכשלים ב-loading בשניהם.
analyze/format נקיים; ui_lint 86 = בסיס. merge-tree נקי מול dev ומול 55 PRs פתוחים.
לא חזרתי על מדידת xdotool באפליקציה; הלוגים של המפיק (before/after) ב-prbody/6828t-fix. אין שינוי חזותי.
