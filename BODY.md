## מה השתנה

סקירה של 3 קבצי בדיקות מתוך `test/core/windowing/multiview/` (כל גופי הבדיקות נקראו והושוו לבדיקות האחיות):
בדיקה אחת **חוזקה**, בדיקה אחת **הוסרה ככפילות**, ושתי בדיקות עם אותה הכנה **אוחדו** לאחת (כל ההצהרות נשמרו). אין שינוי בקוד היישום (`lib/`).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / חלשה כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 7bd8e02ce | `in_process_tab_drop_order_test.dart:239`, "שחרור מקור אחרי העברה משאיר את מצב התוסף ביעד" | `ToolTab.fromJson` / `toTransferJson` (העברת כרטיסיות בין חלונות: `in_process_tab_drop.dart:256`, `view_window_opener.dart:257`, `runner_window_channel.dart:294`) | ההצהרה הייתה `expect(json['pluginRestoreState'], isNotNull)` — כל ערך כלשהו עבר, גם מצב ריק או שגוי, בעוד הערך הידוע הוא `'content'` | `tab_transfer_restore_state_test.dart` (בדיקות לכרטיסיות מפוצלות ולדחייה) | חוזקה: `contains('content')`. מוטציה: ב-`ToolTab.fromJson`, `seed(tab._pluginKey, '{}')` במקום המצב שהתקבל — הבדיקה הישנה עוברת, החדשה נכשלת |
| 2 | 6c01918cf | `closed_windows_restart_test.dart:163`, "כשל בשמירת רשימת השחזור אינו מוחק את סשן החלון" | `ViewWindowOpener` (רשימת החלונות שנסגרו, `lib/core/windowing/multiview/view_window_opener.dart`, שימוש: `window_listener.dart`, `restoreLastClosedWindow`) | אותה הכנה (`_FailingClosedStore`, `closeView`) ואותה הצהרה (`load(2).tabsJson` נשאר) כמו תחילת הבדיקה שאחריה, שמוסיפה גם בדיקת שחזור אחרי פתיחת חלון חדש. הקבוצה נושאת `issue #5495` ונשארת | `closed_windows_restart_test.dart:208`, "נשמר סשן לאחר כשל כתיבה ופתיחת חלון חדש" | הוסרה. מוטציה: מחיקת הסשן בענף הכשל (`await _store.delete(removeSlot)`) — הבדיקה המקבילה נכשלת |
| 3 | 516a1e291 | `view_window_opener_test.dart:617` ו-`:659`, "פריים ראשון שלא הגיע: false, החלון נהרס והסשן נמחק" + "יומן החלונות: פריים ראשון שלא הגיע נרשם, גם אחרי ההריסה" | `ViewWindowOpener.openWindow` — שימוש: `cross_window_tab_drag.dart:442`, `toc_open_menu.dart:55` ועוד; `WindowEventLog` — `app_report_collector.dart:366` | שתי הבדיקות הן אותה הכנה בדיוק (opener עם timeout של שנייה, בלי `MultiViewHost`, `openWindow`, `pump` של שתי שניות) ושונות רק בהצהרות | זו מול זו | אוחדו לבדיקה אחת ("…והכשל נרשם ביומן") עם כל ההצהרות של שתיהן — לא אבדה אף הצהרה |

## בדיקות

| | לפני (upstream/dev) | אחרי |
|---|---|---|
| `test/core/windowing/multiview/` (16 קבצים): עברו | 189 | 187 |
| נכשלו | 0 | 0 |
| דולגו | 0 | 0 |

ההפרש הוא בדיוק הבדיקה שהוסרה והבדיקה שאוחדה.

כיסוי (`flutter test --coverage` על אותה תיקייה, לפני ואחרי): 5,776 שורות מכוסות בשני המצבים; שורות שכוסו לפני ולא אחרי: **0**.

`dart analyze` על שלושת הקבצים — נקי. `dart format --set-exit-if-changed` — נקי (הפורמט שינה רק את הבדיקה שאוחדה). ה-diff מול `upstream/dev` נוגע רק בשלושה קבצי `test/`; התגית `issue #5495` נשארת בשם הקבוצה.

בדיקה חוזרת בלתי תלויה (על upstream/dev ‏1b20b6096): אותם מספרים (189 → 187, 0 נכשלו), אותו כיסוי (5,776 שורות, 0 אבדו). המוטציות שבטבלה שוחזרו: בשורה 1 הבדיקה הישנה עוברת והחדשה נכשלת (`Expected: contains 'content'`, `Actual: '{}'`); בשורה 2 הבדיקה המקבילה ("נשמר סשן לאחר כשל כתיבה…") נכשלת; בשורה 3 הסרת רישום `openFailed` ביומן מכשילה את הבדיקה המאוחדת.

<!-- SUITE -->
