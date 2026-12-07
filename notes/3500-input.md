# #3500 [דיווח מהתוכנה] באג קיצור מקשים חזר
filed: 2026-10-28 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 7.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

הבאג של מעבר בין טאבין על ידי קונטרול+טאב, או קונטרול+מספר כרטסיה
חזר, לפעמים עובד, לפעמים לא, לא הצלחתי למצוא חוקיות.
אולי (השערה) כאשר אחרי פתיחת התוכנה נפתחו רק תוספים או קבצי PDF, ולא נפתחו קבצי טקסט - אז זה קורה, אך לא בטוח שזה קבוע.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99802 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/cd7b05c8-35b3-450b-9e72-bd1dd6ac2451)

<!-- app-report: cd7b05c8-35b3-450b-9e72-bd1dd6ac2451 -->
<!-- app-labels: from-app, bug, platform:windows -->

## comments
### OtzariaBot 2026-10-30T00:32
**נשלח מייל למדווח**

נושא: שאלה על הקיצור Ctrl+Tab באוצריא

> שלום,
> 
> תודה על הדיווח על הקיצור Ctrl+Tab (ו-Ctrl+ספרה) למעבר בין לשוניות. לא הצלחנו לשחזר את התקלה, ולכן נשמח לכמה פרטים:
> 
> 1. כשהקיצור לא עובד, איזו לשונית פעילה: ספר PDF, ספר רגיל, או תוסף?
> 2. על מה לחצת לאחרונה לפני שהקיצור הפסיק לעבוד (למשל בתוך ה-PDF, בתוך תוסף, או בשדה חיפוש)?
> 3. אם לוחצים בעכבר על הלשונית הפעילה ואז על Ctrl+Tab, האם הקיצור חוזר לעבוד?
> 4. האם היה פתוח באותו זמן חלון נוסף של אוצריא?
> 
> תודה רבה,
> צוות אוצריא

