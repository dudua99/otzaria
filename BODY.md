## סבב 2 — כל החלוניות הצפות שגופן גולל

בעקבות השאלה בסקירה ("נכון לא רק להערות בטקסט — אלא גם בלינקר וכו'"): בדקתי כל חלונית צפה, כרטיס ריחוף וחלונית תצוגה מקדימה באפליקציה שמציגה תוכן גולל בתוך ריווח. כל התצוגות המקדימות של טקסט עוברות דרך `LinkPreviewOverlay`, בשלוש כניסות: `showContent`, `show` ו-`showBesideMenuItem`. בסבב 1 תוקנה רק הראשונה. עכשיו גם השתיים האחרות מתוקנות.

| חלונית | קובץ:שורה | גוללת? | לפני: אגודל↔שולי החלונית / טקסט↔שוליים | אחרי | מכוסה |
|---|---|---|---|---|---|
| הערה מוטמעת (`showContent` → `InlineBookNotePreviewContent`) | `combined_book_screen.dart:766`, `simple_text_viewer.dart:940`, `panel_anchor_links.dart:238` | כן (עד 220) | 18 / 28 | 2 / 16 | סבב 1 |
| הערות אישיות (`showContent` → `PersonalNotesListView`) | `combined_book_screen.dart:793`, `simple_text_viewer.dart:967` | כן (עד 220) | 18 / 28 | 2 / 16 | סבב 1 |
| מפרש / קישור בריחוף על עוגן (`show` → `LinkHoverPreviewContent`, 4 שורות) | `combined_book_screen.dart:653`, `simple_text_viewer.dart:841`, `simple_text_viewer.dart:992`, `commentary_list_items.dart:606`, `panel_anchor_links.dart:173` | כן | 18 / 28 | 2 / 16 | סבב 2 |
| קישור בתת-תפריט "קישורים" בתפריט ההקשר, בטקסט וב-PDF (`showBesideMenuItem` ← `buildLinkContextMenuEntry`) | `app_context_menu.dart:220`, `link_context_menu_entry.dart:76`; נבנה ב-`reader_menu_entries.dart:310`, `target_line_links_service.dart:415`, `sibling_commentaries_menu.dart:109`, `:256` (גם תפריטי ה-PDF דרך `pdf_context_menu_builders.dart`, `pdf_commentary_panel.dart`) | כן (עד 360) | 14 / 24 | 2 / 12 | סבב 2 |
| קטעי מפרש בריחוף על שמו בתפריט המפרשים (`showBesideMenuItem` → `CommentatorLinksPreview`, קטע אחד או כמה) | `commentators_menu.dart:108`, `commentator_links_preview.dart` | כן (עד 360) | 14 / 24 | 2 / 12 | סבב 2 |

נבדקו ואינם רלוונטיים: רשימת ההשלמה של כתובת המייל בדיווח שגיאה (`error_report_sender_email_dialog.dart:214`) — הרשימה בלי ריווח חיצוני, הפס כבר בשוליים; תווית היעד של פס הגלילה (`scrollbar_target_label.dart:46`), הודעות `UiSnack` (`ui_snack.dart:273`), שכבת הסיור (`main_window_screen.dart:2680`) ואנימציית "שמור וזכור" — אין בהן אזור גלילה. המילון הארמי והמילון הקסום נפתחים ככלי או כדיאלוג, לא כחלונית צפה. תפריטי ההקשר עצמם (`app_popup_menu.dart`) בלי ריווח צד סביב הרשימה.

