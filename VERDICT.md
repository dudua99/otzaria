NOT READY
WINDOWS-LOCAL-CHECK: Windows 11, גרסת dev. (1) חלון ממוקסם → עיון עם טאב פתוח → כפתור "מסך מלא" → כפתור "צא ממסך מלא". (2) אותו דבר מחלון רגיל (לא ממוקסם). (3) מסך מלא ואז מעבר למסך הספרייה, שגורם ליציאה אוטומטית. בכל מקרה לבדוק: GetWindowRect מול rcWork של המסך, האם IsZoomed, והאם שורת הכותרת והטאבים חתוכים למעלה.
אי אפשר לשחזר כאן. הבאג תלוי בקוד ה-Windows הנייטיבי של window_manager (הפורק Otzaria/window_manager @ 181407ed0), ו-Linux לא מריץ את המסלול הזה. לכן אין ענף ואין שינוי קוד, לפי כלל "לא מנחשים".
המסלול בצד האפליקציה: FullscreenHelper.toggleFullscreen(false) (lib/utils/ui/fullscreen_helper.dart) קורא ל-setFullScreen(false) ואז ל-setTitleBarStyle(hidden). בכך אין גבולות משלו.
השערה, לא מאומתת: בצד הנייטיבי (windows/window_manager.cpp, ‏SetFullScreen) הכניסה ממצב ממוקסם לא מבטלת את המקסום, ומציבה את החלון על rcMonitor.
ביציאה, כשהחלון עדיין IsZoomed, רק מתרעננת המסגרת ונשלח SC_MAXIMIZE. כשהחלון כבר ממוקסם הפקודה הזו לא עושה כלום, ולכן החלון יכול להישאר בגבולות rcMonitor ולא rcWork.
יחד עם adjustNCCALCSIZE (window_manager_plugin.cpp), שמחשב את אזור הלקוח לפי rcWork, זה יכול לחתוך את החלק העליון.
מהיציאה ממצב רגיל משוחזר g_frame_before_fullscreen, ולכן שם זה פחות סביר. צריך לבדוק במקרים 1 ו-2 כדי להבחין בין השניים.
אם ההשערה נכונה, התיקון שייך לפורק Otzaria/window_manager: ביציאה, כשהחלון היה ממוקסם, לבצע SW_RESTORE ואז SW_MAXIMIZE, או SetWindowPos ל-rcWork. הוא לא שייך לאפליקציה.
תשובה לשאלה של palmoni5 ("למה יש לחצן מסך מלא במסך מלא?"): במסך מלא הכפתור כבר מוצג במצב יציאה, עם הטולטיפ "צא ממסך מלא" והאייקון full_screen_minimize (custom_title_bar.dart, ‏_buildFullscreenCaptionButton). כפתור ההגדלה/שחזור מוסתר במסך מלא (app_window_caption.dart).
במסך הספרייה הכפתור לא מוצג בכלל (isAllowedInContext), וב-Windows מעבר לספרייה יוצא ממסך מלא אוטומטית. לכן "הכפתור המעוגל" בצילום של המדווח הוא כנראה "צא ממסך מלא".
קשור: #7494, הטאבים חתוכים למעלה במסך מלא ב-Windows. ייתכן שהשורש משותף (WM_NCCALCSIZE במצב hidden או fullscreen). 7688 לא קשור ישירות: שם מדובר בגבולות בהפעלה הראשונה.
להחלטת המתחזקים: אין. צריך בדיקה ב-Windows, ואחריה תיקון בפורק window_manager לפי התוצאה.
