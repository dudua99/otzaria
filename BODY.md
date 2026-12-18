## מה השתנה

סקירה של כל קבצי הבדיקה בתיקייה `test/core/` ובתת-התיקיות שלה (142 קבצים; כל גופי הבדיקות נקראו והושוו לבדיקות האחיות שבודקות את אותו קוד). השינוי נוגע ב-9 קבצי בדיקה בלבד, בלי שום שינוי בקוד היישום (`lib/`):

- **8 בדיקות הוסרו** — כל אחת כפילות של בדיקה אחרת שבודקת את אותו מסלול עם הצהרות שוות או חזקות יותר (לכל הסרה — מוטציה בקוד שהבדיקה המקבילה תופסת).
- **6 בדיקות חוזקו** — הן בדקו רק סוג (`isA`), `isNotNull` או `isTrue`, ולא היו נכשלות כשההתנהגות נשברת (לכל אחת — מוטציה שהגרסה הישנה עוברת עליה והחדשה נכשלת).
- **2 בדיקות אוחדו לאחת** — אותה הכנה בדיוק, וכל ההצהרות של שתיהן נשמרו.

כל קומיט נוגע בקובץ אחד ובסוג שינוי אחד. מספרי השורות בטבלה הם לפי הקבצים ב-`dev`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | e5d668ae1 | `core/windowing/pdf_tab_transfer_test.dart:22` "כרטיסיית PDF ניתנת להעברה בין חלונות" | `RunnerWindowChannel.canTransfer` — 2 קריאות ב-`lib/`, שתיהן בגרירת כרטיסיה בין חלונות (`cross_window_tab_drag.dart:145`, `:358`) | קוראת ל-`canTransfer` על `PdfBookTab` פשוט וטוענת רק `isTrue`; אותה קריאה בדיוק, עם מצב משתמש נוסף, נמצאת בבדיקה שמתחתיה באותו קובץ | `pdf_tab_transfer_test.dart:30` "כרטיסיית PDF עם מצב משתמש שורדת…"; `payload_roundtrip_test.dart:53` "ספר PDF" | הוסרה — כפילות. הוכחה: `canTransfer` מחזיר false לכל `PdfBookTab` — הבדיקה שנשארה נכשלת |
| 2 | 907780fc3 | `core/windowing/pdf_tab_transfer_test.dart:30` "כרטיסיית PDF עם מצב משתמש שורדת את מסלול המטען" | `RunnerWindowChannel.transferRoundTrip` / `PdfBookTab.fromJson` | השם מבטיח שהמפרשים הפעילים והזום שורדים, אבל נבדק רק ש-`canTransfer` מחזיר `true` | `payload_roundtrip_test.dart:53` בודק רק את מספר העמוד | חוזקה: נבדקים עמוד, `activeCommentators` ו-`savedZoom` אחרי הסבב. מוטציה: ב-`PdfBookTab.fromJson` לאפס `savedZoom` ולהשמיט `activeCommentators` — הישנה עוברת, החדשה נכשלת |
| 3 | 4e5274531 | `core/windowing/payload_roundtrip_test.dart:40` "כרטיסיית כלי" | `ToolTab.fromJson` — נקרא בכל שחזור כרטיסיה | נבדק רק `isA<ToolTab>` — גם כרטיסיה ריקה שחזרה עוברת (חלון שנפתח בלי תוכן) | `test/tabs/models/tool_tab_test.dart` בודק `toolId` על JSON ישיר, לא דרך `jsonEncode` | חוזקה: נבדק `toolId`. מוטציה: `ToolTab.fromJson` קובע `toolId` קבוע — הישנה עוברת, החדשה נכשלת |
| 4 | 4e5274531 | `core/windowing/payload_roundtrip_test.dart:79` "מפרשים על ספר PDF" | `PdfCommentatorsTab.fromJson` → `PdfBookTab.fromJson` | נבדק רק `isA<PdfCommentatorsTab>` | אין | חוזקה: נבדקים שם הספר ומספר העמוד של `sourceTab`. מוטציה: `PdfBookTab.fromJson` מתעלם מ-`pageNumber` — הישנה עוברת, החדשה נכשלת |
| 5 | 4e5274531 | `core/windowing/payload_roundtrip_test.dart:84` "טאב מפוצל" | `CombinedTab.fromJson` | נבדק רק `isA<CombinedTab>` — חלונית שהוחלפה או איבדה תוכן לא תיתפס | `pdf_tab_transfer_test.dart` (רק `canTransfer`) | חוזקה: נבדק שהימנית היא הטקסט (אינדקס 12) והשמאלית ה-PDF (עמוד 7). מוטציה: `CombinedTab.fromJson` מחליף ימין ושמאל — הישנה עוברת, החדשה נכשלת |
| 6 | 4e5274531 | `core/windowing/payload_roundtrip_test.dart:91` "ספר טקסט עם תצורת חיפוש מלאה" | `ReadingTabSearchState.fromJson` | הבדיקה נבנתה בשביל מפתחות מספריים שחוזרים מ-JSON כמחרוזות, אבל בודקת רק `isA<TextBookTab>` | `test/tabs/models/reading_snapshot_test.dart:55` — ישירות (`toJson`→`fromJson`) בלי `jsonEncode`, ולכן המפתחות נשארים מספריים | חוזקה: נבדקים `searchText`, `alternativeWords` ו-`spacingValues`. מוטציה: פענוח המילים החלופיות והריווח מחזיר ריק — הישנה עוברת, החדשה נכשלת |
| 7 | c35c16e5a | `core/windowing/mac_edit_menu_test.dart:42` "הפריטים לא מצהירים על מקש" | `buildMacEditMenu` — נקרא ב-`mac_menu_bar.dart:110` (תפריט מק) | בונה את התפריט בברירת המחדל ובודק שאין קיצור באף פריט — בדיוק מה שבודקת הבדיקה המקבילה, שבודקת גם את מספר הפריטים | `mac_edit_menu_shortcuts_test.dart:39` "כשהדגל כבוי (ברירת המחדל) אין מקש באף פריט" | הוסרה — כפילות. הוכחה: `kMacEditMenuShortcutsEnabled = true` — שתי הבדיקות בקובץ המקביל נכשלות |
| 8 | c35c16e5a | `core/windowing/mac_edit_menu_test.dart:52` "באנגלית התפריט מתורגם לפי הקטלוג" | `buildMacEditMenu(language: english)` | `containsAll` של חמש תוויות ו-`isNotEmpty` — חלש יותר מהבדיקה המקבילה שמשווה בדיוק את כל ששת הפריטים ואת הכותרת | `mac_edit_menu_english_labels_test.dart:17` | הוסרה — כפילות. הוכחה: ביטול התרגום (`t` מחזיר עברית) — הבדיקה בקובץ המקביל נכשלת |
| 9 | d4e0b7201 | `core/window_listener_close_test.dart:45` "callback שנכשל אינו מונע מהאחרים לרוץ" | `PreCloseRegistry.runAll` — שני קוראים בייצור: `AppWindowListener._closeWindowScoped` (`lib/core/window_listener.dart:516`) וסגירת חלון תצוגה (`lib/core/windowing/multiview/view_window_close_flow.dart:27`) | הלולאה שנבדקת (כל ה-callbacks רצים גם אם אחד נכשל) היא של `runAll` עצמו; `AppWindowListener` רק עוטף אותו ומחזיר את הכשל. העברת הכשל בלי בליעה נבדקת ב"כשל flush מוחזר לקורא ואינו נבלע" שנשארה בקובץ | `core/pre_close_registry_test.dart:86` "runAll ממשיך לקרוא לכל ה-callbacks גם אם אחד מהם נכשל" | הוסרה — כפילות. הוכחה: `break` אחרי הכשל הראשון ב-`runAll` — הבדיקה המקבילה נכשלת |
| 10 | 44bc20126 | `core/window_listener_secondary_close_test.dart:362` "החלון הראשון שאינו האחרון: הסשן שלו נמחק כמו של כל חלון" | `AppWindowListener.handleWindowClose` → `ViewWindowOpener.beforeMainWindowHides` (`lib/core/window_listener.dart`, סגירת חלון ראשי כשחלונות אחרים פתוחים) | אותו תרחיש (חלון ראשי נסגר כשיש עוד חלון; `closeSelf` נקרא פעם אחת; סשן המשבצת הראשית נמחק) נבדק בבדיקה שאחריה, שמוסיפה הצהרות (הסשן מושהה, ספירת החלונות שנסגרו, שמירה מחדש אחרי הצגה) | `window_listener_secondary_close_test.dart:381` "ריבוי תצוגות: הראשי מוסתר כשחלונות Dart פתוחים, והסשן שלו מושהה" | הוסרה — כפילות. הוכחה: `final int? slot = null;` במקום `isLast ? null : …` ב-`window_listener.dart` — "ריבוי תצוגות…" ו"הצגה מחדש שומרת עותק אחד של סשן הראשי" נכשלות |
| 11 | e3fdb24f0 | `core/windowing/multiview/in_process_tab_drop_order_test.dart:239` "שחרור מקור אחרי העברה משאיר את מצב התוסף ביעד" | `ToolTab.fromJson` / `toTransferJson` (העברת כרטיסיות בין חלונות: `in_process_tab_drop.dart`, `view_window_opener.dart`, `runner_window_channel.dart`) | `expect(json['pluginRestoreState'], isNotNull)` — כל ערך עבר, גם מצב ריק או שגוי, בעוד הערך הידוע הוא `'content'` | `tab_transfer_restore_state_test.dart` (כרטיסיות מפוצלות ודחייה בלבד) | חוזקה: `contains('content')`. מוטציה: ב-`ToolTab.fromJson`, `seed(tab._pluginKey, '{}')` במקום המצב שהתקבל — הישנה עוברת, החדשה נכשלת |
| 12 | 28938f582 | `core/windowing/multiview/closed_windows_restart_test.dart:163` "כשל בשמירת רשימת השחזור אינו מוחק את סשן החלון" | `ViewWindowOpener` — רשימת החלונות שנסגרו (`_recordClose`; השחזור `restoreLastClosedWindow` נקרא מקיצור Ctrl+Shift+T ב-`lib/shortcuts/keyboard_shortcuts.dart:528`) | אותה הכנה (`_FailingClosedStore`, `closeView`) ואותה הצהרה (`load(2).tabsJson` נשאר) כמו תחילת הבדיקה שאחריה, שמוסיפה בדיקת שחזור אחרי פתיחת חלון חדש. התגית `issue #5495` שבשם הקבוצה נשארת | `closed_windows_restart_test.dart:208` "נשמר סשן לאחר כשל כתיבה ופתיחת חלון חדש" | הוסרה — כפילות. הוכחה: מחיקת הסשן בענף הכשל (`await _store.delete(removeSlot)`) — הבדיקה המקבילה נכשלת |
| 13 | fc0c698cf | `core/windowing/multiview/view_window_opener_test.dart:617` ו-`:659` "פריים ראשון שלא הגיע: false, החלון נהרס והסשן נמחק" + "יומן החלונות: פריים ראשון שלא הגיע נרשם, גם אחרי ההריסה" | `ViewWindowOpener.openWindow` — `cross_window_tab_drag.dart`, `toc_open_menu.dart` ועוד; `WindowEventLog` — `app_report_collector.dart` | אותה הכנה בדיוק (opener עם timeout של שנייה, בלי `MultiViewHost`, `openWindow`, `pump` של שתי שניות), שונות רק בהצהרות | זו מול זו | אוחדו לבדיקה אחת ("…והכשל נרשם ביומן") עם כל ההצהרות של שתיהן. הוכחה: הסרת רישום `openFailed` ביומן מכשילה את הבדיקה המאוחדת |
| 14 | f7a3419b1 | `core/info/app_info_cli_test.dart:159` "דוח מלא מכיל את כל ארבעת המקטעים" | `AppInfoReport.toJson` + `InfoTopic.all.sections` — הדוח של חלון המידע ושל פקודת ה-CLI | ה-CLI מקבל כאן `collect` מזויף שבונה את הדוח בעצמו, ו-`AppInfoCli.run` רק מעביר אותו ל-`toJson` — כך שנבדק רק `toJson`; הנושא ללא ארגומנטים כבר נבדק ב-"ללא ארגומנטים — דוח מלא עם ברירות מחדל" (`:40`) | `core/info/app_info_report_test.dart:66` "all מייצר בדיוק את ארבעת המקטעים הקלים" (גם אין `folders` ומספר המפתחות מדויק); `info_topic_test.dart:35` | הוסרה — כפילות. הוכחה: הוצאת `plugins` מ-`InfoTopic.all.sections` — שלוש בדיקות שנשארו נכשלות (`app_info_report_test`, `info_topic_test`, `app_info_dialog_test`) |
| 15 | f7a3419b1 | `core/info/app_info_cli_test.dart:169` "settingsLoaded=false נכנס ל-JSON — דוח ברירות מחדל מסומן" | `AppInfoReport.toJson` (`settingsLoaded`) | אותה בעיה: `collect` מזויף שמקבל `settingsLoaded: false` ומחזיר אותו ל-JSON — שום קוד של ה-CLI לא משתתף | `core/info/app_info_report_test.dart:39` "settingsLoaded=false משתקף ב-JSON" | הוסרה — כפילות. הוכחה: `toJson` שמחזיר תמיד `settingsLoaded=true` — הבדיקה המקבילה נכשלת |

