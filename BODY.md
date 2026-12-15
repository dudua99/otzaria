## מה השתנה

נבדקו כל הבדיקות בכל קובץ בתיקיית `test/search/` שנקראו בשלמותן (גוף הבדיקה, והשוואה לבדיקות האחיות מאותה יחידת קוד). ב-PR הזה **הוסרו 9 בדיקות כפולות ב-7 קבצים**; שאר הבדיקות באותם קבצים לא שונו. כל הסרה נעשתה אחרי הוכחת מוטציה: שיבוש שורה אחת בקוד הנבדק (בעותק נפרד) — ואחת הבדיקות שנשארו נכשלת. קומיט אחד לכל קובץ.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | eeba1a76e | `hebrew_layout_suggestion_test.dart:53` — "ההצעה לעולם אינה זהה למקור" | `suggestHebrewKeyboardFix` — 3 מופעים ב-lib; משמש את `layout_fix_suggestion_banner.dart` (באנר "האם התכוונת" ושדה ההקלדה) | הבדיקה מוודאת רק `isNot('akuo')` על הקלט `akuo`. בדיקה אחרת בקובץ משווה את אותו קלט לערך המדויק `שלום` — כל טעות שהבדיקה הזו תופסת, תופסת גם היא, והיא חזקה ממנה | `hebrew_layout_suggestion_test.dart:15` — "akuo → שלום" (ועוד ארבע בדיקות בקבוצה) | הוסרה. מוטציה: `return query` במקום `return converted` — 5 בדיקות נשארות נכשלות |
| 2 | f0a72889d | `search_facet_filter_query_sync_test.dart:13` — "השאילתה זמינה ב-state מיד, בלי המתנה לפעולה אסינכרונית" | `UpdateFilterQuery` — 6 מופעים; נשלח מ-`full_text_facet_filtering.dart:88` בכל הקלדה בשדה "איתור ספר" | הלולאה בבדיקה הבאה (`['פ','פס','פסקי הראש','']`) כוללת בדיוק את אותה שאילתה (`פסקי הראש`) עם אותה השהיה של מיקרו-משימה אחת ואותה ציפייה | `search_facet_filter_query_sync_test.dart:25` — "כל אורך שאילתה מפורסם, כולל תו בודד וריקון" | הוסרה; ההערה על המיקרו-משימה הועברה לבדיקה שנשארה. מוטציה: handler אסינכרוני (השהיה 5ms) — הבדיקה שנשארה נכשלת |
| 3 | 949b6d868 | `nikud_search_test.dart:84` — "Complex nikud patterns" | `removeVolwels` (48 מופעים ב-lib; סינון והדגשה בחיפוש, בספרים ובקישורים) ו-`hasNikud` (12 מופעים) | כל הסימנים שבבדיקה (דגש, שווא, חולם, קמץ) כבר נבדקים בבדיקות "hasNikud should detect…" ו-"removeVolwels should remove nikud and cantillation" עם אותן פונקציות ואותו סוג קלט; הבדיקה לא הוסיפה סימן שאינו מכוסה | `nikud_search_test.dart:31` (ו-:13) | הוסרה. מוטציה: דגש (U+05BC) לא מוסר — 3 בדיקות נשארות נכשלות. הבדיקה "Real-world examples from Tanach" **נשארה**: בלעדיה שיבוש תחום הניקוד העליון (U+05C1) לא נתפס |
| 4 | c561e02ec | `book_facet_test.dart:102` — "מנרמל categoryPath בפורמט /a/b ל-topics בפורמט a, b" | `BookFacet.buildFacetPath` — משמש את `indexing_repository.dart` (אינדוקס) ואת `pdf_search_screen.dart` | השם מבטיח נרמול של `categoryPath`, אך הקלט הוא `topics` בלבד (`'תנ"ך, תורה'` + `bookId`). זה אותו קלט ואותה ציפייה של בדיקה בקובץ אחר; נרמול `categoryPath` נבדק בבדיקות הסמוכות (שורות 112, 123, 153) | `book_facet_database_test.dart:230` — "buildFacetPath: כולל bookId כש-bookId זמין" | הוסרה. מוטציה: `topicsToPath` מחליף `', '` ב-`'|'` — 4 בדיקות ב-`book_facet_database_test.dart` נכשלות |
| 5 | 3079d1d45 | `text_painter_direction_test.dart:209` — "tile של קטגוריה מרנדר ללא חריגת TextPainter" | `SearchFacetFiltering` / `NavTreeTile` — `SearchFacetFiltering` נבנה מ-`tantivy_full_text_search.dart`; אין עוד שום `TextPainter` בקוד אריחי העץ (`git grep` מחזיר רק `full_text_settings_widgets.dart` ו-`search_results_layout.dart`) | הבדיקה רק בונה את חלונית הסינון ובודקת שאין חריגה. ההסבר בראש הקובץ (TextPainter בקבצי הסינון) כבר אינו נכון; בנייה של אריחי קטגוריות וספרים עם ספירות מכוסה בבדיקות הסינון | `search_facet_filtering_external_bucket_test.dart:152` ו-`search_dimension_filters_test.dart:159` | הוסרה. מוטציה: `NavTreeTile.build` זורק — 6 בדיקות מקבילות נכשלות |
| 6 | 3079d1d45 | `text_painter_direction_test.dart:292` — "tile של ספר מרנדר ללא חריגת TextPainter" | כנ"ל | כנ"ל (אריח ספר עם ספירה) | כנ"ל | הוסרה (אותה מוטציה) |
| 7 | 3079d1d45 | `text_painter_direction_test.dart:80` — "מרנדר ללא חריגה כשיש שאילתת חיפוש" | `SearchTermsDisplay` — 7 מופעים; סרגל התוצאות והחיפוש החכם. הקוד היחיד עם `TextPainter` הוא `full_text_settings_widgets.dart:481` | אותו רכיב ואותו מסלול מדידה כמו הבדיקה הבאה בקובץ (טקסט ארוך ברוחב 200) והבדיקה שאחריה; שתיהן נכשלות אם `textDirection` נעלם | `text_painter_direction_test.dart:99` — "מרנדר ללא חריגה עם טקסט ארוך שעולה על הרוחב" | הוסרה. מוטציה: הסרת `textDirection` מה-`TextPainter` — שתי הבדיקות שנשארו נכשלות. (בהסרה נמחקו גם ה-imports והמחלקות העזר שלא בשימוש) |
| 8 | 951e675a3 | `index_freshness_warner_test.dart:82` — "ספר טרי אינו מזהיר" | `IndexFreshnessWarner.warnIfContentDrifted` — 5 מופעים; נקרא בפתיחת תוצאת חיפוש (`search_result_opener.dart`, `tantivy_search_results.dart`) | בודקת רק `notifications` ריק אחרי `verifier=true`. אותה ציפייה קיימת בתרחיש "fresh" שמריץ את אותו מסלול עם bloc, שתי קריאות מקבילות, מצב ה-bloc והמטמון | `index_freshness_warner_test.dart:93` — "חיווי ושימור החלפה אחרי אימות חיפוש: fresh" | הוסרה. מוטציה: `if (!matches)` → `if (true)` ב-`warnIfContentDrifted` — 4 בדיקות נשארות נכשלות |
| 9 | fb2ef40a8 | `tantivy_search_results_empty_state_test.dart:264` — "חיפוש שעדיין לא נחשב איטי אינו מציג כפתור עצירה" | `TantivySearchResults` (מצב `isSlowSearch`, 15 מופעים) | אותו מצב (`isLoading: true` בלי `isSlowSearch`) ואותה ציפייה (`find.text('עצור חיפוש')` → `findsNothing`) קיימים בתחילת הבדיקה הקודמת, שגם בודקת שהכפתור מופיע אחרי `markSlow` | `tantivy_search_results_empty_state_test.dart:240` — "חיפוש איטי בלי תוצאות מציע לעצור אותו…" | הוסרה. מוטציה: הצגת הודעת האיטיות תמיד (`child: true`) — הבדיקה שנשארה נכשלת |

