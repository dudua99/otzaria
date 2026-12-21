READY
QA בלתי תלוי ל-7990. ענף fix/safer-mode-external-links-7990 @ 905885ef5f3c6e24eaedd3b53eb368012becf60f (6 קומיטים מעל a1ec75174 = upstream/dev הנוכחי).
כותרת PR: תיקון issue #7990 — במצב סייפר פתיחת קישור מחוץ לאוצריא דורשת סיסמה
Fixes #7990. אין הגדרה חדשה: נעשה שימוש במצב סייפר הקיים (protectedModeEnabled + סיסמה, verifySaferModePassword).
קומיטים של QA: 0844bb4f8 — רגרסיה שנמצאה: e990ea310 העביר גם את openInstaller (קובץ ההתקנה של העדכון, מקומי ומאומת) דרך launchExternalUrl, כך שבמצב סייפר התקנת עדכון ביקשה סיסמה. openInstaller רץ גם בסגירת החלון (_handleWindowClose); ביטול שם החזיר false שאיש לא בודק, והעדכון אבד בשקט. עכשיו launchLocalFile (file: בלבד) בלי סיסמה + בדיקה שנכשלת על ראש המתקן (דיאלוג הופיע). 905885ef5 — בדיקת השמירה תופסת גם launchUrlString (חוץ מ-OtzarBook:// המקומי במק, שהוחרג בכוונה).
נבדק: אין עוד launchUrl/launchUrlString ישיר ב-lib; ביטול לא פותח דפדפן (בדיקה + צילום); סיסמה נכונה פותחת (בדיקה); מצב סייפר כבוי — shouldRequireSaferModePassword מחזיר true מיד, אין דיאלוג. mailto/tel עוברים דרך הסיסמה (גם הם יציאה מהאפליקציה). exe/OtzarBook:// ו"פתח בסייר הקבצים" לא השתנו, כפי שהמתקן כתב.
WebView של תוספים: ניווט פנימי נשאר בתוך ה-WebView (pluginNavigationPolicy: http(s) רק לרשימת הרשת של התוסף, אחרת CANCEL), וסכמות חיצוניות מבוטלות (onLaunchingExternalUriScheme cancel:true). לא נמצאה דרך לדפדפן המערכת; window.open/target=_blank ב-WebView2 לא נבדק בפועל (אין Windows).
fail-on-base: tools_launcher_safer_mode_test על dev — 6 עברו, 1 נכשל (אין דיאלוג); בענף עובר.
טסטים (184 קבצים שמייבאים את הקבצים שנגעו, -j 1): ענף 4325/~20/-3, dev 4321/~20/-3. ההפרש = 4 בדיקות חדשות; 3 הכישלונות זהים (הרצה כ-root).
analyze + format --set-exit-if-changed נקיים על 28 הקבצים; ui_lint exit 0, אין הפרות חדשות.
merge-tree: נקי מול dev. PR-ים פתוחים שנוגעים באותם קבצים (7958, 7941, 7919, 7918, 7623, 7528, 3036 נקיים; 6319, 6220 מתנגשים כבר מול dev — אותה רשימה בדיוק): אין התנגשות חדשה.
צילומים אמיתיים: qa-shots/7990-real @ 8fb186e6b (Linux WPE, Xvfb, ספרייה v41) — מוטמעים ב-BODY. לפני: אין דיאלוג, https://otzaria.org/plugins נשלח לפתיחה. אחרי: דיאלוג "אמת סיסמה", שום דבר לא נשלח, גם אחרי ביטול. (ההרנס מחליף את UrlLauncherPlatform ברשם כדי לא להפעיל דפדפן אמיתי ולתעד מה נשלח.)
להחלטת המתחזקים (ב-BODY): סיסמה מול חסימה מלאה; אחרי ביטול הסיסמה, בהערות אישיות/דיקטה/עדכון מוצגת הודעת "הקישור לא נפתח" הקיימת.
pubspec.lock לא בענף.