ספירה: 15 שורות — 8 הוסרו, 6 חוזקו, 2 אוחדו לאחת. שאר הבדיקות בתיקייה נשארו כמות שהן.

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

כל `test/core/` (רקורסיבי, 142 קבצים), עם `--coverage`, על `dev` (a30fecf4d) ועל הענף:

| | עברו | דולגו | נכשלו |
|---|---|---|---|
| לפני (`dev`) | 1511 | 10 | 2 |
| אחרי (הענף) | 1502 | 10 | 2 |

ההפרש (9) הוא בדיוק 8 הבדיקות שהוסרו ועוד אחת משתי הבדיקות שאוחדו. שתי הכשלות זהות לפני ואחרי ואינן קשורות לשינוי: `app_paths_test.dart` — "תיקייה מוגנת — המסדים נופלים לאחסון הפנימי עם הנתונים" ו"כל המסדים נופלים יחד לאותה תיקייה" מסתמכות על תיקייה לקריאה בלבד (`chmod`), וההרצה כאן היא כ-root שעוקף את ההרשאה.

כיסוי (`lcov.info` של אותה הרצה): 16,838 שורות ב-`lib/` מכוסות בשני הצדדים; שורות שכוסו ב-`dev` ולא בענף: **0**.

`dart analyze` על 9 הקבצים — נקי. `dart format --output=none --set-exit-if-changed` — נקי. ההפרש מול `dev` כולל רק קבצים תחת `test/`; התגית `issue #5495` (שם הקבוצה ב-`closed_windows_restart_test.dart`) נשארה, ובשורות שהוסרו אין תגיות issue אחרות.

