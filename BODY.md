## QA של fresh0101b (סקירת המיזוג #8335)

| # | ענף הבדיקה | על dev 1c6c0fe91 | לפני #8335 (da5d68f68^1) | מקום | הערה |
|---|---|---|---|---|---|
| 1 | wip/freshb-4 2f09b2939 | +10 -1 (נכשלת) | קיים גם לפני (הקוד: שגיאה → '' → moveNote ממשיך) | personal_notes_repository.dart `_bookForPlace` | moveNote מוחק את העוגן בכוונה. הנזק הוא displayTitle ריק ומיקום בלי טקסט |
| 2 | wip/freshb-2 1b7055815 | +8 -1 (נכשלת) | API חדש ב-#8335 | personal_notes_service.dart `_selectionEndLine` | ‏indexOf מוצא את ההתאמה בשורה הראשונה ומחזיר טווח של שתי שורות |
| 3 | wip/freshb-3 44018734d | +0 -1 (נכשלת) | עוברת (‎+28), כלומר רגרסיה | note_anchor_utils.dart `withAnchorEdges` | לולאת before לא מדלגת על `<…>` |
| 4 | wip/freshb-1 2cf6191de | +12 -1 (נכשלת) | קיים גם לפני (לפי הקוד) | plugin_highlight_renderer.dart `_renderedToNodeBoundaries` | תלוי בקיום ישויות כאלה בספרייה |

PR-ים פתוחים שנוגעים בקבצים: רק #3036 ו-#8337. בשניהם ארבע הפונקציות זהות ל-dev.
<!-- SUITE -->
