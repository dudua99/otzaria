6805 READY
6604 READY
7556 READY

lib16r — 6805 / 6604 / 7556 (מ-lib16b) על ה-head הנוכחי של Otzaria/SeforimLibrary `otzaria` = 616a2ab9. הכנה בלבד: לא נפתח PR, issue או תגובה, ולא נדחף כלום ל-Otzaria/*.

## ענפים ב-dudua99/SeforimLibrary (git am --3way של סטי הפאץ' מ-prbody/lib16b-seforim 5fb9898e, נקי, בלי קונפליקט; מחבר dudua99; סדר הקומיטים כמו ב-lib16b)
- 6805: `fix/beit-yosef-stray-percent-6805r` @ 1ed0331f (3 קומיטים: cc12accb תיקון+בדיקות לטקסט הראשי, c5c67462 בדיקת המהדורה, 1ed0331f תיקון המהדורה)
- 6604: `fix/havrouta-sandwich-6604r` @ 25ea3d52 (55176a09 בדיקה, 25ea3d52 תיקון)
- 7556: `fix/teshuvot-rashi-paragraph-letters-7556r` @ c99568bc (61a885b3 בדיקה, c99568bc תיקון)
- שלושתם יחד (cherry-pick מקומי על 616a2ab9) — נקי.

## בדיקות יחידה (JDK Oracle 25.0.1, `--max-workers=2`; עקיפות סביבה מקומיות בלבד כמו ב-lib16b: build/local_workarounds.diff — בלי Android, stub ל-@Stable, מראה Maven Central)
| עץ | משימה | עברו | נכשלו | דולגו |
|---|---|---|---|---|
| 616a2ab9 (בסיס) | sefariasqlite + otzariasqlite | 1590 | 0 | 0 |
| 6805r | :sefariasqlite:jvmTest | 1315 | 0 | 0 |
| 7556r | :sefariasqlite:jvmTest | 1311 | 0 | 0 |
| 6604r | :otzariasqlite:jvmTest | 287 | 0 | 0 |
| שלושתם יחד | sefariasqlite + otzariasqlite | 1604 | 0 | 0 (= 1590 + 14 בדיקות חדשות) |
- קומיטי הבדיקה לבד: 6805 c5c67462 — SefariaVersionsImportTest 1/7 נכשלת (`beitYosefEditionDropsTheStrayPercentLikeTheBase`); 6604 55176a09 — HavroutaSandwichRunsTest לא מתקמפל (`Unresolved reference 'extendHavroutaSandwichRuns'`); 7556 61a885b3 — SefariaUnletteredParagraphsTest 1/2 נכשלת.
- 6604r, חבילות חברותא: Sandwich 6/6, Curated 4/4, WordCoverage 7/7, Realign 12/12, Yerushalmi 7/7, FormattingWarning 15/15. 6604 לא נוגע ב-sefariasqlite.

## אינטראקציה עם 17 הקומיטים מאז 1ccca151 (קריאת קוד + בדיקת נתונים)
- 6805 מול #222: `SefariaStrayPercentMarkers.apply` יושב ב-`SefariaBookPayloadReader` (הליכה על הטקסט, שורה ~1204), ולכן חל על הטקסט הראשי ועל כל הליכת מהדורה ש-`SefariaVersionsImporter` מריץ (`walkTextWithSchema`), גם אחרי השינוי בסדר הגרסאות ובקיפול קבצים מוצהרים. בית יוסף לא ב-`preferred_versions.txt` (רק כתר מלכות ומורה נבוכים) — בחירת הגרסה שלו לא השתנתה; לספר לא מוצהר `orderedFiles` נשאר באותו סדר.
- 6805 מול #232: ה-'%' יורד בהליכה; `encodeBareAngleBrackets` רץ אחר כך בשמירה (`SefariaDirectImporter` 429, `SefariaVersionsImporter` 242). הניקוי מוריד רק `(?<=[\[(])%(?=[א-ת])`, הקידוד נוגע רק ב-'<'/'>' שאינם תגית — אף אחד לא יוצר או מוחק את מה שהשני מחפש; "[%א]" → "[א]" בכל סדר. `SefariaVersionsImportTest` של 6805 עובר על ה-head החדש (השוואת שורת מהדורה לבסיס = NULL).
- 7556 מול #232/#222: התנאי ב-`numbered` (הליכה); הקידוד בשמירה; ההיסט ב-DirectImporter לפי `generatedPrefixLength` מקבל 0. תשובות רש"י לא ב-`preferred_versions.txt` → הגרסה נשארת `Teshuvot Rashi vol. I, New York, 1943`. base_text_corrections.tsv (#6029) לא כולל את בית יוסף ולא את תשובות רש"י.
- 6604: מאז 1ccca151 אין שינוי ב-`GenerateHavroutaLinks.kt` / `HavroutaCuratedContinuations.kt`. השינוי היחיד ב-otzariasqlite הוא #232 (קידוד '<' בשמירת שורה ב-Generator.kt), שהיה יכול לשנות את `coverageWords`/`extractBoldText` אם יש '<' עריכתי. נבדק בקלטי v43: 0 מופעים של '<' שאינו תגית ב-76 קובצי "ביאור חברותא" (otzaria_latest.zip sha256 f8095103…, library-links-48692331114-1-640ae774b3d8), ו-0 בכל 341 קובצי Talmud/Bavli (בלי פרשנים) ו-Shekalim בייצוא ספריא 2026-12-11_03-13-48688316753-1 (המופע היחיד: "Introductions to the Babylonian Talmud", שאינו מסכת). `interplay_scan_bavli.txt`.
- מסקנה: אף שינוי upstream לא משנה את תוצאת התיקונים → לא נבנה מחדש (סעיף 5). מספרי ה-delta נשארים מ-lib16b: "קלטי v43, v1 = קוד השחרור beabce5f; הפאצ'ים על 1ccca151", וכך הם מתוארים ב-PR_BODY.

## delta (מ-lib16b, לא נבנה מחדש)
- 6805: ספר 3900 — line 119 (charCount), line_content 119 (261 '%'), version_line 119 (charCount, תוכן NULL), book contentHash.
- 6604: link_range +15,566, link_coverage +22,507, link 0, על 38 זוגות. הערה (קיימת ב-PR_BODY): מעבר יישור כיסוי המילים (3829eab9, 961f073c, 1021eae0) נכנס בין beabce5f ל-1ccca151, ולכן על ה-head המספרים יכולים להיות מעט שונים.
- 7556: ספר 5738 — line 339, line_content 339, line_divine_name 1, book contentHash.
- producePatchAndVerify v1→v2 ✅. הפירוט המלא: prbody/lib16b-seforim (6805/DELTA.md, 6604/DELTA.md, 7556/DELTA.md, delta/).

## PR bodies
`6805/PR_BODY.md`, `6604/PR_BODY.md`, `7556/PR_BODY.md` — מבוססים על lib16b, בסיס 616a2ab9, סעיף "מול השינויים האחרונים ב-otzaria", ומשפט אחד על הבנייה המשותפת (6805+6604+7556+7240) והייחוס. `TITLE:` בראש, `Refs Otzaria/otzaria#N` בסוף. ב-7556 נשאר "להחלטת המתחזקים" (אפשרות ב).
