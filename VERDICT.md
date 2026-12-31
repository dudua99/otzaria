READY
ענף: refactor/split31-b @ a6fbefbb3, על dev ‏aa70ad07f. שלושה קומיטים, וכל אחד מהם מוציא קובץ אחד ועובר analyze בפני עצמו.
מה פוצל: plugin_runtime_dispatcher.dart ירד מ-2247 שורות ל-1340. נוספו שלושה קובצי part, כל אחד עם extension פרטי: event_delivery (485), foreground_lifecycle (364) ו-discard (90). הפירוט ב-TABLE.tsv.
tabs_bloc.dart פוצל, אבל הוצא מהיחידה: PR #8616 (‏#7883) נפתח ב-13:20Z ומשנה אותו (merge-tree: קונפליקט). שלושת הקומיטים שלו שמורים ב-wip/fix-split31b-tabs, ואפשר להחזיר אותם אחרי המיזוג.
לא פוצלו: find_ref_repository.dart (ענף 8237 משנה אותו), fluent_icon_resolver.dart (טבלת נתונים), openpgp.dart (אימות חתימה, נושא אחד).
שינויי שמות: אין. 6 חברים סטטיים פרטיים עברו לתוך ה-extension שמשתמש בהם: _backgroundEventTopics, _isWindowUiEvent, _encodePayload, _maxPendingRedeliveries, _nativeLifecycleTimeout ו-_suspendGrace.
הוכחה 1, ‏split_check (split_check.txt): ‏NAMES 5→5, ‏gone 0. ‏MISSING code 12: אלה 12 השורות שבהן חבר סטטי שנשאר במחלקה מקבל עכשיו את הקידומת PluginRuntimeDispatcher.‏ (‏mainViewId x3, ‏queueKeyFor x2, ‏selectionThrottle x2, ‏_selectionTopic x2, ‏_fullscreenTopic, ‏_maxQueuedOneShots ו-_redeliverWindow). ‏ADDED code: אותן שורות אחרי dart format. השאר part, ‏extension ושורת תיעוד לכל extension.
הוכחה 2: ספרתי את כל 752 המזהים של הקובץ ב-lib, ‏test, ‏integration_test ו-tool, בלי שורות import. רק שני מזהים השתנו: PluginRuntimeDispatcher עלה מ-216 ל-231 (3 כותרות extension ו-12 קידומות), ו-on עלה ב-3 (הכותרות). אין שם ציבורי שזז, ואין @visibleForTesting שזז. שום בדיקה ושום כלי לא קוראים את המקור כטקסט, ו-baseline.json לא מזכיר את הקובץ.
הוכחה 3: ‏flutter analyze על כל הפרויקט נקי, ‏dart format נקי, ‏ui_lint --check: 0 חדשות.
הוכחה 4: הרצתי את Flutter Tests (חמישה shards ו-Windows) ב-Actions של ה-fork. ענף a6fbefbb3: run 52975991784. ‏dev aa70ad07f: run 52972018728. כל ה-jobs ירוקים בשני הצדדים. ספרתי את שורות הבדיקות שעברו (✅ של ‎*_test.dart): 45,279 בכל צד, ואותה קבוצה בדיוק, בלי כישלון בדיקה באף צד. מקומית, test/plugins על הענף: 5,502 עברו, 17 דולגו, 1 נכשלה. הכישלון הוא "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים", והוא נכשל גם על dev: המכונה רצה כ-root.
הוכחה 5: הרצתי את Installed plugin resource scenario (Linux WPE) על a6fbefbb3, ‏run 52975994942. זו האפליקציה האמיתית ב-profile: ‏app.main, התקנת תוספים, טאבי PluginTabPage, ה-dispatcher האמיתי, השהיה וחידוש בהסתרה ובהצגה. x64 ו-arm64 עברו (success). גם Build (Linux) ו-Build (Windows) ב-run 52975991784 עברו.
הוכחה 6: לא נוסף אף import. שלושת הקבצים הם part של אותה ספרייה.
קונפליקטים: הרצתי merge-tree מול 70 ה-PRs הפתוחים. אין קונפליקט חדש. ‏#8616 נוגע רק ב-tabs_bloc, שהוצא מהיחידה.
נמצא בדרך: אין.
