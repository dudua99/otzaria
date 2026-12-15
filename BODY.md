## מה השתנה

נבדקו כל הבדיקות בכל קובץ בתיקיית `test/search/` שנקראו בשלמותן (גוף הבדיקה, והשוואה לבדיקות האחיות מאותה יחידת קוד). ב-PR הזה **חוזקו 13 בדיקות חלשות, הוחלפה בדיקה אחת שהייתה עותק של אחרת (בדיקה אמיתית חדשה במקומה), הוסרה בדיקת כפילות אחת, ואוחדו 7 בדיקות שחזרו על עצמן לשתי טבלאות** — ב-12 קבצים. קומיט נפרד לכל קובץ וסוג שינוי.

כל חיזוק הוכח במוטציה: שיבוש שורה אחת בקוד הנבדק (בעותק נפרד) — **הבדיקה הישנה ממשיכה לעבור, והחדשה נכשלת**. הסרת הכפילות הוכחה במוטציה שגם בלעדיה אחת הבדיקות הנשארות נכשלת. באיחודים נשמר כל זוג קלט/ציפייה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא חלשה / מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 329278934 | `facet_filter_banner_test.dart:67` — "הטווח הוא כל הספרייה (סינון זמני בעץ בלבד) → אין באנר" | `shouldShowFacetFilterBanner` — 5 מופעים; מחליט על באנר "מסונן לפי קטגוריה" ב-`tantivy_full_text_search.dart` | עותק מדויק של הבדיקה בשורה 16 (`['/']` עם שאילתה). הפרמטר `currentFacets` שהשם מזכיר כבר לא קיים בפונקציה. בינתיים, הטיפול ב-facets ממדיים (תקופה/מחבר/ספרי יסוד — אינם הגבלת קטגוריה) לא נבדק בשום בדיקה | `facet_filter_banner_test.dart:16` | הוחלפה בבדיקה על facets ממדיים. מוטציה: הסרת `isDimensionFacet` מהפונקציה — הבדיקה החדשה נכשלת, כל הישנות עוברות |
| 2 | d45c27602 | `fuzzy_distance_range_test.dart:41` — "מעבר למקורב עם מרווח גדול מ-2 מצמצם אותו לטווח שהמנוע מכבד" | `SetSearchModeWithoutSearch` / `_resolveDistanceForModeChange` ב-`search_bloc.dart`; `kMaxFuzzyDistance` — 13 מופעים ב-8 קבצים | `lessThanOrEqualTo(2)` — עובר גם אם החיתוך היה ל-1 או ל-0; הערך המדויק הוא `kMaxFuzzyDistance` | `search_bloc_facet_counts_test.dart:146` (אותו חיתוך דרך `SetSearchMode`) | חוזקה ל-`kMaxFuzzyDistance`. מוטציה: `clamp(0, 1)` — הישנה עוברת, החדשה נכשלת |
| 3 | d37eca924 | `typing_layout_fix_suggestion_test.dart:127` — "בלי הצעה — Tab אינו נבלע ע"י הבאנר" | `TypingLayoutFixSuggestion._handleFieldKey` — 4 מופעים של הרכיב (`enhanced_search_field.dart`, `find_ref_dialog.dart`, `library_browser.dart`) | הבדיקה בדקה רק שאין באנר — אבל בלי הצעה בכלל אין באנר, גם אם ה-handler בולע Tab. מה שהשם מבטיח (Tab עובר כרגיל) לא נבדק | אין | חוזקה: נוסף שדה אחריו והבדיקה מוודאת שהפוקוס עובר אליו. מוטציה: הסרת התנאי `suggestHebrewKeyboardFix(...) != null` מה-handler — הישנה עוברת, החדשה נכשלת |
| 4 | c3369cdf6 | `tantivy_search_results_test.dart:436` — "כפתור העתקה מוצג בכרטיסי תוצאות" | כפתור ההעתקה (`CopyFeedbackBuilder` — 12 מופעים; בכרטיס תוצאה ב-`tantivy_search_results.dart`) | רק `findsWidgets` על אייקון ההעתקה. שתי הבדיקות שאחריה לוחצות על `copyButtons.at(...)` ובודקות את הטקסט שנכתב ללוח — הן דורשות שהאייקון יופיע ומוכיחות זאת חזק יותר | `tantivy_search_results_test.dart:448` ו-`:474` | הוסרה. מוטציה: אייקון ההעתקה הוחלף — 8 בדיקות נשארות נכשלות |
| 5 | aa714581f | `tantivy_search_results_test.dart:474` — "כפתור העתקה מסיר תגיות HTML מהטקסט" | `formatSearchResultText` ב-`search_result_copy.dart` — 3 מופעים; העתקת תוצאה | `isNot(contains('<font'))` עובר גם כשנשאר `</font>` בטקסט המועתק; הערך המדויק ידוע (`טקסט עם HTML`) | אין | חוזקה לערך מדויק. מוטציה: הסרת פתיחת `<font>` בלבד — הישנה עוברת, החדשה נכשלת |
| 6 | 567e00163 | `tantivy_search_results_test.dart:252` — "כשמדור חיצוני פעיל, כל כרטיס נושא תגית "אוצריא"" | תגית המקור בכרטיס (`tantivy_search_results.dart` ~1930) | `findsWidgets` — עובר גם אם רק כרטיס אחד נושא תגית, בניגוד לשם | אין | חוזקה: מספר התגיות שווה למספר הכרטיסים. מוטציה: תגית רק לכרטיס הראשון — הישנה עוברת, החדשה נכשלת |
| 7 | 567e00163 | `tantivy_search_results_test.dart:970` — "כאשר replaceHolyNames פעיל, הטקסט המועתק כולל החלפת שמות קודש" | כנ"ל (#5) | `isNotNull` + `contains('יקוק')` — עובר גם אם חלק מהטקסט אבד; הערך המדויק `ברוך יקוק` | אין | חוזקה. מוטציה: השמטת "ברוך " מהטקסט המועתק — הישנה עוברת, החדשה נכשלת |
| 8 | 8bbd770c8 | `search_query_builder_test.dart:360,375,390,405,420` — חמש בדיקות `SearchEngineGateway` (search / searchAndCount / count / countByBook / getFacetCounts) | `SearchEngineGateway` — 7 מופעים; שכבת הניתוב למנוע (`search_repository.dart`, `tantivy_data_provider.dart`) | חמישה עותקים זהים במבנה: מנוע מקליט, קריאה בשלושה מצבים, בדיקת רצף | אין | אוחדו לטבלה אחת שמייצרת בדיקה לכל שיטה; כל קלט וכל ציפייה נשמרו. ארבעה שמות נשארו כמו שהיו, ושם הבדיקה של `search` התקצר מ-"search מפנה לפונקציה המתאימה לפי מצב החיפוש" ל-"search מפנה לפי מצב החיפוש" |
| 9 | e1e6f5570 (+ fe18ce709 פורמט) | `snippet_builder_test.dart:220` — "מדגיש ביטוי רב-מילים כשמופיע ברצף" | `SnippetBuilder.highlightLiteral` — 6 מופעים (סרגל התוצאות, PDF, חיפוש חיצוני) | `contains('אבג')` ו-`contains('דהו')` עוברות גם כשההדגשה כוללת תווים נוספים; הערך המדויק `אבג דהו` | אין | חוזקה. מוטציה: הרחבת טווח ההדגשה בתו אחד — הישנה עוברת, החדשה נכשלת. קומיט הפורמט נפרד: שורה קיימת אחת ב-`dev` לא הייתה מפורמטת |
| 10 | 21d109011 | `search_bloc_facet_counts_test.dart:162` — "ToggleSearchMode מחליף לברירת המחדל של fuzzy רק כשלא היה מרחק ידני" | `ToggleSearchMode` ב-`search_bloc.dart` (ראו "קוד מת") | הקלט (`exact`, מרחק 0) זהה לבדיקה "ממדויק למקורב" שלפניה, ולכן המקרה של מרחק ידני שהשם מבטיח לא נבדק | `search_bloc_facet_counts_test.dart:104` | הקלט שונה למרחק ידני 1 והציפייה שהוא נשמר. מוטציה: תמיד ברירת המחדל של המצב החדש — הישנה עוברת, החדשה נכשלת |
| 11 | 1c30b82ea | `script_boundaries_integration_test.dart:34` — "בחירה החוצה sup נשארת מעוגנת דרך מפת המקור" | `computeAnchorForSelection` / `locateAnchor` ב-`note_anchor_utils.dart` — 6 מופעים (הערות אישיות) | `anchor` ו-`locateAnchor` נבדקו ב-`isNotNull` בלבד; הטווח המדויק (0 עד אורך השורה) ידוע | אין | חוזקה לטווח מדויק. מוטציה: `NoteAnchorRange(rawStart, rawEnd - 1)` — הישנה עוברת, החדשה נכשלת |
| 12 | db46f5816 | `search_completion_test.dart:215` — "כשל בחיפוש אינו נפלט" | `SearchBloc` — הודעת השגיאה למשתמש (`search_bloc.dart:587`) | `errorMessage` נבדק ב-`isNotNull` — עובר גם למחרוזת ריקה | `search_bloc_stale_request_test.dart:234` | חוזקה להודעה `אירעה שגיאה בעת החיפוש`. מוטציה: `errorMessage: ''` — הישנה עוברת, החדשה נכשלת |
| 13 | e1acacc70 | `search_bloc_stale_request_test.dart:234` — "שגיאה פעילה מסיימת את הספירה" | כנ"ל | כנ"ל | `search_completion_test.dart:215` | חוזקה; אותה מוטציה |
| 14 | 715957c38 | `search_dialog_test.dart:897,992` — "onSearch לא מעביר פרמטרים מתקדמים במצב exact / fuzzy" | `SearchDialog` — נפתח מ-`main_window_screen.dart`, `library_browser.dart` ו-`pdf_search_screen.dart` (דיאלוג החיפוש הראשי) | שני עותקים של אותו תרחיש (דיאלוג עריכה, לחיצה על "חפש", בדיקת הפרמטרים שנמסרו) | אין | אוחדו לטבלה אחת (מצב, אפשרויות, פר-מילה, ציפייה) שמייצרת בדיקה לכל מצב באותו שם; כל קלט וכל ציפייה נשמרו |
| 15 | 0bd778a3c | `search_dialog_test.dart:2357` — "טאב שנפתח מהדיאלוג נושא את המיון והאיחוד השמורים" | `SearchDefaults.withResultPreferences` — 8 מופעים (פתיחת טאב חיפוש חדש) | `currentFacets` נבדק ב-`isNotEmpty` — עובר לכל נתיב; ההיקף בדיאלוג ברירת המחדל הוא `['/']` | אין | חוזקה. מוטציה: `withResultPreferences` מחליף את `currentFacets` ב-`['/ghost']` — הישנה עוברת, החדשה נכשלת |
| 16 | c37a63b2a | `category_query_parser_test.dart:283` — "@ספר — מוצא את ה-facet של הספר" | `parseCategoryQuery` — 3 מופעים (`search_dialog_query.dart`, `search_dialog.dart`) | `facets!.single contains('בראשית')` עובר גם כשה-facet שגוי או מכיל תוספת; ה-facet המדויק ידוע (`facetOf(book)`) | `category_query_parser_test.dart` (בדיקות הנתיב משתמשות ב-`facetOf`) | חוזקה. מוטציה: תוספת `/x` ל-facet של ספר — הישנה עוברת, החדשה נכשלת |
| 17 | c37a63b2a | `category_query_parser_test.dart:312` — "כמה @ — מאחד את ה-facets של כל הספרים" | כנ"ל | נבדק רק `facets.length == 2` | כנ"ל | חוזקה לשני ה-facets לפי סדר השאילתה; אותה מוטציה |

