NOT READY
ANDROID-LOCAL-CHECK: אין KVM בענן (‏/dev/kvm חסר) — אי אפשר להריץ אמולטור. הסיבה לא הוכחה מהקוד, ולכן לא נכתב תיקון (NO GUESSING).
בדיקה מקומית (Android Studio, אמולטור API 34/35 arm64/x86_64, גרסת dev):
 1. פתחו ספר טקסט ⋮ "עוד פעולות" ← "מסך מלא", ואז Back/כפתור היציאה — ודאו שהמצב חוזר רגיל.
 2. היכנסו למסך מלא, עברו לאפליקציה אחרת, והריצו `adb shell am kill org.otzaria.otzaria` (מוות תהליך ברקע). חזרו לאפליקציה.
    צפוי לפי הקוד: הסרגלים מוסתרים (WindowFullscreenCubit נטען מ-key-is-fullscreen=true) אבל שורת המצב של המערכת גלויה,
    כי בהפעלה קרה אף אחד לא קורא SystemChrome.setEnabledSystemUIMode (רק FullscreenHelper.toggleFullscreen קורא).
 3. גללו למטה בספר כבד (הסרגלים נעלמים — ChromeAutoHide, 00ddb62d63), עברו מיד לאפליקציה אחרת וחזרו: הסרגלים נשארים מוסתרים
    עד גלילה למעלה/הקשה. זו התנהגות מתוכננת, אבל ייתכן שזה מה שהמדווח מכנה "מסך מלא".
מועמדים (קוד upstream/dev 6f0668b34):
 א. lib/core/windowing/window_fullscreen_cubit.dart:11-18 — מצב ההתחלה נקרא מההגדרה השמורה key-is-fullscreen גם באנדרואיד;
    lib/core/window_persistence.dart (applyPendingFullscreen) מחיל אותה רק בשולחן העבודה. אחרי מוות תהליך האפליקציה עולה
    ב-immersive layout (main_window_screen.dart:3995 shouldUseImmersiveLayout). דורש שהמסך המלא היה פעיל קודם.
 ב. lib/navigation/view/custom_title_bar.dart:930-943 — כפתור "מסך מלא" קטן בפינת סרגל הקורא בטלפון (לחיצה בטעות?).
 ג. lib/widgets/layout/chrome_auto_hide.dart — הסתרת הסרגלים בגלילה (לא מצב מסך מלא אמיתי).
 ד. תוסף: ui.setFullscreen (plugin_bridge_adapter.dart:5624) — דורש user activation, לא סביר בלי לחיצה.
NEEDS REPORT: בדוח 3c86664d — האם יש ב-settings snapshot את key-is-fullscreen=true; האם יש סימן ל-cold start/process death
(AppExitInfoChannel: REASON_LOW_MEMORY / app start מיד אחרי ההחלפה); מה המסך והכרטיסיה הפעילה (ספר/תוסף).
שאלות למדווח (קצר):
 - "כשזה קורה — שורת המצב של הטלפון (שעון/סוללה) נעלמת, או רק הסרגלים של אוצריא (למעלה ולמטה)?"
 - "האם גלילה למעלה או הקשה על הטקסט מחזירה את הסרגלים? ואם לא — האם כפתור 'חזור' מחזיר?"
 - "'הנגן' — אפליקציה אחרת בטלפון, או תוסף בתוך אוצריא?"
 - "האם האפליקציה נפתחת מחדש (מסך פתיחה) כשחוזרים אליה?"
ענף: לא נוצר ענף קוד. אין PR.
