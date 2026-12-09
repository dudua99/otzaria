READY
מוכן מבחינת הקוד והבדיקות בלבד. את ההתנהגות ב-Windows אי אפשר לבדוק בענן, וצריך לאמת אותה מקומית לפני פתיחת ה-PR.
ענף: fix/link-raises-window-6956-v2 @ b77eff1386a93a8dbd2462dd0ec481eacb7656f1, מעל upstream/dev 78925e2d5, שני קומיטים (בדיקה, ואז תיקון). ממוזג בלי התנגשות על dev הנוכחי e44bc1dd6.
כותרת: תיקון issue #6956 — קישור מוורד מעלה את חלון אוצריא הפתוח (גרסה 2). Refs #6956: הסיבה המקורית עדיין לא נמדדה.
מה נעשה: המופע השני רק מעביר את ההרשאה (ASFW) ואת הקישור, ואז יוצא. המנתב בוחר את היעד ומעלה אותו (התנהגות dev). raiseSelf משחזר ראשי ממוזער. ShowWindowAsync בהפעלה בלי קישור. אבחון [#6956] ביומן.
3 הממצאים: (1) ו-(2) נבדקים ב-activation_gate_test, והבדיקות לא מתקמפלות על 69b44b655 ועל dev. (3) ‏ShowWindowAsync, נבדק ב-SecondaryInstanceWindowAction(false).
בדיקות: 31 קבצים קשורים. בענף 359 עברו, 0 נכשלו. ב-dev 349 עברו ונכשל 1 (קובץ בדיקות התור לא מתקמפל). activation_gate_test: 5 חדשות עוברות. analyze ו-format נקיים, ui_lint זהה, אין התנגשות חדשה מול 46 PR.
לא נבנה כאן ל-Windows: main.cpp ו-flutter_window.cpp לא קומפלו. CI של Windows יבדוק.

בדיקות מקומיות ב-Windows (להריץ עם `flutter run -d windows` ולסנן ביומן "[#6956]"):
1. חלון אחד, אוצריא מאחורי וורד, ללחוץ על קישור otzaria://open/book/…: אוצריא בחזית. ביומן: "link drained: foregroundGrant=true waitedMs=<n>", ‏"link target: main window", ‏"raised main window: foregroundIsApp=true".
2. כמה חלונות (ריבוי חלונות), כשהחלון האחרון שהיה פעיל הוא חלון Dart: הוא עולה, ולא הראשי. ביומן: "link target: Dart window <id>" ו-"raised Dart window: foregroundIsApp=true".
3. ראשי ממוזער: הוא משוחזר ועולה. ביומן: "raised main window: foregroundIsApp=true".
4. otzaria://window/new: שום חלון קיים לא עולה, ונפתח חלון חדש. אין שורת "raised" לחלון קיים.
5. קישור שנדחה (למשל otzaria://xyz): לא עולה כלום, ואין שורת "raised".
פענוח: foregroundGrant=false אומר שהמופע השני עצמו לא קיבל הרשאה. foregroundGrant=true יחד עם foregroundIsApp=false אומר שההרשאה פגה עד ההעלאה, וכדאי לבדוק את waitedMs. בשני המקרים צריך להחזיר את המדידה לפני הצעד הבא.
אין הגדרה חדשה.
