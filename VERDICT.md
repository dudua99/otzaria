READY
QA בלתי תלוי ל-5676m (revert + מיזוג dev ב-PR ‏#5676). לא נדרשו קומיטים נוספים; לא נדחף דבר לענף.
ענף: feat/hide-footnote-markers-4389 @ 75282299667b059a44ab7a28e0e5c2aea95005f1. כותרת PR: תיקון issue #4389 — הסתרת "ציוני המפרשים" מסתירה גם את ציוני הערות השוליים. Closes #4389.
revert: ‏git diff upstream/dev...HEAD אינו כולל ‎.github/‎ ולא linux/ — אומת.
מיזוג: שינויי lib של ה-PR אחרי המיזוג זהים לשינויים המקוריים (0b4553ed4), פרט לשמירת structuralMarkerPattern ?? _structuralMarkerElement מ-dev — פתרון נכון.
הוכחת כשל: בדיקות ה-PR (footnote_markers_follow_anchor_markers_test + selected_text_copy_test) הועתקו ל-dev ונכשלו שם 4 בדיקות; בענף כולן עוברות.
בדיקות (185 קבצים, -j 1, Flutter 3.50.1): ענף +2721 -1; dev ‏(3251e1ca9) +2714 -0.
הכישלון היחיד: page_shape_super_commentary_wait_test ("מפרש שמור שאינו ברשימה…"), בדיקה תלוית תזמון וזמן אמת. בהרצות חוזרות של הבדיקה לבדה: ענף 3/6 עוברות, dev ‏2/6 — לא נגרם על ידי ה-PR.
analyze: אין בעיות; format: 0 שונו; ui_lint: אותן 83 שורות כמו dev.
upstream/dev התקדם 21 קומיטים מאז המיזוג; git merge-tree מול dev הנוכחי נקי, לכן לא נדרש מיזוג נוסף.
קונפליקטים מול 87 PR-ים פתוחים: קונפליקט חדש אחד בלבד — PR #6570 ‏(palmoni5, "דיווח טעות: הקשר סביב המופע…") ב-combined_book_screen.dart: ‏#6570 העביר את בניית lineAt לפונקציית עזר _selectionLineAt, וה-PR הזה עוטף שם את rawLine ב-_injectNumberedNoteMarkers. הפתרון פשוט (להחיל את העטיפה בתוך פונקציית העזר), והוא באחריות מי שימוזג שני.
הגדרות: אין הגדרה חדשה (hideNoteMarkers נגזר מהמתג הקיים "ציוני המפרשים").
החלטה פתוחה: ‏prbody/4389b-qa המליץ על ענף מחליף (fix/footnote-markers-follow-anchor-markers-4389) ולסגור את #5676; לפי notes/5676m.md הוחלט לעדכן את #5676 — הרכז יוודא שלא ייפתחו שניהם.
בדיקה חזותית: לא נדרשה ביחידה זו (אין שינוי התנהגות מעבר ל-PR המקורי).
אפשר להוציא את ה-PR ממצב טיוטה כשה-CI ירוק.
