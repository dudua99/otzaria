READY
WINDOWS-LOCAL-CHECK: Windows 10/11, "אפקטי הנפשה" כבוי בלי הפעלה מחדש: חלונית צד, לשונית, וגלילה לשורה (תוכן עניינים, חיפוש בספר, Home/End) קופצות בלי תנועה; מדליקים בחזרה וחוזרת התנועה. גם בחלון שני.
motion30b. ענף חדש fix/windows-reduced-motion-3012-v2 @ 4c55f58827b2174fd7c0fd31302e9df5da65e692 (ה-rebase על dev 87075345d חייב ענף חדש, בלי force push; הענף הישן 41a2e24d0 לא נגע).
ארבעת הקומיטים של winmotion30 כמו שהיו, ועוד שניים: בדיקת אימות (נכשלת לפני), ותיקון.
כותרת PR: Windows: "אפקטי הנפשה" כבויים ומשך הצגת הודעות מגיעים לאפליקציה (winmotion30). אין issue, אין Fixes.
1. טבלה: 70 מקומות מה-grep של המתאם (TABLE.tsv כאן): 21 גלילות scrollToLine (תוקנו בשורש, LineScrollController.scrollToLine -> AppMotion.controller), 10 לא מכוסים ותוקנו, 13 כבר מכוסים, 25 אינם אנימציה. סריקה רחבה משלי (AnimationController/Animated*/TabController/moveTo/animateScroll/transitionDuration) לא מצאה עוד.
2. תוקנו בעזרים הקיימים בלבד; animateScroll -> AppMotion.scroll עם jumpBy. בדיקה: אותו מקום סופי כמו באנימציה בשורות בגבהים שונים (רגיל ורציף), והקוד אחרי await רץ.
3. שמירה: UIL-023 (strict) מורחב: AppTokens.anim*/Durations.*/kThemeAnimationDuration שלא דרך AppMotion, גם בענף של תנאי, ו-animateBack/animateScroll/moveTo. לפני: 10 ממצאים בדיוק, אחרי: 0. דוגמאות violating/clean נוספו. תיעוד ב-DD-21 (לא ב-CI_ENFORCEMENT: שורה סמוכה משתנה ב-#8337 ו-#3036 והייתה יוצרת התנגשות).
4. merge-tree מול dev נקי; מול 35 PRs פתוחים: התנגשות חדשה אחת, #8346 (פיצול app_top_bar.dart): שורת הבנאי של _reveal, פתרון = אותה שורה ב-app_top_bar_layout.dart. אין חפיפת קבצים עם #8480 #8510 #8460 #8506.
בדיקות: 307 קבצים, ענף 5503/6 מדולגות, dev 5492/6; 13 "כישלונות" זהים בשני הצדדים = קבצי עזר בלי main שנכנסו לרשימה. flutter analyze ו-format נקיים, ui_lint 0.
QA עצמי (QA.md 8): חלון שני – ערך סטטי לאותו isolate; רצף מהיר – כל scrollToLine קורא את הערך ברגע הקריאה; עלות – שתי קריאות bool לכל גלילה. השפעה גם על macOS/Android/Linux עם "הפחת תנועה": גלילה לשורה קופצת שם – בהתאם ל-DD-21 q10 Q12 "בכל המסכים".
לא אושר על Windows אמיתי: השינוי החי (ה-VM של GitHub לא מחיל SPI_SET), כתוב ב-BODY.