בדיקה חוזרת בלתי תלויה, על הענף ממוזג מקומית עם `dev` עדכני (`1f3cddd86`; המיזוג נקי ולא נדחף):

| | עברו | דולגו | נכשלו |
|---|---|---|---|
| לפני (`dev` ‏`1f3cddd86`) | 1514 | 10 | 2 |
| אחרי (הענף + `dev`) | 1505 | 10 | 2 |

אותו הפרש (9) ואותן שתי הכשלות של `app_paths_test.dart` (הרצה כ-root). כיסוי: 16,869 שורות ב-`lib/` בשני הצדדים, 0 אבדו.

כל המוטציות שבטבלה הורצו מחדש בעותק נפרד של הקוד:
- בהסרות (שורות 1, 7, 8, 9, 10, 12, 14, 15): בכל אחת הבדיקה המקבילה שנשארה נכשלת.
- בחיזוקים (שורות 2–6, 11): הבדיקה הישנה (מ-`dev`) עוברת והחדשה נכשלת. בשורה 4 נכשלת עם המוטציה גם בדיקה ישנה אחרת ("ספר PDF"), אבל הבדיקה "מפרשים על ספר PDF" עצמה עוברת בגרסה הישנה ונכשלת בחדשה.
- באיחוד (שורה 13): הסרת רישום `openFailed` ביומן מכשילה את הבדיקה המאוחדת.

<!-- SUITE -->
