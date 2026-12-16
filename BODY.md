## מה היה שבור

בחלונית שנפתחת בריחוף או בלחיצה על הערה מוטמעת (למשל ב"חברותא על מנחות") או על סימן של הערה אישית, פס הגלילה ישב צמוד לטקסט ורחוק משולי החלונית. המדווח (macOS) ביקש שהפס יהיה קרוב יותר לשוליים ורחוק יותר מהטקסט.

## הסיבה

`_LinkPreviewPanel` עוטף את התוכן בריווח של 16 פיקסלים מכל צד. התוכן של `InlineBookNotePreviewContent` ושל `PersonalNotesListView` הוא `SingleChildScrollView`, והוא יושב בתוך הריווח הזה. פס הגלילה מצויר בקצה אזור הגלילה, ולכן ישב בתוך הריווח:
- ב-dev (מאז 5e73c1b15, איחוד #4269, הרצועה של `ScrollbarGutter`): האגודל 2 פיקסלים מהטקסט ו-18 פיקסלים משולי החלונית.
- בגרסה של המדווח (0.9.98, `Scrollbar` רגיל): הפס כיסה את קצה הטקסט באותו מקום.

המבנה (ריווח מחוץ לאזור הגלילה) נקבע ב-14de7c08b וב-205dabab8.

## התיקון

אותו דפוס כמו `PanelScrollableContent`: כשהתוכן הוא אזור גלילה אחד, הריווח בצד הפס עובר לתוך אזור הגלילה.
- ל-`LinkPreviewOverlay.showContent` נוסף `contentScrolls`. כשהוא true, החלונית לא מרווחת בצד הפס (הימין הפיזי, כמו `EdgeScrollbarBehavior.right`), ולפס אין רצועה משלו (`reserveGutter: false`).
- התוכן מקבל את הריווח דרך `LinkPreviewOverlay.scrollPaddingOf(context)` ומחיל אותו כ-`padding` של ה-`SingleChildScrollView`. מחוץ לחלונית כזו הערך הוא `EdgeInsets.zero`, ולכן הדיאלוג של `PersonalNotesListView` לא משתנה.
- חמשת המקומות שפותחים הערה מוטמעת או הערות אישיות (`combined_book_screen`, `simple_text_viewer`, `panel_anchor_links`) מעבירים `contentScrolls: true`.

התוצאה: האגודל 2 פיקסלים משולי החלונית, והטקסט נשאר 16 פיקסלים מהשוליים משני הצדדים (6 פיקסלים מהאגודל). גלגלת וגרירה בריווח שבין הפס לטקסט ממשיכות לגלול, כי הריווח נמצא בתוך אזור הגלילה. במובייל אין פס, והפריסה זהה לקודמת. תוכן אחר של `showContent`, חלונית המפרש (`show`) והחלונית שליד פריט בתפריט לא משתנים.

## להחלטת המתחזקים

- גם חלונית המפרש (`LinkPreviewOverlay.show` → `LinkHoverPreviewContent`, 4 שורות) גוללת את גוף הטקסט בתוך אותו ריווח. לא שיניתי אותה כאן: הכותרת והקו המפריד שם נמצאים מחוץ לאזור הגלילה וצריכים את הריווח מהחלונית. אם זו החלונית שהמדווח צילם, היא תטופל בהמשך באותו דפוס. מהדיווח (הערה ב"חברותא על מנחות") נראה שמדובר בחלונית ההערה.

Closes #7500

## בדיקות

- בדיקה חדשה ב-`test/text_book/view/combined_view/combined_book_screen_test.dart` עוברת דרך הקוראים האמיתיים (`CombinedView` ו-`SimpleTextViewer`, ריחוף על הערה מוטמעת ועל הערה אישית, macOS, `EdgeScrollbarBehavior.right`). 4 מקרים, והם בודקים: יש מה לגלול, האגודל 2 פיקסלים משולי החלונית, הטקסט 16 פיקסלים משני הצדדים, והמרווח בין האגודל לטקסט גדול מ-2.
  - על upstream/dev ‏(4a51d40eb): כל 4 המקרים נכשלים.
  - על הענף: כל 4 המקרים עוברים.
- בדיקות קשורות (122 קבצים: כל קובץ בדיקה שמייבא את `link_preview_overlay`, `personal_note_content_view`, `panel_anchor_links`, `simple_text_viewer`, `combined_book_screen` או `edge_scrollbar_behavior`), `flutter test -j 1`, Flutter 3.50.1:
  - ענף: ‏1465 עברו, 0 נכשלו, 0 דולגו.
  - בסיס upstream/dev ‏4a51d40eb (עם קובץ הבדיקה החדש): ‏1461 עברו, 4 נכשלו (רק 4 המקרים החדשים), 0 דולגו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על 6 הקבצים שהשתנו: נקי. `dart tool/ui_lint_cli.dart --check`: תקין, 0 חדשות (בלי הערות allow חדשות).

<!-- SUITE -->

## צילומים מהאפליקציה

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