## קוד מת (לא שונה ב-PR הזה)

- `ToggleSearchMode` (`lib/search/bloc/search_bloc.dart:217,1006`, `lib/search/bloc/search_event.dart:120`) — אין אף מקום ב-`lib/` ששולח את האירוע (`git grep ToggleSearchMode -- lib` מחזיר רק את ההגדרה והרישום ב-bloc). הבדיקות היחידות שלו הן ב-`search_bloc_facet_counts_test.dart` (ארבע בדיקות, ביניהן #10 לעיל). מומלץ להסיר את האירוע יחד עם בדיקותיו, או לחבר אותו לממשק.

## בדיקות

נבדקה התיקייה `test/search/` כולה (כל הקבצים בה, לא רק הנוגעים), על `dev` ועל הענף:

| | עברו | נכשלו | דולגו |
|---|---|---|---|
| dev (בסיס) | 1615 | 0 | 4 |
| הענף | 1614 | 0 | 4 |

ההפרש הוא בדיוק בדיקה אחת שהוסרה (#4); בדיקה אחת הוחלפה בבדיקה חדשה (#1) והאיחודים שומרים את מספר הבדיקות והשמות. אין כשלים חדשים.

כיסוי (`--coverage` על התיקייה כולה, השוואת `lcov.info` בין dev לענף): שורות שכוסו ב-dev ולא בענף — 8, כולן ב-`lib/semantic_search/bloc/semantic_search_bloc.dart` (7) ו-`semantic_search_event.dart` (1) — קבצים שהבדיקות שנגעו בהם אינן נוגעות בהם (הפרש תזמון בבדיקות אסינכרוניות); 33 שורות אחרות כוסו רק בענף.

`dart format --output=none --set-exit-if-changed` על כל הקבצים שנגעו בהם — נקי; `flutter analyze` עליהם — ללא הערות. `git diff --stat upstream/dev...HEAD` — רק קבצים תחת `test/search/`; אין חפיפה עם קבצי PR פתוחים; לא הוסרו שורות עם תג issue.

בדיקה בלתי תלויה (חזרה על כל המוטציות בעותק נפרד של הקוד, כשהגרסה הישנה והחדשה של כל קובץ בדיקה רצות יחד):
- חוזרו כל המוטציות של שורות 1–3, 5–7 ו-9–17 בטבלה. בכל אחת הבדיקה הישנה עברה והחדשה נכשלה.
- הבדיקה שהוסרה (#4): כשמסירים את אייקון ההעתקה מהכרטיס, 8 בדיקות העתקה שנשארו בקובץ נכשלות.
- האיחודים (#8, #14) נקראו שורה אחר שורה. כל קלט וכל ציפייה נשמרו, ובדיקות הדיאלוג רצו בפועל (המנוע זמין, הן לא דולגו).
- כיסוי של `tantivy_search_results_test.dart` ושל `facet_filter_banner_test.dart`, לפני ואחרי: אף שורת lib שכוסתה לפני לא נשארה בלי כיסוי.
- אף PR פתוח לא נוגע בקבצים האלה, והמיזוג מול `dev` נקי. Flutter 3.50.1: `dart format` ו-`dart analyze` נקיים.

<!-- SUITE -->
