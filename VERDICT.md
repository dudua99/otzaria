READY
7688r-qa: QA בלתי תלוי של prbody/7688r-fix. הענף fix/first-run-window-fits-work-area-7688 @ 20552d4db (= ראש PR #7764). לא נדחפו קומיטים: הקוד תקין. תוקן רק ה-BODY.
כותרת ה-PR (נושא קומיט התיקון): "תיקון issue #7688 — חלון ההפעלה הראשונה לא גדול משטח העבודה של המסך". הגוף מסתיים ב-Refs #7688 (כמו בסבבים הקודמים).
נכשל בבסיס: קובץ הבדיקה הועתק ל-worktree של upstream/dev 1df72681d: שתי בדיקות #7688 נכשלות (1280x720 ו-1600x900 במקום 1092x582). בראש ה-PR הקודם 36882f4c5 נכשלת רק בדיקת התאום (1600x900). בענף שתיהן עוברות.
בדיקות קשורות (8 הקבצים שמייבאים window_persistence/screen_retriever, ‎-j 1, Flutter 3.50.1): ענף 314/0, ראש PR קודם 313/1, בסיס 312/2. תואם בדיוק לדיווח היצרן.
אימות "תשובה לסקירה": da3a6580f (SW_MAXIMIZE→SW_SHOW), 89dfcd89c (runner 1280x720@(10,10) → 240x240 מוסתר + setSize/center ב-Dart), bc6ef0edc (התאום), ‏PerMonitorV2 ב-manifest, ‏screen_retriever_windows 0.2.2 ‏rcWork/scale — כולם נכונים. applyRestoredBounds רץ ב-_initializeProcessSingletons לפני presentMainWindow — נכון.
תיקון BODY: ב-Windows ‏center() של האפליקציה הוא centerMainWindow של ה-runner (CenterWindowOnCursorMonitor, ‏c93dababc), לא window_manager/calcWindowPosition. ה-QA הקודם (7688-qa) כבר תיקן זאת, וה-BODY של 7688r החזיר את הניסוח השגוי. תוקנו "התיקון" ופסקת ה-DPI (מסכים מעורבים: בחירת המסך ב-Dart לוגית, המרכוז ב-runner פיזי; WM_DPICHANGED משמר גודל לוגי; אין החמרה מול dev). עודכן SHA הבסיס.
קוד: בחירת המסך ב-_fitToCenterDisplay זהה ל-calcWindowPosition וגם ל-MONITOR_DEFAULTTOPRIMARY של ה-runner במסך יחיד. חריגה/נתון חסר → הגודל המקורי (כמו dev). שחזור רגיל לא השתנה. אין דרך קצרה יותר.
analyze + format (שני הקבצים): נקי. ui_lint: יציאה 0, 0 הפרות חדשות (ההבדלים בטבלה נובעים מ-192 קומיטים ב-dev שהענף מאחוריהם; הענף לא נוגע ב-tool/ או docs/).
קונפליקטים: merge-tree מול upstream/dev 1df72681d נקי. נבדקו 446 ראשי PR מ-#7000 ומעלה (api.github.com חסום): רק #7079 ו-#7764 נוגעים ב-window_persistence; ‏#7079 מתנגש כבר עם dev עצמו — אין קונפליקט חדש.
אין הגדרה חדשה.
להחלטת המתחזקים (נשאר ב-BODY): מיקסום בהפעלה ראשונה כשברירת המחדל לא נכנסת.
בדיקה ויזואלית מקומית מומלצת: Windows, פרופיל נקי, ‏1920x1080 ב-150% או 1366x768 ב-125% (REAL SHOTS NEEDED נשאר ב-BODY).
