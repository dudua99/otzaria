NOT READY
סיבה: הליקוי הקודי כבר תוקן ב־upstream/dev; השאר תלוי בתשובת המדווחת.
upstream/dev: lib/tools/calendar/services/notification_service.dart:457 —
`audio: soundEnabled ? null : WindowsNotificationAudio.silent()` — מוזג ב־#5016 (70a201de6).
במצב צליל נשלח audio=null = צליל ברירת המחדל של Windows; otzaria-bot (25.11): "במחשבי הבדיקה הצליל נשמע",
ושאל את המדווחת על "השמע צליל" באוצריא בהגדרות Windows ועל "נא לא להפריע" — אין תשובה בשרשור.
לא נוצר ענף, לא נדחף קוד.
הערה: נקודות 534/586 (התראת בדיקה/מיידית) משתמשות ב־WindowsNotificationDetails() — גם הן צליל ברירת מחדל, תקין.
פעולה מוצעת לבעלים: לסגור כ"תוקן ב־#5016 / תלוי בהגדרות המחשב" אם המדווחת לא תשיב.