[הדוח המלא (למפתחים)](https://otzaria.org/library/admin/app-reports/cd7b05c8-35b3-450b-9e72-bd1dd6ac2451)

<!-- app-report-contact: cd7b05c8-35b3-450b-9e72-bd1dd6ac2451 -->

### OtzariaBot 2026-10-30T07:36
**תשובת המדווח במייל**

> ב"ה
> 
> 1. לי אישית קרה כשהיה ספרים אישיים או תוספים.
> 2. אאל"ט בתוסף, אבל ניסתי לעבור ידנית לכרטיסיות אחרות, ללחוץ - שום דבר לא
> עזר.
> 3. לא
> 4. לא
> 
> הבעיה בבאג הזה - שהוא מתעתע, לפעמים מפסיק לעבוד, ואז פתאום כן.
> זה היה ככה גם בעבר כשהיה את הבאג הזה, בלי שום חוקיות נראית לעין

[הדוח המלא (למפתחים)](https://otzaria.org/library/admin/app-reports/cd7b05c8-35b3-450b-9e72-bd1dd6ac2451)

<!-- app-report-reply: cd7b05c8-35b3-450b-9e72-bd1dd6ac2451 -->

### Y-PLONI 2026-11-03T16:13
**אבחון** (נבדק ב־`5fecad2`): אומת בקוד ש[מטפל הקיצורים נוצר במסך הראשי](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/navigation/view/main_window_screen.dart#L3725-L3733), בלי תלות בפתיחת ספר טקסט; [גשר התוספים כולל Ctrl+Tab ו־Ctrl+1–9](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/plugins/services/plugin_host_shortcuts.dart#L83-L98). גם במסלול PDF לא נמצאה חסימה שלהם בהגדרות ברירת המחדל. הסיבה לשיבוש לסירוגין טרם שוחזרה; לפי תשובת המדווח, גם מעבר בעכבר לא שחרר אותו.

**דרך פעולה:** לשחזר ב־Windows מהפעלה חדשה עם PDF בלבד, ואז עם התוסף המדויק (חסרים שמו וגרסתו). לתעד `keydown → otzaria_host_shortcut → KeyboardShortcuts`, ובכל שלב את הפוקוס, המקשים הלחוצים וה־route הפעיל, כדי להבדיל אובדן אירוע מחסימה במטפל. #3971 פתוח כטיוטה ועוסק בפוקוס אחרי חזרה לתוסף; טרם הוכח שפותר מקרה זה.

**אימות:** 10 מקרי Node לסקריפט הקיים עברו: Ctrl+Tab ו־Ctrl+Shift+Tab גם בשדות עריכה, וסינון אירועים מבוטלים/חוזרים או עם modifiers נוספים. זו הדמיה בלבד; Windows ובדיקות Flutter לא הורצו.

<!-- otzaria-issue-audit:2026-11-03:3500 -->

### yom-chadash 2026-11-28T22:01
### עדכון מסלול הקיצורים והפוקוס — עדיין אין שחזור של התקלה לסירוגין

בדקתי מחדש מול `dev@5c075bf`, כולל תשובת המדווח: התקלה קרתה עם ספרים אישיים/תוספים, מעבר ולחיצה בעכבר לא שחררו אותה, ולא היה חלון נוסף. לכן אין הצדקה לחזור על ההשערה שפתיחת ספר טקסט היא תנאי להפעלת הקיצורים, או לקבוע שזה רק פוקוס שנפתר בלחיצה.

יש עדכון לאבחון הקודם: [PR #3971](https://github.com/Otzaria/otzaria/pull/3971) **נסגר ללא מיזוג**, אך מסלול בדיקת הפוקוס הנייטיבי כבר קיים בקוד הנוכחי. ב־Windows, [`PluginWebViewFocus.request` פונה לערוץ המופע עם `requestFocusIfNeeded`](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/services/plugin_webview_focus.dart#L204-L239), וב[תלות הנעולה `d56dcc4`](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_windows/windows/custom_platform_view/custom_platform_view.cc#L423-L429) יש מטפל המוסר את הקריאה ל־view. סגירת ה־PR אינה אומרת שהמימוש הזה חסר, וקיום המימוש אינו מוכיח שתוקנה התקלה המתעתעת שבדיווח. גם ערך ההצלחה בצד Dart מציין שהקריאה הועברה, לא מדידה שהמקלדת אכן הגיעה ליעד.

המסלול הנוכחי שנבדק:

- [מטפל הקיצורים נוצר במעטפת המסך הראשי](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/navigation/view/main_window_screen.dart#L3890-L3907), ונרשם ל־[early/late handlers של הפוקוס](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/shortcuts/keyboard_shortcuts.dart#L90-L130). אין תלות בהפעלת קורא טקסט קודם.
- [`Ctrl+Tab`, `Ctrl+Shift+Tab` ו־`Ctrl+1–9` מופיעים ברשימת הקיצורים הקבועים של הגשר](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/services/plugin_host_shortcuts.dart#L89-L104). [הסקריפט מעביר אותם גם מתוך שדה עריכה, אם האירוע לא טופל כבר בידי התוסף ולא סומן כחזרה](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/view/plugin_sdk_scripts.dart#L132-L148).
- [הקבלה בגשר](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/view/plugin_tab_page.dart#L805-L815) מפעילה [`dispatch`, שמנקה רישום מיושן של המקש ומשגר אירועי מקלדת ל־Flutter](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/services/plugin_host_shortcuts.dart#L204-L255). משם [מטפל הניווט](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/shortcuts/keyboard_shortcuts.dart#L673-L714) פועל במסך העיון; נבדקים גם החלון הפעיל, route ומקשי הצירוף. ב[מפת קיצורי ה־PDF](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/pdf_book/utils/pdf_shortcut_bindings.dart#L6-L33) אין תפיסה מובנית של צירופי מעבר הטאבים; קיצורים שהותאמו אישית דורשים בדיקה בנפרד.

**מה נותר לאבחן:** לא זוהו שם התוסף וגרסתו, או רצף פעולות שמוביל למצב התקוע. בהישנות יש לבדוק באותה הקשה אם האירוע הגיע לדף, אם שוגר `otzaria_host_shortcut`, אם הגיע ל־Flutter, ואם התקבל או נדחה בשער הניווט. לצד כל שלב צריך לרשום את הפוקוס, המסך/route ומקשי הצירוף שנחשבים לחוצים. כך אפשר להבדיל בין אובדן הקשה נייטיבית, טיפול של תוסף, רישום מקשים שנותר או דחייה של מטפל המארח — בלי לבחור אחד מהם כסיבה ללא ראיה. אין צורך לשאול שוב על חלון שני או להציע לחיצה בעכבר כפתרון שכבר נוסה ולא עזר.

**טיפול ורגרסיה:** לתקן את התחנה שבה האירוע אובד או נדחה, לאחר זיהויה. לבדוק הפעלה חדשה עם PDF בלבד, ספר אישי ותוסף מזוהה; יציאה וחזרה לתוסף; `Ctrl+Tab` בשני הכיוונים וספרות רגילות/נומריות; ולהבטיח שאירוע שהתוסף טיפל בו במכוון אינו מופעל שוב גם במארח. אין בסיס להפוך את כל הקיצורים לבלתי מותנים או לעקוף דיאלוג חוסם.

זו סקירת קוד, תלות נייטיבית והיסטוריית PR. לא הורץ Windows ולא שוחזרה ההתקנה המדווחת; אין כאן הכרזה שהתקלה נפתרה.

<!-- otzaria-issue-audit:2026-11-28:3500 -->


