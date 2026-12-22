READY
WINDOWS-LOCAL-CHECK: נדרש מכשיר Windows 11 עם מסך מגע לפני מיזוג. שבעת השלבים מופיעים ב-prbody/6563z-fix וב-BODY תחת "להחלטת המתחזקים". הקומפילציה הנייטיבית תיבדק ב-job "Build (Windows)" של ה-CI.
ענף: fix/windows-touch-keyboard-6563 @ 37acb37ec6. בסיס upstream/dev f4a5074dc, ו-dev לא זז מאז. ב-QA לא נוספו commits.
כותרת ה-PR: תיקון issue #6563 — מקלדת המגע של Windows עולה בנגיעה בשדה כתיבה
Fixes #6563. זה תיקון מלא בצד האפליקציה. palmoni5 ציין (2.12) את flutter/flutter#193026, שעדיין פתוח, ולכן הנושא רשום תחת "להחלטת המתחזקים".
כישלון על הבסיס: הבדיקה לא מתקמפלת על upstream/dev, כי השירות לא קיים שם. על הענף 10/10 עוברות.
מה נבדק מעבר למה שבדק מי שכתב את התיקון: אותן 10 הבדיקות עוברות גם עם TargetPlatformVariant.only(windows), כלומר עם מחוות TextField של Windows כמו באפליקציה ולא של Android (ברירת המחדל של flutter_test).
test/core/windowing + test/installer (-j 1): בסיס 916/132 מדולגות/1 נכשלת, ענף 926/132/1. הכישלון זהה בשניהם: release_packaging_test, ProcessException, חסר כלי בסביבה. startup_watchdog_test 17/17.
analyze ו-format נקיים. ui_lint: אין הפרות חדשות, ו-baseline לא השתנה.
merge-tree נקי מול dev ומול 144 ראשי PR (הפתוחים מ-18.12 וכל מספר מ-7900 ומעלה). אין קונפליקט חדש.
סקירה: אין הגדרה חדשה ואין שינוי ב-pubspec. במצב native, RoGetActivationFactory ו-HStringReference מקושרים דרך windowsapp שכבר נמצא ב-CMakeLists, וה-thread הוא COM STA (main.cpp). ה-hit-test נעשה לפי event.viewId, ולכן עובד גם בחלון משני. כשל ב-InputPane מחזיר false בשקט. ההסתרה נשלחת רק אחרי הצגה שהשירות עצמו ביצע.
החלטה פתוחה: palmoni5 העדיף לחכות למעלה הזרם (2.12). ה-PR מציע פתרון ביניים. וגם: האם TryShow מכבד את ההגדרה "When no keyboard attached" (שלב 7 בבדיקה).
אין שינוי חזותי בממשק, ולכן אין צורך בצילומים.
