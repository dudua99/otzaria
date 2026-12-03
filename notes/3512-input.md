# #3512 הגדרות: ניקוי מפתחות מתים, קוד מת, סתירות בברירות מחדל וטעויות ניסוח
filed: 2026-10-28 by Nathaniel-260 | labels: good first issue | assigned: dudua99 | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

רשימת ניקוי קטנה בהגדרות. אף פריט כאן לא שובר משהו גלוי, אבל כולם מבלבלים את מי שקורא את הקוד או את המסך.

### מפתחות מתים
- [ ] `keyEnableHtmlLinks` / `enableHtmlLinks`: אין לו UI ואין אירוע `Update`, ולכן הערך תמיד `true`. שני צרכנים קוראים ערך שאי אפשר לשנות ([combined_book_screen.dart:3139](https://github.com/Otzaria/otzaria/blob/ede2755a2536870ee33d70ccf42869ab57195049/lib/text_book/view/combined_view/combined_book_screen.dart#L3139), [simple_text_viewer.dart:3335](https://github.com/Otzaria/otzaria/blob/ede2755a2536870ee33d70ccf42869ab57195049/lib/text_book/view/page_shape/simple_text_viewer.dart#L3335)).
- [ ] `keyGoogleCalendarClientId` / `ClientSecret`: נקראים למפה ונכתבים כ-`''`, אבל אין להם אף צרכן ([settings_repository.dart:217-220](https://github.com/Otzaria/otzaria/blob/ede2755a2536870ee33d70ccf42869ab57195049/lib/settings/engine/settings_repository.dart#L217-L220)).
- [ ] `pageShapeBottomFont` ב-`SettingsState`: נטען, אבל אף אחד לא קורא אותו מה-state. הפאנל קורא את `Settings` ישירות ([settings_bloc.dart:121](https://github.com/Otzaria/otzaria/blob/ede2755a2536870ee33d70ccf42869ab57195049/lib/settings/engine/settings_bloc.dart#L121)).

### קוד מת
- [ ] 26 מקומות עם `[EDITING DISABLED]` (בעיקר `key-backup-user-overrides` ב-`system_settings_tab.dart` וב-`backup_service.dart`).
- [ ] ענף המובייל ב-`ShortcutsSettingsTab.build` ([shortcuts_settings_tab.dart:468](https://github.com/Otzaria/otzaria/blob/ede2755a2536870ee33d70ccf42869ab57195049/lib/settings/tabs/shortcuts_settings_tab.dart#L468)): הטאב מוגדר `desktopOnly`, כך שהענף לא מוצג אף פעם.

### סתירות
- [ ] ברירת המחדל של גודל הגופן היא 25 ב-repository וב-`per_book_settings_service`, אבל 16 ב-`SettingsState.initial` ([settings_state.dart:166](https://github.com/Otzaria/otzaria/blob/ede2755a2536870ee33d70ccf42869ab57195049/lib/settings/engine/settings_state.dart#L166)).
- [ ] המתג "הצגת המפרשים בחלונית בצד" נבנה ב-`StatefulBuilder` שקורא את `Settings` ישירות, ולא דרך ה-bloc ([design_settings_tab.dart:522](https://github.com/Otzaria/otzaria/blob/ede2755a2536870ee33d70ccf42869ab57195049/lib/settings/tabs/design_settings_tab.dart#L522)). שינוי בתוך הספר כותב לאותו מפתח ([text_book_bloc.dart:1197](https://github.com/Otzaria/otzaria/blob/ede2755a2536870ee33d70ccf42869ab57195049/lib/text_book/bloc/text_book_bloc.dart#L1197)), אבל שום דבר לא גורם למתג בהגדרות להיבנות מחדש, ולכן הוא עלול להציג ערך ישן. לא נבדק בהרצה.

### ניסוח
- [ ] בתיאור הגיבוי האוטומטי כתוב "**העדכון** מתבצע כל {unit}…" במקום "הגיבוי" ([system_settings_tab.dart:542,550](https://github.com/Otzaria/otzaria/blob/ede2755a2536870ee33d70ccf42869ab57195049/lib/settings/tabs/system_settings_tab.dart#L542)). צריך לעדכן גם את `settings_en.arb`.
- [ ] "תצוגת ספר בPDF": חסר רווח או מקף ([design_settings_tab.dart:102,373](https://github.com/Otzaria/otzaria/blob/ede2755a2536870ee33d70ccf42869ab57195049/lib/settings/tabs/design_settings_tab.dart#L373)).

## Comments
**Y-PLONI** 2026-11-03T16:17:
**אבחון:** ב־`5fecad2` אומתו סתירת 16/25 בגודל הגופן, מפתחות `GoogleCalendarClientId/ClientSecret` ללא צרכן תפעולי ושגיאות הניסוח. שני סייגים: [`pageShapeBottomFont`](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/settings/engine/settings_bloc.dart#L113-L122) אינו שדה ב־state והוא משמש לטעינת הגופן; אין למחוק אותו. `enableHtmlLinks` נקרא מהאחסון, ולכן היעדר מתג אינו מוכיח שהוא תמיד `true`. [מתג המפרשים](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/settings/tabs/design_settings_tab.dart#L522-L541) קורא מהאחסון רק בבנייה, בעוד שינוי בספר אינו מעדכן את `SettingsBloc`; תצוגה ישנה אפשרית אך לא שוחזרה.

**דרך פעולה:** לאחד ברירות מחדל, להעביר את ערך הפיצול לעדכון משותף לספר ולהגדרות, ולנקות מפתחות/ענפים מושבתים תוך התייחסות לערכים מגיבויים ישנים. לתקן גם ARB ולייצר מחדש את הקטלוג. #3998 פתוח, מסיר ארבעה קובצי עורך אחרים ואינו מטפל בניקוי המבוקש.

**אימות:** נקראו בדיקות ההגדרות וטעינת הגופנים; Flutter אינו זמין ולכן לא הורצו. להוסיף בדיקת מעבר הגדרות→ספר→הגדרות וערכים שמורים, ולשמר את בדיקת טעינת גופן המפרשים.

<!-- otzaria-issue-audit:2026-11-03:3512 -->

**yom-chadash** 2026-11-28T21:43:
### בדיקת תשעת הסעיפים מול HEAD — רוב התיקונים כבר קיימים

עברתי על כל הסעיפים ב־`dev@5c075bf`, כולל הכתיבה מתוך הקורא והחיבור ל־SettingsBloc. [PR5585](https://github.com/Otzaria/otzaria/pull/5585) מוזג ב־19 בנובמבר ו[PR4213](https://github.com/Otzaria/otzaria/pull/4213) ב־6 בנובמבר; לכן האבחון הישן של סתירת ברירות המחדל והניסוחים כבר אינו מתאר את הקוד הנוכחי.

| סעיף | מצב נוכחי ומה נשאר |
|---|---|
| `enableHtmlLinks` | עדיין נקרא מהאחסון ומשמש בשני הקוראים. היעדר מתג אינו מוכיח שערכו תמיד true: ערך false שנשמר בעבר עדיין נקרא. ניקוי מחייב החלטת תאימות לערכים ישנים. |
| `GoogleCalendarClientId/ClientSecret` | עדיין נקראים למפה ונכללים באיפוס, אך לא נמצא צרכן תפעולי בשאר `lib`. זה ניקוי קטן שנותר. `GoogleCalendarCredentialsJson` הוא מפתח נפרד, ואין למחוק אותו יחד איתם. |
| `pageShapeBottomFont` | אינו שדה ב־SettingsState; הוא משמש במפורש לטעינת גופן מערכת אחרי הפעלה מחדש. אין למחוק את הקריאה. |
| `[EDITING DISABLED]` | לא נשארו מופעים ב־`lib`. אין עוד 26 בלוקים כאלה לנקות ב־HEAD. |
| ענף מובייל ב־ShortcutsSettingsTab | ענף הבנייה המתואר הוסר; הבנאי הנוכחי בונה את תוכן קיצורי המקלדת בלי אותה הסתעפות. |
| גודל גופן 16 מול 25 | אוחד ל־`AppFonts.defaultReadingSize`, שערכו 25, גם ב־SettingsState.initial וגם באחסון ובהגדרות ספר. |
| מתג החלונית המציג ערך ישן | ה־StatefulBuilder הוחלף בקריאת `state.splitedView` ואירוע UpdateSplitedView; כתיבה מהקורא מגיעה כעת ל־SettingsBloc דרך stream השינויים. |
| ״העדכון מתבצע״ בתיאור הגיבוי | שונה ל״הגיבוי מתבצע״ בקוד ובקטלוג התרגום. |
| ״תצוגת ספר בPDF״ | הכותרת הגלויה היא כעת ״תצוגת ספר ב-PDF״. הכתיב הישן נשאר כמילת חיפוש חלופית, ולא ככותרת שגויה במסך. |

**הנקודות שאסור למחוק כקוד מת:** [enableHtmlLinks נקרא עם ברירת מחדל בלבד](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/settings/engine/settings_repository.dart#L649-L652), כך שערך שמור עדיין גובר עליה. [טעינת pageShapeBottomFont](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/settings/engine/settings_bloc.dart#L173-L181) מתועדת במפורש כמניעת חזרת גופן המפרשים ל־fallback אחרי הפעלה מחדש. מנגד, [שני מפתחות Calendar הישנים](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/settings/engine/settings_repository.dart#L777-L788) הם אלו שאפשר לנקות, לאחר בדיקת תאימות גיבויים; אין להסיק מכך שהגדרת ההזדהות הנוכחית מיותרת.

**מסלול רענון המתג הושלם בפועל בקוד:** [המתג קורא state ושולח אירוע](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/settings/tabs/design_settings_tab.dart#L523-L535). יצירת ה־bloc באפליקציה [מעבירה Settings.changes](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/app_scope/app_scope_providers.dart#L39-L47); [המנוי קורא מחדש את ההגדרות ופולט מצב חדש](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/settings/engine/settings_bloc.dart#L127-L157). קראתי גם את [הבדיקה הקיימת לכתיבת key-splited-view מן הקורא](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/test/settings/engine/settings_bloc_external_changes_test.dart#L154-L164). זו אינה עוד השערה שצריך להוסיף stream חדש; המסלול כבר קיים. לא הורץ GUI במסגרת הסקירה.

לשאר התיקונים: [ברירת המחדל המשותפת](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/theme/app_fonts.dart#L25-L30), [השימוש ב־initial](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/settings/engine/settings_state.dart#L237-L245), [בנאי קיצורי המקלדת](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/settings/tabs/shortcuts_settings_tab.dart#L654-L674), [נוסחי הגיבוי](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/settings/tabs/system_settings_tab.dart#L581-L609), ו[כותרת ה־PDF לעומת מילת החיפוש הישנה](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/settings/tabs/design_settings_tab.dart#L111-L124).

**הטיפול שנותר קטן:** להסיר את שתי קריאות Calendar היתומות ואת תחזוקתן ברשימת המפתחות/האיפוס, תוך שמירת ההגדרה הפעילה; להחליט במפורש אם משמרים enableHtmlLinks ישן או מבצעים הגירה מתועדת. אין צורך להחזיר תיקונים שכבר מוזגו או למחוק את טעינת גופן המערכת. רגרסיה ממוקדת צריכה לשמור ערך false ישן, גודל ברירת מחדל 25, מעבר ספר→הגדרות בשני כיווני המתג, גופן תחתון אחרי הפעלה מחדש וגיבוי שמכיל מפתחות ישנים. בדיקות המקור נקראו, ולא נטען שהורצו כאן או שכל מסך ההגדרות נבדק במערכת חיה.

<!-- otzaria-issue-audit:2026-11-28:3512 -->

