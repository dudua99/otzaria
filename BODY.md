## מה היה חסר
מי שיש לו דיווחים שמורים מכמה סוגים (טעויות בספרים, התוכנה, תוספים) היה צריך לפתוח כל לשונית בחלון "הדיווחים שלך", להרחיב את "ניהול דיווחים שמורים" ולהוריד סקריפט נפרד לכל סוג. זה שלושה קבצים ושלוש הרצות במחשב המחובר.

## הסיבה
`exportOfflineSendScript` נקראה בנפרד מכל אחד משלושת הפאנלים (`app_reports_panel`, `plugin_reports_panel`, `error_reports_panel`). כל שירות בנה סקריפט משלו (`buildOfflineSendScript`) עם יעד ושם קובץ משלו, וכפתור ההורדה ישב בסרגל התור של כל פאנל.

## השינוי (ריפקטור, לפי בקשת palmoni5)
- **סקריפט אחד:** כל שירות מחזיר את הדיווחים השמורים שלו כ-`OfflineReportBatch` (יעד, גופי JSON, מזהים ושדה המזהה) במקום לבנות סקריפט. `buildOfflineReportScript` בונה מכל הסוגים קובץ אחד, `otzaria_send_reports.bat` או `.sh`, ששולח כל דיווח ליעד של הסוג שלו (`/api/reportingerrors`, `/api/app-reports`, `/api/plugin-reports`). סוג בלי דיווחים לא נכנס לסקריפט.
  - הספירה ("שולח דיווח X מתוך Y") והסיכום משותפים לכל הדיווחים.
  - ההמתנה אחרי כל 8 דיווחים חלה על כל הסקריפט: כל היעדים באותו שרת (otzaria.org), שמגביל לפי IP.
  - גופי ה-JSON נשלחים כלשונם, כמו קודם.
- **כפתור אחד:** "הורד לשליחה במחשב מחובר" עבר לכותרת חלון "הדיווחים שלך", ולכן הוא מופיע בכל שלוש הלשוניות. הוא מושבת כשאין דיווחים שמורים. הכפתורים שבסרגל התור של כל פאנל הוסרו, וכך אין כפילות.
  - נשארו: סיסמת מצב סייפר, בחירת היעד (Windows או Linux/macOS), שמירת הקובץ, ו-chmod לקובץ .sh, כמו קודם.
- הקוד ב-lib קטן: 9 קבצים, ‎+131/−154.
- אין הגדרה חדשה.

שינויים קטנים בהתנהגות:
- שם הקובץ אחיד (`otzaria_send_reports`) במקום שלושה שמות.
- תיקיית השמירה האחרונה נזכרת פעם אחת (`reports.export-script`) ולא לכל סוג בנפרד.
- כשכל דיווחי הספרים השמורים פסולים (`digest` חסר), יוצאת ההודעה "אין דיווחים להורדה" במקום סקריפט ריק.

Fixes #7873

## להחלטת המתחזקים
- **התנגשות עם PR #7919** (yeuda-zaksh, תמונות בדיווחי תוספים): ה-PR מוסיף אזהרה בתוך `_exportPluginReportsScript` שבפאנל התוספים, ו-PR זה מוחק את הפונקציה. מי שמתמזג שני צריך להעביר את האזהרה לשורה אחת ב-`exportOfflineSendScript` (`report_panel_widgets.dart`): `if (PluginReportService.imagesBytes(pluginReports) > 0) UiSnack.showWarning(ReportMessages.pluginReportScriptHasImages);`.

