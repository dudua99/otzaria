READY
WINDOWS-LOCAL-CHECK: כמו ב-prbody/6956v5-fix — בענף האבחון diag/link-target-6956v4 ‏@ 31db6c123 להריץ שוב fg6956d: חלון שני מ-otzaria://window/new כשהאפליקציה החלופית בחזית, לחיצה על פס הכותרת של החלון השני, מעבר לאפליקציה החלופית, ואז otzaria://open/book/3860. צריך להופיע "[#6956] activateWindow window-view-2" מיד אחרי הלחיצה, ואחרי הקישור last=window-view-2 ו-"dispatched OpenBookAction handled=true" בחלון השני.
QA בלתי תלוי (U7). ענף: fix/view-window-click-activates-6956 ‏@ 27f5583cd (3 קומיטים מעל upstream/dev e928f85bb: בדיקה, תיקון, קיצור הערה).
כותרת ה-PR: תיקון issue #6956 — קישור חיצוני נפתח בחלון שנלחץ אחרון. ‏Fixes #6956 (המקרה של חלון אחד לא משתחזר על dev לפי המדידה של 19.12; נוספה על כך שורה ב-BODY).
קומיט QA שנדחף: 27f5583cd — ההערה בקוד הייתה 3 שורות, ו-AGENTS.md מגביל ל-2. אין שינוי התנהגות.
השורש אומת ב-SDK ‏3.50.1: ‏_window_win32.dart:417-419 ‏(isActivated = GetForegroundWindow()==hwnd), ו-558-559 (notifyListeners רק ב-WM_SIZE/WM_ACTIVATE). ‏view_window_scope.dart מסמן חלון רק מהבקר. זה מתאים למדידה ב-notes/6956v5.md (אחרי לחיצה אין activated=true, אחרי SetForegroundWindow יש).
הבדיקה החדשה נכשלת על upstream/dev (שורה 716: LastActiveWindow נשאר primary) ועוברת בענף.
בדיקות (-j 1, test/core/windowing + test/app_scope): בענף 500 עברו, 2 דולגו, 0 נכשלו. על הבסיס עם הבדיקה החדשה: 499 עברו, 2 דולגו, 1 נכשלה (החדשה). בלעדיה: 499/2/0.
בדיקות נוספות שמייבאות את הקבצים (text_book_screen_actions_test, window_listener_focus_keyboard_test): 80/80 בענף ו-80/80 בבסיס.
analyze ו-dart format נקיים בשני הקבצים. ‏ui_lint --check: 0 חדשות. ה-baseline לא השתנה.
קונפליקטים: merge-tree מול upstream/dev נקי. אף PR מ-#7600 ואילך לא נוגע ב-view_window_scope.dart. רשימת ה-PR-ים הפתוחים לא זמינה, כי api.github.com חסום.
תופעות לוואי שנבדקו:
- חלון ראשי: אין בו Listener, וההפעלה שלו נשארת דרך onWindowFocus.
- גלגלת או גלילה בחלון לא פעיל הן PointerSignal ולא PointerDown, ולכן לא מסמנות את החלון.
- גרירת טאב בין חלונות: ה-PointerDown שייך לחלון המקור, ולכן היעד לא מסומן בטעות.
- גרירת החלון דרך פס הכותרת (startDragging ב-onPanStart) קורית אחרי ה-PointerDown.
- דיאלוגים ושכבות של החלון נמצאים מתחת ל-child, ולכן Listener עם translucent תופס גם לחיצה על אזור ריק.
- לחיצה בחלון היא תמיד הפעלה שלו, ולכן היא לא יכולה לגנוב את הניתוב מחלון שהופעל אחריה.
אין הגדרה חדשה ואין שורות אבחון. אין שינוי ויזואלי, ולכן לא נדרשים צילומים.
