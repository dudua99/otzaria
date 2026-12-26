READY
לאמת בדוח 387bc59f (לוג התוסף hadabadra-concordance): אם יש "RPC timeout: app.openUrl", התיקון מכסה את הדיווח. אם הודעת ה"הועתקה" הופיעה מיד בלי timeout, זה קוד התוסף, ואז להחליף ל־Refs #8276.
סיבה: app.openUrl ו־shortcut.create ממתינות לדיאלוג אישור, אבל לא היו ב־hasOwnTimeout. אחרי 30 שניות התוסף קיבל error.timeout בזמן שהדיאלוג פתוח, ואישור מאוחר פתח את הקישור בכל זאת.
שורש: 739bf11a4 (דיאלוג אישור ל־openUrl בלי החרגה מה־timeout). shortcut.create הוא תאום של אותה תבנית.
ענף: fix/plugin-openurl-8276 @ 15ea19a1f7356dbac1290d038eaff180c1121c6b (2 קומיטים מעל upstream/dev 29ee380c6)
כותרת PR: תיקון issue #8276 — app.openUrl ו-shortcut.create ממתינים להחלטת המשתמש בלי timeout
בדיקות (bridge + docs): ענף 1147/1 דולגה/1 נכשלה; dev 1145/1/1. הכישלון זהה וקיים כבר על dev.
הבדיקה החדשה נכשלת על dev ועוברת על הענף.
analyze/format נקיים, ui_lint בלי הפרות חדשות. אין קונפליקטים חדשים מול 35 ה־PRs הפתוחים.
אין שינוי חזותי ואין הגדרה חדשה.
