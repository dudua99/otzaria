NOT READY
WINDOWS-LOCAL-CHECK + MAINTAINER DECISION: מה אמורה לעשות גרירת כרטיסיה מטה מהרצועה אל תוך החלון: פיצול/תצוגת שחרור כמו היום, או חלון חדש כמו בכרום? זה חופף ל-7121t, שעובד כעת על אותו קוד בענף feat/tab-drag-chrome-like-7121.
למה לא תוקן: הוצאת כרטיסיה לחלון נפרד קיימת רק ב-Windows. ‏RunnerWindowChannel.canDragTabsOut = Platform.isWindows && MultiViewMode.enabled (lib/core/windowing/runner_window_channel.dart:68), וההחלטות עצמן מתקבלות ב-runner הנייטיבי (windowAtCursor, ‏approachingTop, ‏minUpwardTravel, לולאת ההזזה של Windows). אין דרך לשחזר את זה ב-Linux בענן, ולפי "בלי לנחש" לא שיניתי קוד. palmoni5 כתב על ה-issue: "לחקור היטב, ולטפל בזהירות!".
מה שהמדווח מתאר תואם את התכנון הנוכחי ב-dev ‏77c9108aa (lib/core/windowing/cross_window_tab_drag.dart, ‏_poll):
1. "גרירה למטה לא מוציאה לחלון": בתוך חלון המקור (target.isSelf) אין מסירה. השחרור נשאר ב-Flutter, כלומר פיצול או תצוגת שחרור.
2. "רק כשנוגעים בראש המסך": מסירה מוקדמת ל-Windows (Snap Layouts) קורית רק אחרי יציאה מהרצועה, תנועה מעלה (approachingTop ו-deepest - y >= minUpwardTravel, ברירת מחדל 24), ורק אחרי שהמוק נשלח (_snapshotSent).
3. "אחר כך זה בלתי נמנע, אי אפשר להחזיר": אחרי _handOffToSystem הגרירה בידי Windows (_cancelFlutterDrag). שחרור מעל חלון המקור אמור לבטל (outcome.isSelf → _hideSystemPreview), אבל אין חזרה לסידור בתוך הרצועה. צריך לבדוק ב-Windows אם isSelf מגיע נכון כשמשחררים מעל הרצועה.
4. "לפעמים לא עובד בכלל": אם המוק לא נשלח (_snapshotSent false, צילום שקוף או כושל), אין מסירה מוקדמת כלל. מעל חלון אחר יש המתנה של עד 6 פעימות (כ-360ms). כדאי לחפש ב-log של הדוח את "צילום הכרטיסיה יצא שקוף" או "צילום הכרטיסיה לגרירה נכשל".
WINDOWS-LOCAL-CHECK: ב-Windows 11 (MultiView פעיל), על dev: (א) לגרור כרטיסיה 100px מטה ולשחרר: מה קורה? (ב) לגרור מטה ואז מעלה לראש המסך עד שמופיע Snap Layouts, להחזיר אל הרצועה ולשחרר: האם הכרטיסיה חוזרת למקומה, או נפתח חלון? (ג) לחזור על זה 10 פעמים בגרירה מהירה ולבדוק ב-log אם הצילום יצא שקוף.
אותו מדווח (Build 28000) פתח באותו יום את #7121. ‏Nathaniel-260 כתב שם (14.12 18:28) שמשיכה לחלון חדש תדרוש X זמן ו-Y מרחק כמו בכרום. זה בדיוק 7121t (claim פעיל). מומלץ להחליט על #7119 אחרי ש-7121t ייכנס, ולהפנות אליו.
אין ענף ואין PR.
