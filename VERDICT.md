READY
QA בלתי תלוי ל-ta11-3. לא נדרשו קומיטים: הענף test/audit-core-multiview-ta11-3 נשאר ב-38b3af762 (קומיט אחד מעל dev 04dd3bb51).
כותרת PR: בדיקות core/windowing/multiview: הסרת כפולות
3 הסרות, נבדקו כולן:
- כל בדיקה שהוסרה זהה בקלט ובטענות לבדיקה מקבילה שנשארה (או חלשה ממנה). hwnd לא רשום ≡ hwnd חסר ב-resolve.
- מוטציות (מוחזרו אחרי כל אחת): (atTaskbarEdge&&moveLoop)→false; if(!outcome.snapped)→if(true); _outsideWorkArea→false. בכל אחת נכשלות 2–3 בדיקות שנשארו, וגם הבדיקה שהוסרה.
- "מי משתמש היום": handleDroppedOutside נקרא מ-lib/navigation/view/tab_context_menu.dart:140; _handOffToSystem מ-cross_window_tab_drag.dart:284/304 — נכון.
ספירות (Flutter 3.50.1, ‏19 קבצי multiview): ענף 186 עברו / 0 נכשלו; dev ‏189 / 0 (הקובץ: 25 מול 28). ההפרש = 3 ההסרות.
כיסוי: הקובץ לבדו, dev מול ענף — 1175 שורות lib מכוסות בשניהם, אף שורה לא אבדה.
analyze ו-format נקיים. רק test/ השתנה; הקובץ לא ברשימת קבצי ה-PRs הפתוחים; אין תגיות issue בשורות שהוסרו.
קונפליקטים: merge-tree מול dev הנוכחי (1b20b6096) נקי; 66 PRs פתוחים נבדקו — אף אחד לא נוגע בקובץ.
BODY.md: נוספה הערה שמספרי השורות לפי dev, ופסקת האימות החוזר.
אין החלטות פתוחות. אין שינוי חזותי.