## בדיקות

נבדקה התיקייה `test/search/` כולה (כל הקבצים בה, לא רק הנוגעים), על `dev` ועל הענף:

| | עברו | נכשלו | דולגו |
|---|---|---|---|
| dev (בסיס) | 1615 | 0 | 4 |
| הענף | 1606 | 0 | 4 |

ההפרש (9) הוא בדיוק הבדיקות שהוסרו; אין כשלים חדשים.

כיסוי (`--coverage` על התיקייה כולה, השוואת `lcov.info` בין dev לענף): שורות שכוסו ב-dev ולא בענף — 8, כולן ב-`lib/semantic_search/bloc/semantic_search_bloc.dart` (7) ו-`semantic_search_event.dart` (1) — קבצים שאף אחת מהבדיקות שהוסרו לא נוגעת בהם (הפרש תזמון בבדיקות אסינכרוניות; 35 שורות אחרות דווקא כוסו רק בענף). בקבצי lib שהבדיקות שהוסרו נגעו בהם לא אבדה אף שורה.

`dart format --output=none --set-exit-if-changed` על כל הקבצים שנגעו בהם — נקי; `flutter analyze` על `text_painter_direction_test.dart` (שבו הוסרו imports) — ללא הערות. `git diff --stat upstream/dev...HEAD` — רק קבצים תחת `test/search/`; אף אחד אינו ברשימת הקבצים שבשינוי ב-PR פתוחים; אין שינוי בבדיקות עם תג issue.

<!-- SUITE -->