## בדיקות
- בדיקה חדשה `test/services/offline_send_all_reports_script_test.dart` (4 בדיקות). הסקריפט רץ באמת מול שרת מקומי, גם ב-bash וגם ב-pwsh 7.4.6: כל אחד משלושת הדיווחים מגיע לנתיב של הסוג שלו, כלשונו, ו"נשלחו בהצלחה: 3". סוג ריק לא נכנס לסקריפט. שם קובץ אחד לכל יעד.
- בדיקת ווידג'ט חדשה ב-`reports_management_dialog_test.dart`: יש כפתור אחד בכותרת, מושבת בלי דיווחים ופעיל בכל שלוש הלשוניות, וגם אחרי הרחבת "ניהול דיווחים שמורים" יש בדיוק כפתור הורדה אחד.
- על dev (90016727e) שתי הבדיקות נכשלות: הקובץ החדש לא מתקמפל (אין `OfflineReportBatch`/`offlineSendBatch`/`batches`), ובדיקת הווידג'ט לא מוצאת כפתור בכותרת. על הענף כולן עוברות (27 עם reports_management_dialog_test).
- הבדיקות הקיימות של הסקריפט עברו ל-API החדש בלי לשנות את מה שהן בודקות: app_report_service, plugin_report_service, direct_error_report_service, link_target_report_script (כולל ריצות bash/pwsh) ו-offline_report_script_payload.
- `flutter test -j 1 test/settings test/services test/app_report test/plugins/services test/reports`:
  - ענף: 4636 עוברות, 10 מדולגות, 5 נכשלות. 1 מהן היא assertion על `$payload.reportId` שהשתנה ל-`$payload.$idField` — תוקן, ו-plugin_report_service_test עובר עכשיו (31/31). 2 הן בדיקות הרשאות כתיבה, שנכשלות גם על dev כי הסביבה רצה כ-root. 2 הן `library_release_network_message_test` בעומס של שתי סוויטות במקביל; בריצה לבד הקובץ עובר על הענף ועל dev (3/3), והוא לא נוגע בקבצים ששונו.
  - dev: 4634 עוברות, 10 מדולגות, 4 נכשלות: 2 הבדיקות החדשות ואותן 2 בדיקות הרשאות.
- `dart analyze` ו-`dart format --set-exit-if-changed` על כל הקבצים ששונו: נקי. הקובץ reports_management_dialog_test לא היה מפורמט על dev, ולכן הפורמט שלו בקומיט נפרד. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
- `git merge-tree` מול 34 ה-PR הפתוחים: התנגשות חדשה רק עם #7919, ראו למעלה.

<!-- SUITE -->

## צילומים מהאפליקציה
אפליקציית Linux האמיתית על Xvfb, ספרייה v41, חלון 1536×864, עם דיווח שמור אחד מכל סוג. "לפני" = dev 90016727e, "אחרי" = הענף 6f3e28850.

לשונית "טעויות בספרים" עם "ניהול דיווחים שמורים" פתוח. למעלה לפני: כפתור ההורדה בסרגל התור, ורק בלשונית הזאת. למטה אחרי: הכפתור בכותרת החלון, ובסרגל נשארו "שלח עכשיו" ו"נקה דיווחים".
![לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/390276e798fd7430b3be48bdc367172e2746dfa2/compare_books.png)

| | לפני | אחרי |
|---|---|---|
| טעויות בספרים | [צילום](https://raw.githubusercontent.com/dudua99/otzaria/390276e798fd7430b3be48bdc367172e2746dfa2/before_2_books_saved_expanded.png) | [צילום](https://raw.githubusercontent.com/dudua99/otzaria/390276e798fd7430b3be48bdc367172e2746dfa2/after_2_books_saved_expanded.png) |
| התוכנה | [צילום](https://raw.githubusercontent.com/dudua99/otzaria/390276e798fd7430b3be48bdc367172e2746dfa2/before_3_app_saved_expanded.png) | [צילום](https://raw.githubusercontent.com/dudua99/otzaria/390276e798fd7430b3be48bdc367172e2746dfa2/after_3_app_saved_expanded.png) |
| תוספים | [צילום](https://raw.githubusercontent.com/dudua99/otzaria/390276e798fd7430b3be48bdc367172e2746dfa2/before_4_plugins_saved_expanded.png) | [צילום](https://raw.githubusercontent.com/dudua99/otzaria/390276e798fd7430b3be48bdc367172e2746dfa2/after_4_plugins_saved_expanded.png) |
| בלי הרחבה | [צילום](https://raw.githubusercontent.com/dudua99/otzaria/390276e798fd7430b3be48bdc367172e2746dfa2/before_1_books_tab.png) | [צילום](https://raw.githubusercontent.com/dudua99/otzaria/390276e798fd7430b3be48bdc367172e2746dfa2/after_1_books_tab.png) |

מה רואים בעץ הווידג'טים בזמן הצילומים:
- אחרי: הכפתור בכותרת בכל 4 המצבים (236×32 ב-(456,77)), ובכל החלון יש כפתור הורדה אחד.
- לפני: 0 כפתורים בכותרת, וכפתור אחד בסרגל, רק כשהכרטיס פתוח.
- 0 שורות FLUTTER ERROR.
