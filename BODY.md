## test/widgets

### מה השתנה
שלושה קבצים, שלוש בדיקות חוזקו (קובץ אחד בכל קומיט). לא הוסרה אף בדיקה. בשתיים מהן — כפתור מפוצל בלי פריטים, ו-Enter בתוצאה האחרונה בחיפוש הקישורים — הקובץ הישן עבר כולו גם כשהקוד היה שבור.

נקראו במלואן כל הבדיקות ב-4 קבצים (‏51 מקרים): `bar_split_button_test`, `commentary/links_search_navigation_test`, `controls/action_button_tooltip_semantics_test`, `text/rtl_selection_shortcuts_test`. כל השאר נשארו כמו שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 0d47a85c7 | `bar_split_button_test.dart:75` «בלי פריטי תפריט החץ מושבת ואינו פותח דבר» | `BarSplitButton` (‏`lib/widgets/controls/bar_split_button.dart:121`, ‏`menuEnabled`) — כפתורים מפוצלים בסרגלי הקורא (`text_book_screen.dart`, `commentators_tab_screen.dart`, `pdf_commentators_tab_screen.dart`, `text_display_bar_button.dart`, `reader_back_button.dart`) | בדקה רק שאין `PopupMenuItem` אחרי לחיצה על החץ — אבל עם רשימת פריטים ריקה אין פריטים גם כשהתפריט נפתח. חץ פעיל שפותח תפריט ריק עובר את הבדיקה. | אין | חוזקה: נבדק שה-`onTap` של החץ הוא `null` ושהחץ לא התהפך אחרי הלחיצה. מוטציה: `menuEnabled` בלי `entries.isNotEmpty` (:124) — הקובץ הישן עובר כולו, החדשה נכשלת. |
| 2 | 6c2f2067f | `links_search_navigation_test.dart:180` «Enter בקישור האחרון נשאר בו» | `LinksListView` — `onSubmitted` של שדה החיפוש (‏`lib/widgets/commentary/links_list_view.dart:638`) → `_goToResult`; רשימת הקישורים בחלונית הצד (`selected_line_links_view.dart`, `pdf_commentary_panel.dart`, `talmud_daf_strategy.dart`) | לחצה Enter חמש פעמים ובדקה רק שהקישורים 0,1,2 פתוחים. אם Enter אחרי האחרון חוזר לראשון, אותם שלושה קישורים פתוחים — והבדיקה עוברת. | «F3 ו-Shift+F3 מנווטים בין התוצאות מתוך השדה (#7440)» (:366) — לא מגיעה לסוף | חוזקה: מונה הניווט נבדק אחרי כל לחיצה — `2,3,3,3,3`. מוטציה: `onSubmitted` מתקדם במעגל (`(_currentResult + 1) % _resultCount`) — הקובץ הישן עובר כולו, החדשה נכשלת. |
| 3 | c27ac09a7 | `rtl_selection_shortcuts_test.dart:321` «SelectableRegion: קיצור מילה מקצר מה-focus ושומר anchor» | `RtlSelectionShortcuts._dispatch` (‏`lib/widgets/text/rtl_selection_shortcuts.dart:390`) — קיצורי בחירה בקורא ובמפרשים (`simple_text_viewer.dart`, `combined_book_screen.dart`, `commentary_list_base.dart`, `commentary_list_items.dart`, `pdf_commentary_panel.dart`, `links_list_view.dart`) | בדקה רק שהבחירה שונה מהטקסט המלא ושהיא מתחילה כמוהו; גם קיצור של תו אחד בלבד עובר. | «קיצור מילה+שמאל/ימין מזיז את הסמן…» (:286, :303) — אותו `_dispatch`, אבל בשדה טקסט ולא ב-`SelectableRegion` | חוזקה: נבדק הערך המדויק אחרי קיצור של מילה (`'אבג דהו '`). מוטציה: `_dispatch` שולח תמיד `ExtendSelectionByCharacterIntent` — הישנה עוברת, החדשה נכשלת (שתי בדיקות שדה הטקסט נכשלות גם הן). |

### בדיקות
- `test/widgets/*_test.dart` + `test/widgets/commentary` + `test/widgets/text` (‏124 קבצים): בסיס (upstream/dev f742cba60) ‏1374 עברו / 0 נכשלו / 0 דולגו = ענף 1374 / 0 / 0 (חיזוק בלבד).
- כיסוי (`--coverage` על אותם קבצים): 18479 שורות מכוסות בבסיס ו-18479 בענף; 0 שורות אבדו.
- כל מוטציה הורצה ב-worktree נפרד של upstream/dev והקוד שוחזר.
- `dart analyze` ו-`dart format --set-exit-if-changed` על שלושת הקבצים — נקיים. רק קבצים תחת `test/` השתנו; אף אחד מ-28 ה-PR הפתוחים לא נוגע בהם.

<!-- SUITE -->
