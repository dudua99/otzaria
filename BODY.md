## מה השתנה

תיקייה אחת, `test/find_ref/`, שבעה קבצי בדיקות שבהם שונו בדיקות (נסרקו והושוו לבדיקות האחיות של אותה יחידת קוד). בנוסף נסרקו, בלי שינוי, קבצים נוספים בתיקייה, בהם: `find_ref_dedupe_sqlite_test.dart`, `find_ref_cancellation_test.dart`, `find_ref_death_year_order_test.dart`, `find_ref_generation_era_test.dart`, `find_ref_chapter_before_section_test.dart`, `find_ref_masechet_prefix_test.dart`, `find_ref_genre_prefix_test.dart`, `find_ref_amud_mark_query_test.dart`, `find_ref_daf_section_test.dart`, `find_ref_volume_and_numeral_test.dart`, `find_ref_ranking_transitivity_test.dart` ו-`book_title_spelling_priority_test.dart`. שונו 10 בדיקות, בלי לגעת ב-`lib/`:

- **הוסרו 2 בדיקות — כפילות** של בדיקה אחרת שבודקת את אותו מסלול בחוזק שווה או גבוה יותר (1 ב-`reference_books_cache_race_test.dart`, 1 ב-`find_ref_attached_library_test.dart`).
- **הוסרה בדיקה אחת — לא בודקת דבר** (`reference_books_cache_persistent_outline_test.dart`): רק משווה קבוע ל-1.
- **חוזקו 7 בדיקות חלשות** (3 ב-`find_ref_repository_test.dart`, ובכל אחד מ-`find_ref_book_name_match_test.dart`, `find_ref_acronym_match_test.dart`, `find_ref_commentators_test.dart` — האחרון שתיים): בדיקות שהיו עוברות גם אחרי שבירה של ההתנהגות שהן אמורות לשמור. לכל חיזוק הוכחה במוטציה — שינוי של שורה אחת ב-`lib/`: הבדיקה הישנה עוברת, החדשה נכשלת.

שאר הבדיקות בקבצים אלה נשארו כמות שהן.

