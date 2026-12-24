## מה היה שבור

Fixes #7883

הוחלט ב-issue (Y-PLONI, 22.12): השבתה של תוסף סוגרת את כל הכרטיסיות שלו, גם מוצמדות וגם חלוניות בטאב מפוצל. כשיש כרטיסיות פתוחות, מוצגת אזהרה לפני ההשבתה. בסקירה של PR #8073 נמצאו ארבעה פערים, וה-PR הזה סוגר את כולם.

## מה השתנה מאז הסקירה

1. **היסטוריית הסגירות (Ctrl+Shift+T).** הסגירה האוטומטית עוברת עכשיו דרך אירוע חדש, `PrunePluginTabs`, שאינו רושם בהיסטוריה. הוא גם מוציא מההיסטוריה רשומות ישנות של אותו תוסף. כך השחזור מחזיר את הכרטיסייה שנסגרה ידנית ולא נתקע על כרטיסיית התוסף.
2. **חלון אחר.** האות הקיים בין החלונות (`PluginRegistryRepository.groupChanges`) נשלח עכשיו גם בהשבתה ובהפעלה. חלון אחר שמקבל אותו טוען מחדש את רשימת התוספים, ולא רק את הקבוצות, וסוגר אצלו את הכרטיסיות. האזהרה סופרת גם כרטיסיות שפתוחות בחלונות אחרים.
3. **שולחן עבודה אחר.** הכרטיסיות של התוסף יוצאות גם משולחנות העבודה השמורים (`PrunePluginTabsFromWorkspaces`). שאר התוכן של השולחן נשמר. לכן הפעלה מחדש של התוסף ומעבר לשולחן לא מחזירים כרטיסייה שהמשתמש אישר לסגור.
4. **שני מסלולי הסרה.** הסרה של תוסף פיתוח שואלת לפני הניתוק כשיש לו כרטיסיות פתוחות. גם הדיאלוג "נמצא תוסף ישן באותו שם" אומר שהכרטיסיות של התוסף הישן ייסגרו.

כל מסלולי ההשבתה וההסרה שואלים דרך פונקציה אחת (`openPluginTabsNote`), וכל הסגירה עוברת דרך `closeUninstalledPluginTabs`.
**מצב בטוח לא סוגר דבר:** תוסף שמושבת רק בגלל מצב בטוח שומר על הכרטיסיות שלו, גם בחלון וגם בשולחנות השמורים. כשל בקריאת מסד התוספים משאיר את הרשימה הקודמת, ולכן גם הוא לא סוגר כרטיסיות.

שורש הבעיה: הסגירה האוטומטית של eb0a35d83 שלחה `RemoveTab`, אירוע של סגירה ידנית שנרשם בהיסטוריה. היא פעלה רק על הכרטיסיות החיות של החלון שבו התוסף השתנה. המאזין לאות בין החלונות (2eb292955) טען מחדש רק את הקבוצות.

אין הגדרה חדשה ואין שינוי ב-pubspec.

## צילומים מהאפליקציה

build של Linux על Xvfb, ממשק בעברית, ספרייה v41, חלון 1400x900. התוסף הוא "גלריית עיצוב" (`docs/plugin-sdk/examples/design-gallery`), מותקן כחבילת ‎.otzplugin‎. "לפני" הוא הראש שנבדק בסקירה, ו"אחרי" הוא הענף הזה.

**Ctrl+Shift+T אחרי השבתה.** לפני: שום כרטיסייה לא חוזרת. אחרי: ברכות, שנסגרה ידנית, חוזרת.

| לפני | אחרי |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/34953e82dffe733dc13e4194fc6f84e06103a680/before_2_after_ctrl_shift_t.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/34953e82dffe733dc13e4194fc6f84e06103a680/after_2_after_ctrl_shift_t.png) |

**הפעלה מחדש ומעבר לשולחן השמור.** לפני: כרטיסיית התוסף חוזרת. אחרי: נשאר רק שבת.

| לפני | אחרי |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/34953e82dffe733dc13e4194fc6f84e06103a680/before_3_workspace_b_after_reenable.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/34953e82dffe733dc13e4194fc6f84e06103a680/after_3_workspace_b_after_reenable.png) |

**בדיקה עם הפעלה מחדש של התוכנה:** ארבע הפעלות על אותה תיקיית נתונים. (1) הפעלה במצב בטוח: כרטיסיית התוסף נשארת פתוחה בחלון ובשולחן השמור. (2) הפעלה רגילה, השבתה ואזהרה. (3) הפעלה מחדש והפעלת התוסף: השולחן השמור נשאר בלי הכרטיסייה.

| מצב בטוח | אזהרה לפני השבתה | אחרי הפעלה מחדש |
|---|---|---|
| ![מצב בטוח](https://raw.githubusercontent.com/dudua99/otzaria/8d2058c99302b18c4f5bda0e8ffb2a2a578d4941/7883t_1_safe_mode_tab_kept.png) | ![אזהרה](https://raw.githubusercontent.com/dudua99/otzaria/8d2058c99302b18c4f5bda0e8ffb2a2a578d4941/7883t_2_disable_dialog.png) | ![אחרי הפעלה מחדש](https://raw.githubusercontent.com/dudua99/otzaria/8d2058c99302b18c4f5bda0e8ffb2a2a578d4941/7883t_3_after_restart_reenable_workspace.png) |

**לא נבדק ידנית:** שני חלונות ב-Windows. ב-Linux אי אפשר לפתוח חלון שני, ולכן המקרה הזה מכוסה רק בבדיקות.

## בדיקות

20 בדיקות חדשות, עם TabsBloc, WorkspaceBloc ו-PluginSystemBloc אמיתיים, חלקן על מסד SQLite אמיתי:
- `test/tools/plugin_tabs_close_history_workspaces_test.dart` (4): היסטוריית הסגירות, חלונית בטאב מפוצל, שולחן עבודה שמור.
- `test/plugins/bloc/plugin_disable_other_window_test.dart` (2) ו-`test/plugins/view/plugin_tabs_warning_other_window_test.dart` (5): חלון אחר, האזהרה, והתוסף הישן באותו שם.
- `test/plugins/view/plugin_open_tabs_warning_test.dart` (+3): הסרה של תוסף פיתוח.
- `test/tools/plugin_tabs_partial_list_test.dart` (6): מצב בטוח, כשל בקריאת המסד ותוסף פיתוח שהתיקייה שלו חסרה לא מוחקים כרטיסיות שמורות. השבתה אמיתית מנקה אותן. Ctrl+Shift+T אחרי השבתה. השבתה בחלון א׳ טוענת את חלון ב׳ פעם אחת, בלי לולאה.

על הראש שנבדק בסקירה (`5e3b3bbf1`), הבדיקות שבודקות את הפערים נכשלות. בענף כולן עוברות.

`flutter test -j 2 test/tools test/tabs test/workspaces test/plugins test/navigation test/core/windowing test/settings/panels`:
- בענף: 9602 עוברות, 38 מדולגות, 2 נכשלות.
- ב-upstream/dev `4badfe05e` עם קובצי הבדיקה של הענף: 9572 עוברות, 38 מדולגות, 25 נכשלות. 23 מהן הן בדיקות של התיקון.

שתי הבדיקות שנכשלות בענף נכשלות גם ב-dev, כי הסביבה רצה כ-root: `navigation_repository_test` "מסד שאינו קריא" ו-`plugin_bridge_adapter_test` "כשל באמצע הכתיבה".
`dart analyze` ו-`dart format` נקיים. ב-`dart tool/ui_lint_cli.dart` אין הפרות חדשות.
