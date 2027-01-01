READY
QA בלתי תלוי (T1, 01.01 18:50Z) של prbody/ta8g-g-fix — ענף test/audit-ta8g @ d12408f10 (קומיט אחד של T3 על upstream/dev b4e720777). אין קומיטי תיקון בענף הבדיקות.
כותרת הקטע: בדיקות שולחנות העבודה: הסרת שתי בדיקות כפולות בגרירת השולחנות
1. 'שולחן עבודה אחד: אין ידית' (:1469) — אותו _pumpSwitcherAt(1200x1600, שולחן אחד, docked ברירת מחדל) ואותו expect(handle, findsNothing) הם שתי השורות הראשונות של :1279, שבודקת גם את הריווח של שורה יחידה. כפילות אמיתית.
2. ערך 60 בטבלת 'עכבר: לחיצה ותזוזה אחרי $ms ms' — dragFrom(mouse, moveAfter 60 ברירת מחדל, early (0,4), גימל→אלף) זהה בדיוק ל-dragRow הראשון של :1015, שבודקת את אותה תנועה (ids[2], ids[0], false) ועוד. כפילות אמיתית; 0 ו-20 נשארו.
3. מוטציות (worktree נפרד, שתיהן, כל ההסרות): items_list_view.dart:356 '< 2' → '< 1' — בענף נכשלות 2 ('ידית בכל שורה…' ו-'"שולחן עבודה חדש" בקו אחד…'). reorder_handle.dart:12 החזקה 50 → 5000 ms — בענף נכשלות 16, ובהן :1015. הקוד שוחזר.
4. "מי משתמש היום": תוקן קטע אחד ב-BODY.md (קומיט 3f72d3842 על prbody/ta8g-g-fix): tab_context_menu.dart:114 הוא onReorder של סרגל הכרטיסיות, לא ItemsListView. הרשימה היחידה שמעבירה onReorder ל-ItemsListView היא WorkspacesView; הסימניות וההיסטוריה בלי סידור. ReorderHandleRow/reorderHandleHold — רק ב-items_list_view/reorder_handle. נכון.
5. ספירות: test/workspaces בסיס b4e720777 ‏136/0/0, ענף 134/0/0 — שוחזר; ההפרש = 2 ההסרות. כיסוי 5,220 = 5,220 שורות lib, אף שורה לא אבדה.
6. analyze/format נקיים; רק test/ (+1 −6); תגית #8467 נשארת בשם הקבוצה. merge-tree מול upstream/dev 8bd2d6a12 נקי. 63 PR פתוחים (01.01 18:45Z): אף אחד לא משנה את workspaces_view_test.dart; הקובץ לא ב-testaudit-openprs.
BODY.md: זהה ל-prbody/ta8g-g-fix @ 3f72d3842.
