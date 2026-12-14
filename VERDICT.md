DONE
צילומי אפליקציה אמיתית (Linux, Xvfb, ספרייה v41) ל-7121n: GIF לפני/אחרי של גרירת הכרטיסיה השנייה למקום הרביעי, ותמונת גרירה החוצה לאזור הקריאה.
ענף התמונות qa-shots/7121-real @ eaeacfa067f1974a436ec6e94e551341e3203123:
- לפני: https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/drag_before.gif
- אחרי: https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/drag_after.gif
- השוואת אמצע גרירה: https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/middrag_before_after.png
- גרירה החוצה: https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/tearout_before.png , https://raw.githubusercontent.com/dudua99/otzaria/eaeacfa067f1974a436ec6e94e551341e3203123/tearout_after.png
לפני: בזמן הגרירה בתוך הרצועה יש מוק צף (_TabDragFeedback), תמונה ממוזערת (_MiniWindow) וקו הכנסה; הכרטיסיות לא זזות.
אחרי: אין מוק, אין תמונה ממוזערת ואין קו; הכרטיסיה הנגררת עוקבת אחרי הסמן והשכנות זזות במקום אחד.
סדר אחרי השחרור זהה בשניהם: [בראשית, ויקרא, במדבר, שמות]. גרירה החוצה: זהה לפני ואחרי (מוק + _DropPreview).
הגרירה הופעלה ב-TestGesture של העכבר בתוך בדיקת האינטגרציה (xdotool לא מגיע לאפליקציה תחת ה-binding של הבדיקה) — דרך קוד ה-Draggable האמיתי.
פרטים מלאים, לוג לכל פריים וקובץ הבדיקה: REPORT.md.