### מה השתנה בסבב 2
- `show` ו-`showBesideMenuItem` משתמשים באותו `contentScrolls` של סבב 1: החלונית לא מרווחת בצד הפס, ולפס אין רצועה משלו.
- `LinkHoverPreviewContent` מחיל את הריווח לפי `LinkPreviewOverlay.scrollPaddingOf`. בתוך אזורי הגלילה הוא מחיל אותו כ-`padding` (בגוף, ובכותרת ארוכה שגוללת בחלונית שבתפריט). את הכותרת, הקו שמתחתיה, ההודעות "שגיאה בטעינת התוכן" ו"אין תוכן זמין" ומחוון הטעינה הוא מרווח מבחוץ. כך הם נשארים מיושרים עם הטקסט, ומחוון הטעינה נשאר במרכז החלונית.
- ב-`CommentatorLinksPreview` עם כמה קטעים, הפס של הרשימה החיצונית בשוליים. כל קטע מתיישר בעצמו, וגם הלחצן "הצג עוד".
- התוצאה: האגודל 2 פיקסלים משולי החלונית. הטקסט, הכותרת והקו 16 פיקסלים מהשוליים בריחוף ו-12 בחלונית שליד התפריט, כמו קודם. בחלונית שליד התפריט נשארים 2 פיקסלים בין האגודל לטקסט (`scrollbarContentGap`, כמו בכל רשימה באפליקציה), כי הריווח שלה 12 ולא 16. במובייל אין פס, והפריסה זהה לקודמת. אין הגדרה חדשה.

### בדיקות סבב 2
- בדיקה חדשה `test/widgets/misc/link_preview_scrollbar_edge_test.dart`, macOS, `EdgeScrollbarBehavior.right`, 4 מקרים:
  - `show` (ריחוף), `showBesideMenuItem` עם קישור אחד, ו-`showBesideMenuItem` עם כמה קטעי מפרש. נבדק מעץ ה-render: האגודל 2 פיקסלים משולי החלונית, כל גוף טקסט והקו שמתחת לכותרת באותו ריווח משני הצדדים, והאגודל לא נוגע בטקסט. על ראש ה-PR הקודם 53a49fd6b שלושתם נכשלים (האגודל 18, 14 ו-14 פיקסלים מהשוליים). על הענף שלושתם עוברים.
  - מחוון הטעינה במרכז החלונית. הבדיקה הזאת עוברת על 53a49fd6b, ושומרת שהמחוון לא זז: בלי הריווח החיצוני הוא זז 8 פיקסלים ימינה (498 במקום 490).
- בדיקות קשורות, 123 קבצים: כל קובץ בדיקה שמייבא את `link_preview_overlay`, `link_context_menu_entry`, `commentator_links_preview`, `app_context_menu`, `combined_book_screen`, `simple_text_viewer`, `commentary_list_items` או `panel_anchor_links`. הרצה: `flutter test -j 2`, Flutter 3.50.1.
  - ענף 7d4f52a29: ‏1404 עברו, 0 נכשלו, 0 דולגו.
  - בסיס 53a49fd6b (עם קובץ הבדיקה החדש): ‏1401 עברו, 3 נכשלו (רק 3 המקרים של הפס), 0 דולגו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על 4 הקבצים שהשתנו: נקי. `dart tool/ui_lint_cli.dart`: 0 חדשות.
- `git merge-tree` מול upstream/dev נקי, ומול 67 ה-PR הפתוחים אין קונפליקט חדש.

### צילומים מהאפליקציה — סבב 2

האפליקציה האמיתית ב-Linux ‏(Xvfb, חלון 1920x1080, DPR 1, ממשק בעברית, ערכה בהירה), ספרייה v41. הספר "ברכות", שורה 30.
לפני = ראש ה-PR הקודם 53a49fd6b. אחרי = e350cacc6.
- **ריחוף על עוגן:** תצוגת הקישור "שו"ת מהרי"ק, קעא, א" (7,332 תווים). החלונית נפתחה באותה קריאה ל-`LinkPreviewOverlay.show` שהקורא מבצע בריחוף על עוגן.
- **תפריט הקשר:** לחיצה ימנית אמיתית בטקסט, ריחוף על "קישורים", וריחוף על הקישור "פרישה, אורח חיים, סימן רלה, סעיף קטן ה". זה אותו פריט שמשמש בתפריטי ה-PDF.

