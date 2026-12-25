READY
QA קבוצה עצמאית (T1, 25.12) של prbody/ta3-g-fix — ענף test/audit-ta3, ראש fc80927a5 (4 קומיטים על upstream/dev 6aa6162c1). לא נוספו קומיטים; BODY.md זהה לשל היצרן.
כותרת הקטע: בדיקות החלונית הצדדית: הסרת בדיקה שלא בודקת, כפילויות ואיחוד
כל 5 השורות נקראו מול הבדיקה המקבילה, וכל המוטציות שוחזרו בעותק נפרד של הקוד (הבדיקות הישנות מ-dev רצו לצד בדיקות הענף):
  1 (לא בודקת): בלי FloatingPanel — ‎:601, ‎:649 ושתי בדיקות השוליים נכשלות; צבע קבוע אדום ל-FloatingPanel — ‎:601, ‎:649 נכשלות, והבדיקה שהוסרה עוברת (כלומר לא תפסה את השבירה).
  2 (כפילות): ‎_paneEverOpened = widget.maintainState‎ — 12 בדיקות בענף נכשלות, ביניהן ‎:504 (רוחב) ו-‎:447 (מחזורים).
  3 (איחוד): איפוס ‎_paneEverOpened‎ בסגירה — הבדיקה המאוחדת נכשלת (ועוד 4); ‎count: 4‎ נוסף לסופה.
  4 (כפילות): בלי ‎onPaneResizeEnd‎ ב-‎_onDragEnd‎ — 3 בדיקות ב-panes_behavior_test נכשלות (כולל ‎:126). הפלטפורמה (windows) משפיעה רק על BarButton.isTouch (אזור לחיצה/מראה הידית), לא על סיום הגרירה.
  5 (כפילות): ‎usesPushLayout‎ בלי ‎hasRoomForSideBySide‎, וגם דיווח רק בפעם הראשונה — ‎panes_behavior_test:223‎ נכשלת בשתיהן.
"מי משתמש": AdaptiveSidePane נבנה ב-10 קבצים ב-lib (9 מסכים + nav_side_panel), כולל splited_view_screen ו-library_browser; onLayoutModeChanged — text_book_screen ו-pdf_book_screen. נכון.
ספירות שוחזרו: test/widgets/*.dart (82 קבצים) בסיס 6aa6162c1 ‏921/0/0 → ענף 916/0/0. כיסוי: 10367 → 10363, ההפרש בדיוק adaptive_side_pane.dart:496–499 כמנומק (נבדקות ב-panes_behavior_test:223, מוטציה 5).
analyze — אין בעיות; dart format --set-exit-if-changed — נקי; השינוי רק ב-test/widgets/adaptive_side_pane_test.dart; אין תגיות issue בשורות שהוסרו.
התמזגות: merge-tree מול upstream/dev 0d913ce4e נקי; הקובץ, adaptive_side_pane.dart ו-panes_behavior_test לא השתנו ב-dev מאז הבסיס.
PR-ים פתוחים (36, נבדקו קבצי כולם): אף אחד לא נוגע בקובץ הבדיקה (#2860 שברשימה הישנה נסגר). ‏#8156 משנה את lib/widgets/layout/adaptive_side_pane.dart (צפיפות רוחב, followsDensity) — לא בקבצי הענף, אין התנגשות, ולא נוגע בהתנהגויות של הבדיקות שהוסרו.
