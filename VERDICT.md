READY
ענף: refactor/split37 @ dfedccc3c8 (2 commits של העברה בלבד מעל upstream/dev ‏ca66bd5a2, commit לכל קובץ חדש, וכל אחד עובר analyze בפני עצמו). אין PR.
קובץ: lib/widgets/misc/app_popup_menu.dart ‏1545->829. ‏app_menu_items.dart ‏234 (קובץ רגיל, 2 בלוקים), ‏part anchored_app_menu.dart ‏500 (בלוק אחד). פירוט ב-TABLE.tsv.
למה רק זה: אחרי split36, זה הקובץ הארוך ביותר ב-lib שאין עליו PR פתוח (77 PRים, ועוד #8682 שנפתח בזמן העבודה ולא נוגע בו) ואין עליו ענף שלנו שלא מוזג (מאז 27.12). ענף הבסיס הישן fix/maharsha-tosafot-base-8393 נוגע בכל הקבצים, ולא התחשבתי בו.
אין עוד מה לפצל: fluent_icon_resolver.dart נוצר אוטומטית. ‏plugin_webview_host.dart ‏(1087) הוא mixin אחד. ‏adaptive_side_pane.dart ‏(992) הוא ווידג'ט אחד. כל קובץ ארוך מהם נמצא ב-PR פתוח או בענף שלנו (tabs_bloc: ‏7883-v5, ‏alt_toc_sidebar_view: ‏5994, ‏calendar_event_dialog: ‏8669).
baseline: לכל הרשומות של app_popup_menu.dart יש scope בשם ‏_AnchoredSearchMenuContentState.build. לכן תפריט החיפוש נשאר בקובץ הישן, ו-baseline.json לא השתנה.
שינויי שמות: אין. ‏export show בקובץ הישן: buildAppMenuRowContent, ‏buildAppPopupMenuItem, ‏buildAppCustomPopupMenuItem, ‏AppMenuRowEntry, ‏buildAppSubmenuItemStyle, ‏buildAppSubmenuPopupMenuItem. אף קורא לא השתנה. ‏part: ‏anchored_app_menu.dart משתמש ב-_pushAnchoredMenu הפרטי, שמשותף גם לתפריט החיפוש.
ייבוא: הוסר מהקובץ הישן רק הייבוא של app_menu_presentation.dart, כי רק הקוד שעבר השתמש בו. הוא נמצא עכשיו בקובץ החדש.
הוכחה 1, split_check: ‏MISSING code 0, ‏MISSING imports 0. ‏ADDED code 6, וכולם השמות ברשימת ה-export show. עוד 10 שורות import/export/part. ‏NAMES 28->28, ‏gone [] new [].
הוכחה 2: מספר ההפניות ב-lib/test/integration_test/tool זהה: ‏buildAppMenuRowContent 8, ‏buildAppPopupMenuItem 24, ‏buildAppCustomPopupMenuItem 2, ‏AppMenuRowEntry 8, ‏buildAppSubmenuItemStyle 3, ‏buildAppSubmenuPopupMenuItem 6, ‏showAnchoredAppMenu 21, ‏dismissAnchoredAppMenus 3. אף בדיקה לא קוראת את הקובץ כטקסט. ה-docs ו-raw_menu_rule מזכירים רק את app_popup_menu.dart, ו-showAnchoredAppMenu עדיין מיובא משם.
הוכחה 3: ‏flutter analyze על כל הפרויקט נקי, ‏dart format נקי, ‏ui_lint 0 חדשות, ‏baseline.json לא השתנה.
הוכחה 4: ‏CI של ה-fork: הענף 53066170223 ו-dev 53066172750 (‏tmp/split36-dev קודם ב-fast-forward ל-ca66bd5a2, ולא נוצר ענף חדש). שניהם 18/18 success. מקומית, 47 קבצי בדיקה של התפריטים: ‏dev ‏+942 ‏~3, והענף ‏+942 ‏~3.
הוכחה 5: ‏flutter build linux --debug הצליח. האפליקציה עלתה תחת Xvfb ‏(he_IL) ל-70 שניות בלי FLUTTER ERROR. אין ספרייה במכונה.
הוכחה 6: אין ייבוא חדש בנתיב של main.dart. הקבצים החדשים מיובאים רק דרך app_popup_menu.dart, וכל ייבוא שלהם כבר היה בקובץ המקורי.
התנגשויות: merge-tree מול 78 PRים פתוחים ומול 54 ענפי refactor/perf שלנו שלא מוזגו: 0 חדשות. מול dev העדכני 23f98fdfd: נקי.
ענף זמני: tmp/split36-dev (עכשיו = dev ca66bd5a2) עדיין צריך מחיקה ידנית.
