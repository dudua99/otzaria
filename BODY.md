## מה היה שבור
בהודעות הקופצות של התוכנה (UiSnack) לא היה כלל פיסוק אחיד: יש הודעות שמסתיימות בנקודה ("הטיוטה נשמרה. היא תיפתח שוב…") ויש שלא ("הטקסט המעוצב הועתק ללוח"). לפי ספירה בקוד, מתוך 495 הודעות של משפט אחד 431 בלי נקודה, ומתוך 102 הודעות של כמה משפטים 81 מסתיימות בנקודה (#7148).

Bshlomecha החליט (14.12): "משפט מורכב שיש בו פסיקים וסימני פיסוק אחרים — משונה אם לא ייסגר בנקודה … וא"כ אין ברירה, אלא שכל המשפטים יהיו מסתיימים בנקודה". כדוגמה הוא הזכיר את חלוניות הרחיפה של אפשרויות החיפוש: בחלקן יש נקודה בסוף ובחלקן אין.

## הסיבה
אין commit אחד שגרם לזה. פשוט לא היה כלל: כל מחרוזת נכתבה בנפרד, וכל `UiSnack.show*` הציג את הטקסט כמו שקיבל.

## התיקון
1. **כלל אחד במקום אחד (`lib/core/ui_snack.dart`).** `UiSnack._showOverlay`, שכל נתיבי ההודעה עוברים דרכו, מעביר את הטקסט דרך `UiSnack.withFinalPeriod`. אם התו הנראה האחרון אינו סימן סיום (`. ! ? … : ;` וגם המקבילים ברוחב מלא), נוספת נקודה. מירכאה או סוגר שבאים אחרי סימן סיום נחשבים כסיום (`(הסבר מלא.)` לא משתנה). אחרי מירכאה או סוגר בלי סימן סיום לפניהם, הנקודה נוספת אחריהם. הודעה שמסתיימת ב-"..." / "…" (הודעות התקדמות) לא משתנה, וגם הודעה ריקה. הודעה שמסתיימת בקישור או בנתיב קובץ (המילה האחרונה מכילה `/` או `\`, למשל "קישור חיצוני: https://…" או "הקובץ יוצא אל C:\…\export.json") לא מקבלת נקודה, כי נקודה צמודה נראית כחלק מהקישור או מהנתיב. רווח בסוף נחתך לפני הנקודה. הכלל זהה בעברית ובאנגלית, כי הוא חל על הטקסט אחרי התרגום.
   - נתיבים שנבדקו: `show`, `showError`, `showSuccess`, `showWarning`, `showWithAction`, `showQuick`, `showChecking`. כולם קוראים ל-`_showOverlay`, כך שאף נתיב לא עוקף את הכלל.
   - **הודעות תוספים** (`UiSnackPresenter` וגשר התוספים `ui.showMessage/showError`) עוברות באותו כלל, לפי ההמלצה: התוסף לא צריך לדעת על הכלל, והמשתמש רואה פיסוק אחיד. בהודעה עם ייחוס ("… · מאת <תוסף>") הנקודה מגיעה בסוף, אחרי שם התוסף.
   - **למה לא לתקן כל מחרוזת:** מדובר בכ-430 מחרוזות בעשרות קבצים, ותיקון כזה היה מתנגש בעשרות PRs פתוחים. בנוסף, הודעות חדשות היו חוזרות לבלי נקודה. הכלל המרכזי מכסה גם הודעות עתידיות וגם הודעות של תוספים.
   - גם ההכרזה לקורא מסך (`SemanticsService.sendAnnouncement`) מקבלת את הנוסח עם הנקודה.
2. **חלוניות הרחיפה של אפשרויות החיפוש.** בחלון החיפוש, ההסבר של "שמור על סדר המילים", ההסברים לאפשרויות המילה וההסברים לארבעת מצבי החיפוש (מדויק / מתקדם / מקורב / חכם) כבר מסתיימים בנקודה ב-dev. לעומתם, שלושה חסרו נקודה, והם קיבלו אותה:
   - "חלופות שמורות": "החיפוש יורחב במילים החילופיות שנשמרו עבור מילות השאילתה." / "הפעל כדי להרחיב את החיפוש במילים החילופיות שנשמרו."
   - "זהה לכל המילים": "ההגדרות חלות על כל המילים בשאילתה ולא משתנות בעת שינוי המילים." / "ההגדרות נשמרות לכל מילה בנפרד."
   - אייקון "מילה שלמה" (חיפוש בספר / PDF): "מחפש מילים שלמות בלבד." וכן שתי השורות של "מחפש גם חלק ממילה…".
   - הקטלוג האנגלי עודכן דרך `dart run tool/generate_settings_l10n.dart`.
   - **הערה:** לא הצלחתי לקרוא כאן את התגובות ב-issue, ולכן קבעתי לבד אילו ארבע אפשרויות Bshlomecha התכוון אליהן. אם הוא התכוון לחלוניות אחרות, זה תיקון של מחרוזות בלבד.
   - לא החלתי כלל כללי על כל החלוניות, כי תוויות כמו "סגור" או "חיפוש" אינן משפטים. משפחות נוספות של חלוניות-משפט שראיתי בלי אחידות, ולא שיניתי: "הסתר/הצג הערות אישיות בתוצאות" (תוצאות החיפוש), "הסתר/הצג תצוגה מקדימה", ההסבר של "טווח קרבה: … · התאמת מילים: …".

אין הגדרה חדשה.

## בדיקות
- חדש: `test/core/ui_snack_final_period_test.dart` (9 בדיקות). בדיקות יחידה ל-`withFinalPeriod`: עברית, אנגלית, הודעה שכבר מסתיימת בסימן פיסוק, מירכאה/סוגר, שלוש נקודות, רווח בסוף, הודעה ריקה, כמה שורות, קישור או נתיב בסוף. בדיקות widget: כל שבעת נתיבי UiSnack מציגים את ההודעה עם נקודה, וכך גם הודעת תוסף דרך `UiSnackPresenter`. על dev הקובץ לא עובר קומפילציה (`Member not found: 'UiSnack.withFinalPeriod'`).
- בדיקות שהשוו את טקסט ההודעה המדויק בלי נקודה ועודכנו לנוסח עם הנקודה (רק הציפייה, לא ההתנהגות): `test/core/share/shared_selection_guard_test.dart`, `test/core/ui_snack_action_window_test.dart`, `test/core/ui_snack_ownership_test.dart`, `test/core/ui_snack_tap_test.dart`, `test/core/windowing/app_window_keys_test.dart`, `test/core/windowing/window_local_ui_state_test.dart`, `test/design_system/contracts/accessibility_contract_test.dart`, `test/library/view/hebrew_book_download_test.dart`, `test/navigation/move_selected_tabs_to_workspace_test.dart`, `test/pdf_book/pdf_copy_shortcuts_native_test.dart`, `test/personal_notes/personal_notes_manager_loading_test.dart`, `test/personal_notes/widgets/personal_note_editor_size_cap_test.dart`, `test/personal_notes/widgets/personal_note_view_dialog_test.dart`, `test/personal_notes/widgets/personal_notes_draft_navigation_test.dart`, `test/personal_notes/widgets/personal_notes_open_note_link_test.dart`, `test/personal_notes/widgets/personal_notes_sidebar_mutation_confirmation_test.dart`, `test/plugins/bridge/plugin_bridge_reader_tabs_api_test.dart`, `test/plugins/bridge/plugin_bridge_ui_message_tap_test.dart`, `test/plugins/declarative/declarative_local_service_notifications_test.dart`, `test/printing/printing_screen_mobile_export_test.dart`, `test/printing/printing_screen_print_progress_test.dart`, `test/semantic_search/semantic_search_dialog_test.dart`, `test/settings/panels/hidden_books_panel_test.dart`, `test/shortcuts/reader_arrow_shortcuts_test.dart`, `test/shortcuts/shortcut_dropdown_conflict_test.dart`, `test/text_book/view/selection/selected_text_drag_protection_test.dart`, `test/text_book/view/text_book_screen_user_book_reload_test.dart`. בנוסף `test/pdf_book/pdf_search_whole_word_reload_test.dart` (טקסט החלונית של "מילה שלמה").
- כל חבילת הבדיקות (2,842 קבצים, `flutter test`, Linux, Flutter 3.50.1) הורצה על הענף. רק 14 קבצים נכשלים, ב-24 בדיקות, וכולם נכשלים באותו מספר גם על base (upstream/dev aa2dcb38d). אלה בעיות סביבה: הרשאות root, רשת וחתימות. 29 הקבצים שהשתנו בענף (`flutter test -j 1`): על הענף 381 עוברות ו-0 נכשלות. על base, 28 הקבצים עם הציפיות הישנות: 372 עוברות. ההפרש הוא 9 הבדיקות החדשות.
- `flutter analyze` (כל הפרויקט): No issues found. `dart format --set-exit-if-changed` על הקבצים ששונו: נקי. `dart tool/ui_lint_cli.dart`: 86 ממצאים לפני ואחרי, בלי ממצא חדש.
- התנגשויות: נבדקו 58 PRs פתוחים (14.12) עם `git merge-tree`. רק #7020 (שלנו, תוויות לשונית "כתב") מתנגש בשורה סמוכה בקובץ המחולל `settings_catalogs.g.dart`. הפתרון: להריץ מחדש את `tool/generate_settings_l10n.dart` אחרי המיזוג.

<!-- SUITE -->

## צילומים מהאפליקציה
צילומים מהאפליקציה האמיתית: בנייה ל-Linux על Xvfb (1280x800, DPR 1, ממשק בעברית) עם ספריית v41 ואינדקס v41. מימין לפני (upstream/dev aa2dcb38d), משמאל אחרי (34751d7d3).

**הודעה קופצת אחרי העתקת טקסט מעוצב** (`CopyUtils.copyStyledToClipboard`, אותו נתיב כמו בתפריט ההעתקה): "הטקסט המעוצב הועתק ללוח" → "הטקסט המעוצב הועתק ללוח."
![הודעה קופצת לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7148p-real/compare_snack_copy.png)

**חלון החיפוש, מצב מתקדם: חלונית הרחיפה של "חלופות שמורות"**
![חלופות שמורות לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7148p-real/compare_tip_saved_alternatives.png)

**חלונית הרחיפה של "זהה לכל המילים"**
![זהה לכל המילים לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7148p-real/compare_tip_same_for_all.png)

(בכל צילום יש בלוג הבדיקה עדות לטקסט המוצג: לפני `[הטקסט המעוצב הועתק ללוח]`, אחרי `[הטקסט המעוצב הועתק ללוח.]`, ובדומה לחלוניות.)

Closes #7148