הבדיקה "שני clear()-ים רצופים באמצע warmUp עדיין מאפסים" (`reference_books_cache_race_test.dart`) נשארה: היא היחידה שתופסת דור (`_generation`) שמתחלף במקום לעלות. מוטציה `_generation++` -> `_generation ^= 1` ב-`clear()` — כל שאר הבדיקות ב-`test/find_ref/` עוברות, ורק היא נכשלת.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | a9544456d | `reference_books_cache_race_test.dart:287` — "clear() אחרי כשל מאפס את _generation ומאפשר ניסיון נקי" | אותו קוד; כשל ב-prewarm של נתיבי הקטגוריות לא מסמן את הקאש כטעון | אותו מסלול כמו "כשל ואז הצלחה": כשל → warmUp הבא מנסה שוב. ה-`clear()` שבאמצע אינו מוסיף התנהגות שנבדקת (אין במחלקה מצב כשל שצריך לאפס) | אותו קובץ :241 "כשל ואז הצלחה — warmUp הבא מנסה שוב ומצליח" ו-:221 "כשל בבניית categoryPaths → isLoaded נשאר false" | הוסרה. מוטציה: סימון `_isLoaded = true` אחרי כשל ב-prewarm — נכשלות שתי הבדיקות המקבילות |
| 2 | cd9c15f53 | `find_ref_attached_library_test.dart:439` — "timeout של עבודת רקע אינו משבית את המסד ואינו נוטש את ה-worker" | `AttachedFindRefWorker.run(background: true)` — משמש בחימום AltToc (`find_ref_db_isolate.dart:310`) ובשליפות רקע (`find_ref_repository.dart:925`) | מריץ עבודה איטית ברקע, מחכה ל-timeout ואז מריץ עבודה נוספת על אותו מסד. אותה בדיקה (חוזקה יותר) קיימת ב-`attached_find_ref_worker_background_test.dart`, שמוסיפה עבודה ממתינה על מסד אחר וחיפוש מהמטמון שממשיך לעבוד | `attached_find_ref_worker_background_test.dart:31` "timeout רקע שומר אינדקס ומאפשר חיפוש במסדים" | הוסרה. מוטציה: הסרת התנאי `if (!background)` ב-`attached_find_ref_worker.dart` (כל timeout מסמן את המסד ככושל) — נכשלות הבדיקה המוסרת והבדיקה הנשארת |
| 3 | 66bb362aa | `find_ref_repository_test.dart:1689` — "כותרת זהה לשאילתה קודמת לכותרת שמתחילה ב-" | `compareFindRefMatchClass` ב-`find_ref_ranking.dart` — 6 מקומות ב-`lib/` (דירוג תוצאות איתור הפניות) | הספר המדויק ("מגילה") קיבל גם `orderIndex` נמוך יותר וגם מיקום ראשון ברשימה, ולכן ניצח גם בלי כלל ההתאמה המדויקת | אין (`find_ref_exact_alias_priority_test.dart:36` קרובה אך בודקת כותרת מלאה מול כינוי של ספר אחר, לא התאמה מדויקת מול תחילית) | חוזקה: `orderIndex` הוחלף כך שסדר הספרייה מקדים את "מגילת רות". מוטציה: הסרת ההשוואות `exactMatch` / `directNameMatch` / `startsWithMatch` מ-`compareFindRefMatchClass` — הישנה עוברת, החדשה נכשלת (Expected 'מגילה', Actual 'מגילת רות') |
| 4 | a39f6df6b | `find_ref_repository_test.dart:2198` — "AltToc מדורג: TOC L2 < AltToc < TOC L3+" | `findRefSpecificityRank` ב-`find_ref_ranking.dart` — 4 מקומות ב-`lib/` (דירוג ערכי TOC / AltToc) | בחיפוש "בראשית א" תוצאת L3 מסוננת (אינדקס -1), ולכן חצי ה-"AltToc < L3+" לא נבדק לעולם; גם חצי L2 < AltToc היה תלוי ב-`if` | אין (אף בדיקה אינה בודקת ישירות את סדר הספציפיות) | חוזקה: ההשוואה בלתי מותנית, ובדיקה חדשה "סדר הספציפיות" קוראת ישירות ל-`findRefSpecificityRank`. מוטציה: `isAltToc ? 4` -> `isAltToc ? 6` — הישנה עוברת, החדשה נכשלת |
| 5 | 9ffa89769 | `find_ref_repository_test.dart:3154` — "\"בראשית א ב\" — לא מזוהה כגמרא (penultimate תו בודד)" | `queryLooksDafCitation` ב-`find_ref_ranking.dart` — משמש את הדירוג (`find_ref_ranking.dart:113`) ואת חיפוש AltToc (`alt_toc_flat_entry.dart:350`) | ל"בראשית רבה" הוחזר תמיד TOC ריק, ולכן תוצאת המדרש לא הופיעה והתנאי `if (tanachIdx != -1 && midrashIdx != -1)` דילג על ההשוואה — נבדק רק `results.isNotEmpty` | אין | חוזקה: למדרש נוספה כתובת עם "דף" (שהייתה עוקפת את התנ"ך אילו "א ב" זוהה כגמרא) והשוואה בלתי מותנית. מוטציה: `penultimate.length >= 2` -> `>= 1` — הישנה עוברת, החדשה נכשלת |
| 6 | aeb83f0e2 | `find_ref_book_name_match_test.dart:378` — "\"מגילה\": המסכת ראשונה, וכותרת מילולית לפני \"מגלה עמוקות\"" | `ReferenceBooksCache.search` והתאמת הכתיב החלופי — משמש את חיפוש איתור ההפניות (`find_ref_repository.dart`) | ההשוואה בין "תוספתא מגילה" ל"מגלה עמוקות" הייתה בתוך `if (deep != -1)`: אם הכתיב החלופי נעלם מהתוצאות לגמרי הבדיקה עברה, אף ששם הבדיקה מבטיח אותו | אין | חוזקה: נבדקת הרשימה המלאה והמסודרת. מוטציה: ביטול התאמת הכתיב המקורבת (`scan.fuzzyCandidates.contains(book.id)` -> `false` בשני המקומות ב-`reference_books_cache.dart`) — הישנה עוברת, החדשה נכשלת (Actual: [מגילה, תוספתא מגילה]) |
| 7 | 5a006b6c2 | `find_ref_acronym_match_test.dart:497` — "כינוי מדויק גובר על מילה קטועה — \"רמב\"ם נזיר\"" (קבוצת issue #4933) | התאמת תחילית של כינוי ב-`ReferenceBooksCache.search` | התנאי `nezirut == -1 \|\| nezirut > 0` תמיד אמת: מקום 0 כבר נתפס על ידי "רמב\"ם על משנה נזיר" (הנבדק שורה לפניו), ולכן הבדיקה עברה גם אם "הלכות נזירות" נעלם לגמרי | אין | חוזקה: נבדקת הרשימה המלאה והמסודרת. מוטציה: `final aq = queries.direct.firstWhereOrNull(direct.startsWith)` -> `null` ב-`reference_books_cache.dart` — הישנה עוברת, החדשה נכשלת (Actual: [רמב"ם על משנה נזיר]) |
| 8 | 5c34f9d64 | `find_ref_commentators_test.dart:67` — "PDF — מחזיר רשימה ריקה בלי קריאה ל-loader" | `FindRefRepository.getCommentatorsForResult` — נקראת מ-`find_ref_dialog.dart:462` (טעינת מפרשים לתוצאה) | הקלט היה `isPdf: true, bookId: -1`; התנאי `bookId <= 0` לבדו כבר מחזיר ריק, ולכן הסרת הבדיקה `ref.isPdf` לא נתפסה | אין | חוזקה: bookId תקין ורק `isPdf` עוצר את הקריאה. מוטציה: `ref.isPdf \|\| ref.bookId <= 0 \|\| ...` -> `ref.bookId < 0 \|\| ...` — הישנה עוברת, החדשה נכשלת |
| 9 | 5c34f9d64 | `find_ref_commentators_test.dart:84` — "bookId ≤ 0 — מחזיר רשימה ריקה בלי קריאה ל-loader" | אותו קוד | השם מבטיח "≤ 0" אבל הקלט היה רק -1 | אין | חוזקה: נוסף `bookId = 0`. אותה מוטציה (`<= 0` -> `< 0`) — הישנה עוברת, החדשה נכשלת |
| 10 | 650f49ebd | `reference_books_cache_persistent_outline_test.dart:113` — "legacy List נתמך כל עוד currentSchemaVersion == 1" | `PdfOutlineCacheEntry.decodeOutlineEntries` ו-`currentSchemaVersion` (`pdf_outline_cache_entry.dart`) — משמשים את מטמון מתאר ה-PDF של איתור ההפניות | בודקת רק את ערך הקבוע (`expect(PdfOutlineCacheEntry.currentSchemaVersion, equals(1))`) ולא התנהגות; ההתנהגות שהיא אמורה לשמור נתפסת ממילא על ידי הבדיקה המקבילה | אותו קובץ :60 "decode של פורמט legacy (List ישנה ללא v) מחזיר פריטים" | הוסרה. מוטציה: `currentSchemaVersion = 1` -> `2` — נכשלת הבדיקה המקבילה, כך שהעלאת הגרסה עדיין מחייבת עדכון מודע של הבדיקות |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

כל הבדיקות בתיקייה `test/find_ref/`, הרצה אחת על `dev` (בלי שינוי) ואחת על הענף:

| | עברו | נכשלו | דולגו |
|---|---|---|---|
| `dev` | 1244 | 0 | 6 |
| הענף | 1242 | 0 | 6 |

ההפרש (2) הוא בדיוק: 3 בדיקות שהוסרו, ובדיקה אחת חדשה ("סדר הספציפיות" — בדיקה ישירה של `findRefSpecificityRank`). אין כשלים חדשים.

כיסוי (`lcov.info` של אותה הרצה): אף שורה מ-`lib/` שכוסתה ב-`dev` לא פסקה להיות מכוסה בענף (0 שורות אבדו, 0 נוספו). בהרצה ביניים אחת נראתה שורה בודדת, `attached_find_ref_worker.dart:337` (שחרור scope של בקשה ממתינה), שלא כוסתה; גם בהרצה חוזרת של הקבצים שלא נגענו בהם (`attached_find_ref_worker_batch_test.dart`, `find_ref_db_isolate_shared_queries_test.dart`) היא נשארה בלי כיסוי, ולכן זה תלוי בתזמון ואינו קשור לבדיקות שהוסרו.

`dart analyze` על 7 הקבצים: ללא בעיות. `dart format --output=none --set-exit-if-changed` על 7 הקבצים: נקי. `git diff --stat upstream/dev...HEAD`: 7 קבצי `test/` בלבד, אף אחד מהם אינו קובץ שפתוח עליו PR אחר, וכל תג `issue #NNN` שהופיע בשורות שהוסרו עדיין קיים (בשורות שלא הוסרו: `issue #4933` בקבוצה של בדיקת הכינוי).

<!-- SUITE -->