בשני המצבים העכבר עומד על הפס, כדי שיישאר גלוי.

| | ריחוף על עוגן (render / פיקסלים) | לצד פריט בתפריט (render / פיקסלים) |
|---|---|---|
| לפני | האגודל 18 פיקסלים מהשוליים, הטקסט 28 / עמודות 1097–1103, הקצה ב-1122 | האגודל 14 פיקסלים מהשוליים, הטקסט 24 / עמודות 386–392, הקצה ב-407 |
| אחרי | האגודל 2 פיקסלים מהשוליים, הטקסט 16 (6 מהאגודל), הקו 16 / עמודות 1113–1119 | האגודל 2 פיקסלים מהשוליים, הטקסט 12, הקו 12 / עמודות 398–404 |

ריחוף על עוגן, לפני (משמאל) ואחרי (מימין):

![ריחוף](https://raw.githubusercontent.com/dudua99/otzaria/60c8e1c755377a54ebd29875e93b87438f3d8be8/compare_link_hover.png)

לצד פריט בתפריט ההקשר, לפני (משמאל) ואחרי (מימין):

![תפריט](https://raw.githubusercontent.com/dudua99/otzaria/60c8e1c755377a54ebd29875e93b87438f3d8be8/compare_menu_link.png)

<details><summary>חלון מלא</summary>

ריחוף, לפני:
![לפני](https://raw.githubusercontent.com/dudua99/otzaria/60c8e1c755377a54ebd29875e93b87438f3d8be8/before_link_hover.png)

ריחוף, אחרי:
![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/60c8e1c755377a54ebd29875e93b87438f3d8be8/after_link_hover.png)

תפריט, לפני:
![לפני](https://raw.githubusercontent.com/dudua99/otzaria/60c8e1c755377a54ebd29875e93b87438f3d8be8/before_menu_link.png)

תפריט, אחרי:
![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/60c8e1c755377a54ebd29875e93b87438f3d8be8/after_menu_link.png)

</details>

---

## סבב 1

### מה היה שבור

בחלונית שנפתחת בריחוף או בלחיצה על הערה מוטמעת (למשל ב"חברותא על מנחות") או על סימן של הערה אישית, פס הגלילה ישב צמוד לטקסט ורחוק משולי החלונית. המדווח (macOS) ביקש שהפס יהיה קרוב יותר לשוליים ורחוק יותר מהטקסט.

### הסיבה

`_LinkPreviewPanel` עוטף את התוכן בריווח של 16 פיקסלים מכל צד. התוכן של `InlineBookNotePreviewContent` ושל `PersonalNotesListView` הוא `SingleChildScrollView`, והוא יושב בתוך הריווח הזה. פס הגלילה מצויר בקצה אזור הגלילה, ולכן ישב בתוך הריווח:
- ב-dev (מאז 5e73c1b15, איחוד #4269, הרצועה של `ScrollbarGutter`): האגודל 2 פיקסלים מהטקסט ו-18 פיקסלים משולי החלונית.
- בגרסה של המדווח (0.9.98, `Scrollbar` רגיל): הפס כיסה את קצה הטקסט באותו מקום.

המבנה (ריווח מחוץ לאזור הגלילה) נקבע ב-14de7c08b וב-205dabab8.

### התיקון

אותו דפוס כמו `PanelScrollableContent`: כשהתוכן הוא אזור גלילה אחד, הריווח בצד הפס עובר לתוך אזור הגלילה.
- ל-`LinkPreviewOverlay.showContent` נוסף `contentScrolls`. כשהוא true, החלונית לא מרווחת בצד הפס (הימין הפיזי, כמו `EdgeScrollbarBehavior.right`), ולפס אין רצועה משלו (`reserveGutter: false`).
- התוכן מקבל את הריווח דרך `LinkPreviewOverlay.scrollPaddingOf(context)` ומחיל אותו כ-`padding` של ה-`SingleChildScrollView`. מחוץ לחלונית כזו הערך הוא `EdgeInsets.zero`, ולכן הדיאלוג של `PersonalNotesListView` לא משתנה.
- חמשת המקומות שפותחים הערה מוטמעת או הערות אישיות (`combined_book_screen`, `simple_text_viewer`, `panel_anchor_links`) מעבירים `contentScrolls: true`.

התוצאה: האגודל 2 פיקסלים משולי החלונית, והטקסט נשאר 16 פיקסלים מהשוליים משני הצדדים (6 פיקסלים מהאגודל). גלגלת וגרירה בריווח שבין הפס לטקסט ממשיכות לגלול, כי הריווח נמצא בתוך אזור הגלילה. במובייל אין פס, והפריסה זהה לקודמת. תוכן אחר של `showContent` לא משתנה. (חלונית המפרש `show` והחלונית שליד פריט בתפריט — בסבב 2 למעלה.)

Closes #7500

### בדיקות (סבב 1)

- בדיקה חדשה ב-`test/text_book/view/combined_view/combined_book_screen_test.dart` עוברת דרך הקוראים האמיתיים (`CombinedView` ו-`SimpleTextViewer`, ריחוף על הערה מוטמעת ועל הערה אישית, macOS, `EdgeScrollbarBehavior.right`). 4 מקרים, והם בודקים: יש מה לגלול, האגודל 2 פיקסלים משולי החלונית, הטקסט 16 פיקסלים משני הצדדים, והמרווח בין האגודל לטקסט גדול מ-2.
  - על upstream/dev ‏(4a51d40eb): כל 4 המקרים נכשלים.
  - על הענף: כל 4 המקרים עוברים.
- בדיקות קשורות (122 קבצים: כל קובץ בדיקה שמייבא את `link_preview_overlay`, `personal_note_content_view`, `panel_anchor_links`, `simple_text_viewer`, `combined_book_screen` או `edge_scrollbar_behavior`), `flutter test -j 1`, Flutter 3.50.1:
  - ענף: ‏1465 עברו, 0 נכשלו, 0 דולגו.
  - בסיס upstream/dev ‏4a51d40eb (עם קובץ הבדיקה החדש): ‏1461 עברו, 4 נכשלו (רק 4 המקרים החדשים), 0 דולגו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על 6 הקבצים שהשתנו: נקי. `dart tool/ui_lint_cli.dart --check`: תקין, 0 חדשות (בלי הערות allow חדשות).

<!-- SUITE -->

### צילומים מהאפליקציה (סבב 1)

האפליקציה האמיתית ב-Linux ‏(Xvfb, חלון 1920x1080, DPR 1, ממשק בעברית), ספרייה v41. הספר "חברותא על מנחות", שורה 4220. ריחוף אמיתי של העכבר על סימן ההערה "(2)" פותח את חלונית ההערה. ההערה ארוכה (אפשר לגלול 1,300 פיקסלים בערך). גללתי מעט בגלגלת, והעכבר עומד על הפס כדי שיישאר גלוי.
לפני = upstream/dev ‏7ebeda0f2. אחרי = שני הקומיטים של הענף (16eca6a1f, 53a49fd6b) על אותו dev.

| | מהעץ (render) | בפיקסלים של הצילום |
|---|---|---|
| לפני | האגודל 18 פיקסלים משולי החלונית ו-2 פיקסלים מהטקסט | האגודל בעמודות 402–409, שולי החלונית ב-427 |
| אחרי | האגודל 2 פיקסלים משולי החלונית ו-6 פיקסלים מהטקסט; הטקסט 16 פיקסלים מהשוליים משני הצדדים | האגודל בעמודות 418–425 |

קצה החלונית, לפני (משמאל) ואחרי (מימין):

![השוואה](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7500-real2/compare_popup_edge.png)

<details><summary>חלון מלא</summary>

לפני:
![לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7500-real2/before_note_popup.png)

אחרי:
![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7500-real2/after_note_popup.png)

</details>
