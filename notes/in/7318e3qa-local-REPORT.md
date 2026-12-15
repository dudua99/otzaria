NOT READY (הסדרה הסופית, 9 פאצ'ים, `prbody/7318e3-qa` ‏→ `44ef178`): ממצא 1 לא תוקן ב-0007–0009. בסט legacy ממשפחת anchor עם עמודת `chunkKey`, חיפוש שרץ בזמן שהטקסט של ספר אישי לא קריא בונה תכנון מתשובת "לא ידוע", ו-`ResolverCache` שומר אותו לכל ה-generation. אחרי שהטקסט חוזר להיות קריא, חיפוש מסונן לספר ולא מסונן מחזירים רק את הכותרות שלו (#7318). ‏0007 עושה מה שהוא מתאר (בידוד אמיתי, ועדיין תופס את המוטציה). ‏0009 נכון לפי הקוד והבדיקות ומקצר את הכיסוי פי 4, אבל המדידה מול הבסיס וה-CI על 9 הפאצ'ים לא הושלמו: המחשב עבר לסוללה ונחנק (ראו "הסדרה הסופית").

> השורה המקורית של סבב 3 (6 פאצ'ים, `2392c80`): NOT READY: ממצא 1 של סבב 2 תוקן בכיסוי, אבל לא בתכנון. בסט legacy ממשפחת anchor עם עמודת `chunkKey`, חיפוש שרץ בזמן שהטקסט של ספר אישי לא קריא בונה תכנון עם תשובת "לא ידוע", ו-`ResolverCache` שומר אותו לכל ה-generation. אחרי שהטקסט חוזר להיות קריא, חיפוש מסונן לספר ולא מסונן מחזירים רק את הכותרות שלו (#7318). ממצאים 2–4 תוקנו, השינוי ב"סוף" נכון, והעלות כמו בסבב 2.

# QA בלתי תלוי, סבב 3: Otzaria/otzaria#7318, תיקון המנוע (prbody/7318e3-fix, ואחריו הסדרה הסופית prbody/7318e3-qa)

- **Worktree:** `<local path>`. בסוף העבודה הוא ב-detached HEAD ‏`44ef178` (הסדרה הסופית), נקי, ולא נוצר ענף.
  - הבסיס הוא `14ebd78c2`, ועליו `git am` של ששת הפאצ'ים: `24c974d` ← `5ae5b35` ← `fc21fb0` ← `88c46f2` ← `2779026` (0005) ← `2392c80` (0006). ההחלה עברה בלי התנגשויות.
  - ה-patch-id של 0001–0004 זהה לסבב 2, והעץ של `88c46f2` זהה לעץ של `561aed8` מסבב 2.
- **הסביבה:** Windows 11, ‏rustc/clippy 1.95.0, dev build. ההרצות עם `CARGO_BUILD_JOBS=2` ו-`CARGO_PROFILE_DEV_DEBUG=line-tables-only`, ו-target נפרד בתוך ה-worktree.
- **זיכרון:** לפני כל שלב כבד היה שער RAM של 85%. בתחילת כל שלב ה-RAM היה 62–67%.
- **בבדיקה עם ספר אישי:** בדיקות שמשנות את `configure_user_books_line_source`, שהוא מצב גלובלי, הורצו עם `--test-threads=1`.

## הסדרה הסופית: 9 פאצ'ים (`prbody/7318e3-qa`, ‏`34715fad0f`)
- **ההחלה:** `git am` של 0007–0009 על `2392c80`, בלי התנגשויות: `3524706` (0007) ← `ab5997c` (0008) ← **`44ef178`** (0009). ‏0001–0006 זהים לסבב 3 (אותו patch-id).
- **השינוי:** 0007 ו-0008 רק ב-`rust/tests/semantic_artifact.rs`. ‏0009 רק ב-`semantic_resolver.rs`, ‏`coverage`. סך הכול 144+/41-.
- **ייחוס:** המחבר וה-committer של שלושת הקומיטים הוא `dudua99 <99@9900.co.il>`. אותו חיפוש של מילות ייחוס בפאצ'ים, ב-BODY וב-VERDICT של `prbody9` ובהודעות הקומיטים לא מצא כלום (exit 1, ‏0 שורות).

### ממצא 1 לא תוקן בסדרה הסופית
- 0007–0009 לא נוגעים ב-`drop_alone_short`, ב-`gather_arrivals` או ב-`ResolverCache`.
- בדיקות ה-QA של סבב 3 על `44ef178`: ‏7/**3**. נכשלים אותם שלושה: נספח א, ‏`anchor_filtered`, ‏`anchor_unfiltered`. ה-wrapper של 0007 עובר, ובדיקת ה-ordinal הכפול מתנהגת כמו בסבב 3.
- נספח א הורץ על `44ef178` באותו תהליך, עם `--test-threads=1`, ונכשל כמו ב-`2392c80`. עם התיקון המוצע הוא עבר על `2392c80`.
- **בגלל 0007 צריך להעביר את נספח א לדפוס שלו:** הוא משנה את מקור השורות הגלובלי בדיוק כמו הבדיקה של 0007, ולכן באותו תהליך הוא יפיל את `a_text_one_book_repeats…` באותו אופן. בנספח א שלמטה הוא כבר בדפוס של 0007: wrapper, וגוף `#[ignore]` שרץ בתהליך נפרד (`blocker_test_iso.rs.txt`). הגרסה הזו לא קומפלה ולא הורצה (ראו "מה לא נבדק"). הגוף שלה זהה לגרסה שהורצה, וה-wrapper הועתק מ-0007 ושונה בו רק השם.
- **ה-VERDICT הסופי שגוי בנקודה הזו.** הוא כותב: "מוטציה ששורדת: ביטול השמירה המותנית של arrivals ב-drop_alone_short. אפשר להגיע לזה רק במרוץ (Busy בין הגילוי לבדיקה), כי תכנון על טקסט לא קריא נכשל קודם. לא חוסם."
  - "תכנון על טקסט לא קריא נכשל קודם" נכון רק לסט עם חלונות (Meivin), שבו ה-discovery קורא את הטקסט.
  - בסט ממשפחת anchor עם עמודה, ה-discovery לא קורא טקסט. התכנון נבנה מתשובות None בלי מרוץ, ונשמר ב-`ResolverCache` גם בלי המוטציה. זה ממצא 1, והוא משוחזר בכל הרצה.

### (b) 0007: הבדיקה רצה בבידוד, ועדיין תופסת את המוטציה
- **הבעיה ש-0007 פותר קיימת, וחמורה יותר ממה שכתוב בו.** זוג הבדיקות (`an_answer_from_unreadable_text_is_not_kept_once_the_text_can_be_read` + `a_text_one_book_repeats_shows_every_books_line_before_any_repeat`), כל אחד 20 פעם, ‏mock, באותה פקודה:

  | | כשלונות | איך |
  |---|---|---|
  | סבב 3 (`2392c80`), באותו תהליך | **16 מ-20** | תמיד `a_text_one_book_repeats…`: "kept continuation at 5: without column: false" |
  | הסדרה הסופית (`44ef178`), בתהליך נפרד | **0 מ-20** | |

  ב-0007 כתוב 9 מ-30. כלומר בסבב 3 בלי 0007, ‏`semantic_artifact` ב-CI היה flaky. ה-CI שלי על `2392c80` עבר בהרצה אחת, אבל זה לא מבטיח שיעבור שוב.
- **הבידוד אמיתי:**
  - ה-wrapper מריץ את `current_exe` עם `--ignored --exact an_answer_from_unreadable_text_in_a_process_of_its_own --test-threads=1`.
  - הוא בודק גם `status.success()` וגם "1 passed". לכן הבדיקה לא עוברת בשקט אם השם משתנה ושום דבר לא רץ.
  - בלוגים של ההרצה המבודדת: "2 passed, 88 filtered out" בתהליך הראשי. הגוף רץ רק בתהליך הבן, ולא בתהליך הראשי, כי הוא `#[ignore]`.
- **M1 על `44ef178`** (ה-resolver שומר שוב None כ"לא לבד"):
  - ה-wrapper לבד (`--exact`): **נכשל**. בתהליך הבן הגוף נכשל: `left: ([berachot, chumash, genesis, "uid:1"], [("uid:1","פרשת נשא"), ("uid:1","פרשת במדבר"), ("uid:1","חומש במדבר")])`, ‏`right: ([berachot, chumash, genesis], [])`.
  - כל `semantic_artifact`: ‏86/**1**/3. ה-wrapper הוא הכשלון היחיד. ה-3 ב-ignored הם שתי בדיקות הזמנים והגוף.
  - כלומר הטענה ב-VERDICT ("נספח א נכשל במוטציה ... גם אחרי ההעברה לתהליך נפרד") מאומתת.
- **הערה קטנה:** מי שמריץ `cargo test -- --include-ignored` (או `--ignored` על כל הקובץ) יריץ את הגוף גם בתהליך הראשי, במקביל לשאר הבדיקות, והבעיה של 0007 תחזור בהרצה הזו. ב-CI אין הרצה כזו. אפשר להוסיף בגוף בדיקה ש-`--exact` הוא מה שהריץ אותו, או לקבל את זה.

### (a) 0009: הכיסוי בודק ספרים במקביל
**לפי קריאת הקוד:**
- כל ספר עונה רק על עצמו: `book(name)`, מפת המיקומים וה-`keyed_alone_short` שלו. הקבוצה של הספרים המכוסים נקבעת מהתשובות, לא מהסדר, ולכן היא דטרמיניסטית.
- נעילות: `cache` (‏`book()`) ו-`book.alone` (‏`keyed_alone_short`) נלקחות לזמן קצר ומשתחררות לפני כל עבודה מקבילה. אף נעילה לא מוחזקת בזמן `par_iter` או `par_chunks`, ולכן אין deadlock של rayon עם mutex.
- ה-`par_chunks` הפנימי רץ בתוך ה-`install` החיצוני, על אותו pool. ‏`on_semantic_pool` מזהה worker ולא עושה `install` שני.
- **שגיאות:** כששני ספרים נכשלים בשגיאות שונות (למשל Cancelled ו-Io), איזו שגיאה חוזרת תלויה בתזמון. גם קודם היא הייתה תלויה בסדר של ה-`HashMap` של הספרים, כך שאין כאן שינוי של ממש. בשני המקרים הקריאה נכשלת, ומה שנשמר הוא רק תשובות ידועות (`Some`) על שורות.
- הביטול נבדק פעם לכל קבוצה של 256 שורות, לא לפני `book(name)`. בספרייה של ספרים קטנים זה פעם לכל ספר.

**מה הורץ** (בדיקות QA זמניות, ‏`qa9_tests.rs.txt`; ‏mock, ‏`--test-threads=1`, שתי הרצות לכל צד):

| בדיקה | 0009 (`44ef178`) | בלי 0009 (`2392c80`) |
|---|---|---|
| דטרמיניזם: 600 ספרים (3 עם העתק אמיתי), 8 סשנים חדשים, בכל אחד קריאה ראשונה וחוזרת | 16/16 זהות ונכונות. ראשונה 163–186ms | 16/16. ראשונה 630–781ms |
| ביטול אחרי 1/5/20/60ms, 1500 ספרים | `Err(Cancelled)` תוך 1.6–1.8 / 59–62 / 62–97 / 97–98ms. הקריאה שאחריו, באותו סשן, נכונה | תוך 1.7–3.6 / 90–101 / 100–149 / 90–134ms. נכונה |
| כיסוי ליד חיפוש לא מסונן ומסונן ל-`/אישי` באותו מנוע, 1500 ספרים, 3 סבבים, עם watchdog של 120s | הכול הסתיים. התוצאות זהות להרצה לבד | הכול הסתיים. זהות |

**כיסוי ליד חיפושים באותו מנוע** (הטווח של 6 סבבים, 2 הרצות × 3; "לבד" נמדד פעם בכל הרצה, אחרי חימום, בסשן חדש):

| | 0009 | בלי 0009 |
|---|---|---|
| כיסוי לבד | 422–453ms | 1742–1774ms |
| כיסוי ליד החיפושים | 552–637ms | 1032–1099ms |
| חיפוש לא מסונן לבד / ליד הכיסוי | 1278–1292ms / 576–674ms | 1280–1297ms / 1020–1087ms |
| חיפוש מסונן לבד / ליד הכיסוי | 1235–1309ms / 569–671ms | 1248–1272ms / 1013–1079ms |

- באותו מנוע, החיפושים לא מחכים לכיסוי. הם מסתיימים מהר יותר מאשר לבד, כנראה כי שניהם בונים את אותם `BookLines` במטמון של המנוע. לכן ההשוואה הזו לא מראה אם ה-pool חוסם.
- **סיכון שלא נמדד: חיפוש של מנוע אחר מחכה ל-pool.** ה-pool של `on_semantic_pool` אחד לכל התהליך. לפי rayon-core, worker לוקח עבודה שהוזרקה מבחוץ (ה-`install` של חיפוש סמנטי) רק כשאין לו עבודה מקומית ואין מה לגנוב.
  - עם 0009 הכיסוי הוא `install` אחד ארוך, שמעסיק את כל ה-workers עד סופו. לכן תכנון של חיפוש שמתחיל באמצע עלול לחכות עד שהכיסוי נגמר: כ-0.4–0.6s ב-1500 ספרים במכונה הזו.
  - בלי 0009 כל ספר היה `install` קטן משלו, והחיפוש נכנס ביניהם בתור.
  - כתבתי בדיקה שמודדת את זה: חיפוש קל במנוע שני, שחולק עם הכיסוי רק את ה-pool, לבד, ליד כיסוי, וליד חיפוש כבד לשם השוואה (`qa9_pool_test.rs.txt`, ‏`s9_pool2.sh`). היא לא הורצה (ראו "מה לא נבדק").
  - גם אם זה קורה, ההשפעה קטנה: האפליקציה מחשבת את הכיסוי פעם אחת לכל חותמת של אינדקס וסט. זה לא חוסם.

**מדידות מול הבסיס** (‏`many_books_of_short_lines_alone_timing` של 0008: 1500 ספרים אישיים קטנים; 3 הרצות לכל צד; חציון, ובסוגריים הטווח ומספר הספרים או התוצאות):

| מה נמדד | בסיס `14ebd78` | 6 פאצ'ים (`2392c80`) | 6/בסיס |
|---|---|---|---|
| `semantic_covered_books`, ראשון | 242ms (231–390) [1503 ספרים] | 1922ms (1898–1996) [3] | **‎7.9‎** |
| `semantic_covered_books`, חוזר | 232ms (226–377) [1503] | 443ms (415–454) [3] | ‎1.9‎ |
| חיפוש לא מסונן, ראשון | 2046ms (2038–2050) [10 תוצאות] | 1459ms (1372–1523) [10] | ‎0.71‎ |
| חיפוש מסונן ל-`/אישי`, ראשון | 2027ms (1972–2225) [**10**] | 1382ms (1346–1425) [0] | ‎0.68‎ |

- **הבסיס ו-6 הפאצ'ים** נמדדו ב-23:50–23:55. המחשב כבר היה על סוללה (‏Kernel-Power 105: ‏`AcOnline=false` מ-23:14:45), אבל המהירות עוד הייתה רגילה: המספרים קרובים למדידות של סבב 3, שנמדדו על חשמל. התוצאות תואמות את BODY (Linux): שם הכיסוי הראשון של 6 הפאצ'ים פי 10 מהבסיס, כאן פי 7.9. החיפושים מהירים מהבסיס, גם שם וגם כאן.
- **9 הפאצ'ים לא נמדדו בתנאים שווים.** ההרצות שלהם התחילו ב-23:58. בערך אז הסוללה ירדה לכ-30%, והמעבד ירד ל-1.1GHz (נמדד ב-00:02, ‏`CurrentClockSpeed`). גם מה ש-0009 לא נוגע בו האט פי 2.8 (מסונן לספר ב: 452ms מול 164ms; חיפוש שני: 5.6ms מול 2.0ms). לכן המספרים שלהם (כיסוי ראשון 1449–2179ms, חיפוש לא מסונן 3.6–4.6s) לא להשוואה, ולא הכנסתי אותם לטבלה.
- **מה כן ידוע על 0009 מול 6 הפאצ'ים:** בבדיקות ה-QA, שרצו ב-23:42–23:45, בהפרש של שתי דקות ובאותם תנאים, הכיסוי של 1500 ספרים ירד מ-1742–1774ms ל-422–453ms, והכיסוי הראשון של 600 ספרים מ-630–781ms ל-163–186ms. כלומר פי 4 בערך. ב-VERDICT, על Linux: פי 3.5 (‏0.99–1.02s ‏→ 0.28–0.29s).
- **9 הפאצ'ים מול הבסיס** עדיין לא נמדד. לפי היחסים, אני מעריך שהכיסוי הראשון יהיה כפי 2 מהבסיס, אבל זו הערכה ולא מדידה. הסקריפט שמודד את שלושת הצדדים לסירוגין, כך שסטייה של המכונה פוגעת בכולם באותה מידה, מוכן: `s9_timing2.sh`.

**שיטת סבב 2 על הסדרה הסופית** (‏`short_lines_alone_timing` + `qa7318_timing_fresh_sessions`, ‏3 הרצות לכל צד):

- **הבסיס ו-6 הפאצ'ים, הרצה חוזרת:** היחסים כמו בטבלה של סבב 3 למטה (6/בסיס: חיפוש לא מסונן ‎1.17‎, מסונן לספר ב ‎1.02‎, לספר א ‎1.11‎, כיסוי ראשון ‎2.53‎, חוזר ‎1.35‎, אחרי מסונן ‎1.43‎).
- **9 הפאצ'ים:** נמדדו אחרי הירידה במהירות המעבד, ולכן לא להשוואה (אותה סיבה כמו למעלה).

### (c) CI: הסדרה הסופית מול הבסיס
**לא הורץ על 9 הפאצ'ים.** ה-CI היה השלב הבא בתור, ועצרתי אותו כשהמחשב עבר לסוללה: 26% ואחר כך 20%, ‏`EstimatedRunTime` של 41 דקות בלי עומס. ה-CI המלא לוקח יותר מזה במעבד מלא, והיה עלול לרוקן את הסוללה ולכבות את המחשב באמצע עבודה של סשנים אחרים.

מה כן הורץ על `44ef178`:
- `cargo fmt --all -- --check`: exit 0.
- כל `semantic_artifact` (mock) עם M1: ‏86/1/3. הכשלון היחיד הוא ה-wrapper, שהמוטציה אמורה להפיל. כל שאר הבדיקות בקובץ, כולל הבדיקות של 0005–0009, עוברות.
- זוג הבדיקות של 0007: ‏20/20. בדיקות ה-QA של 0009: ‏3/3, פעמיים.

מה לא הורץ: ‏clippy (default, ‏mock ו-onnx), ‏`check --features semantic-integration`, ו-`cargo test --all-targets` (default, ‏mock ו-onnx).
- 0007–0009 משנים רק את `semantic_resolver.rs` (‏`coverage`) ואת `rust/tests/semantic_artifact.rs`. לכן הצפי, בלי מדידה: default ‏1278/0/42 כמו ב-`2392c80`, ו-mock ‏1652/0/**51** (ה-wrapper מחליף את הבדיקה הקודמת, והגוף ו-0008 נוספים ל-ignored). זה ההפרש שב-VERDICT (‏1649/0/51).
- `ci9.sh` מוכן להרצה (אותן פקודות כמו `ci.sh`, על `44ef178`), וגם `s9_rest.sh`, שמריץ את כל מה שנשאר. ב-`run.sh` נוסף שער שמחכה לחשמל.

## ממצאים (נכתבו על ששת הפאצ'ים)
ממצא 1 נבדק שוב על `44ef178` ועדיין קיים. ממצא 3 נבדק שוב, וההתנהגות זהה. ממצאים 2 ו-4 לא הורצו שוב: 0007–0009 לא נוגעים בתכנון, ב-`moved` או בתיעוד, ולכן הם עדיין נכונים לפי הקוד.

### חוסם

#### 1. תכנון שנבנה בזמן שהטקסט לא קריא נשמר במטמון, ו-#7318 חוזר לכל ה-generation
- **מה קורה:** בסבב 3, כשהטקסט לא קריא, `drop_alone_short` משאיר את ההגעה ומחזיר `known=false`. הערך הזה מונע רק את `view.remember_arrivals`. אבל ה-`ScanPlan` שנבנה מה-arrivals האלה נשמר בכל זאת ב-`ResolverCache`, לפי generation:
  - תכנון מסונן: `plan_filtered` ← `cache.at(generation).plans().put(key, Some(plan))`.
  - תכנון לא מסונן: `plan_library` ← `.library = Some((view.id(), plan))`.

  ה-generation לא משתנה כשהטקסט חוזר להיות קריא, ולכן כל חיפוש עם אותו מסנן, וכל חיפוש לא מסונן, משתמש בתכנון הישן ומחזיר את הכותרות.
- **למה בסט anchor:**
  - ב-`arrivals`, ה-discovery קורא את הטקסט של הספר רק כש-`view.has_windows()`. כלומר רק כשהמתכון של הסט הוא `production_chunking()`, הסט הנוכחי (Meivin, עם חלונות). שם הקריאה נכשלת קודם, בהודעה "cannot be read while discovering semantic windows". התכנון לא נבנה, ושום דבר לא נשמר. בדיקות ה-QA על `production_chunking()` עוברות.
  - בסט `production_chunking().anchor()`, ה-resolver מקבל את הגאומטריה ומשתמש בעמודה. אבל `has_windows()` הוא false, ולכן ה-discovery לא קורא כלום, והתכנון נבנה מתשובות `None`.
  - ב-Pardes אין עמודה, ולכן אין תכנון מסונן. התרחיש שם עובר.
- **שחזור:** הבדיקה `a_plan_made_while_the_text_cannot_be_read_is_not_kept` בנספח א. היא הורצה כמו שהיא:
  - בזמן שהטקסט לא קריא, החיפוש המסונן והלא מסונן נכשלים בשקט (`semantic_available=false`, ‏`fallback_kind=QueryFailed`). אבל התכנון כבר נשמר.
  - אחרי `configure_user_books_line_source(Some(db))`, **באותו מנוע**:
    - מסונן ל-`/אישי`: `[("uid:1","פרשת נשא"), ("uid:1","פרשת במדבר"), ("uid:1","חומש במדבר")]`.
    - לא מסונן: אותן שלוש כותרות.
    - גם שאילתה אחרת עם אותו מסנן ("פרשת במדבר") מחזירה אותן.
  - **במנוע חדש:** שני החיפושים ריקים, והכיסוי נכון בשני המקרים.
  - התוצאה: נכשלת בענף ובקוד של סבב 2, ועוברת עם התיקון המוצע.
- **היקף:**
  - המנוע תומך בסטים ממשפחת anchor: `for_chunking` מקבל את הגאומטריה, ויש בדיקות "a legacy anchor-family set".
  - לא מצאתי באפליקציה המקומית אינדיקציה אם סטים כאלה עדיין מותקנים אצל משתמשים.
  - ב-Meivin יש מסלול תאורטי, שלא שוחזר: discovery שהצליח (או `Known::Unlooked` שנשאר מתכנון שבוטל אחריו), ואחריו טקסט לא קריא ב-`drop_alone_short`, למשל Busy. אז התכנון נשמר באותה צורה.
  - אם המתחזקים קובעים שאין סטי anchor בשטח, הממצא יורד לבינוני ויכול להיות follow-up. גם אז, הטענה ב-BODY ("כדי שהתשובה הזו לא תישאר לחיפושים הבאים") לא נכונה במסלול הזה.
- **תיקון מוצע, נבדק זמנית:** `gather_arrivals` מחזיר גם `all_known` (‎`&= known_alone`‎). `plan_filtered` ו-`plan_library` לא שומרים ב-`ResolverCache` תכנון שנשען על תשובה לא ידועה. ה-`keep_plan` של הקריאה הנוכחית נשאר.
  - היקף השינוי: 35+/25- ב-`semantic_resolver.rs`, בקובץ `qa_fix_unknown_plan_not_cached.diff`.
  - איתו עוברים נספח א וכל תרחישי ה-QA. את כל `semantic_artifact` ואת בדיקות היחידה של ה-resolver עם התיקון לא הספקתי להריץ (ראו "מה לא נבדק").
  - מוטציה M4 (לשמור arrivals גם כשהתשובה לא ידועה) שורדת היום. עם התיקון, הבדיקה בנספח א הורגת אותה.

### בינוני
אין.

### קטן

#### 2. הטיפול ב-None בתכנון ובטקסט שזז לא נבדק
כל מוטציה הורצה על כל `semantic_artifact` עם בדיקות ה-QA. ה-baseline בענף הוא 3 כשלונות, כולם של ממצא 1.

| מוטציה | נכשלו מעבר ל-baseline | נתפסת? |
|---|---|---|
| M1: ה-resolver שומר שוב None כ"לא לבד" | נספח א של ה-PR, ‏`anchor_covered`, ‏`production_covered` | כן. הטענה ב-BODY מאומתת |
| M2: בכיסוי, None מסתיר את הספר | נספח א של ה-PR (ה-assert של "בזמן שלא קריא, מכוסה") | כן |
| M3: בתכנון, None מוריד את ההגעה (מסתיר) | אף אחת (96/0/1, וגם 3 ה-baseline עוברות) | **לא** |
| M4: בתכנון, ה-arrivals נשמרים ב-view גם כש-None | אף אחת | **לא**. עם התיקון המוצע, נספח א הורג אותה |
| M5: בטקסט שזז, None נחשב "לבד" ומדולג | אף אחת | **לא** |

לפי קריאת הקוד, בסבב 3 ההתנהגות של `drop_alone_short` ושל `elsewhere_alone` עם None נכונה לקריאה הבודדת. `moved` שומר רק את המקומות, לפני הסינון של `elsewhere_alone`. אבל אין בדיקה שמחזיקה את ההתנהגות הזו.

#### 3. ordinal כפול: הספר מכוסה רק כשיש עמודה
BODY כותב שלא נמצאה דרך פשוטה ליצור ordinal כפול. דרך כזו קיימת: מוסיפים את אותו ספר פעמיים (`add_books` פעמיים), כי `add_text_book` לא מוחק לפני ההוספה. הבדיקה בנספח ב עושה בדיוק את זה, עם ספר אישי שיש לו עם הסט רק כותרות-לבד:

| | פעם אחת | פעמיים, עם עמודה | פעמיים, בלי עמודה |
|---|---|---|---|
| סבב 2 (`2779026`) | לא מכוסה | לא מכוסה | לא מכוסה |
| סבב 3 | לא מכוסה | **מכוסה** (כמו בבסיס, כמו שכתוב ב-BODY) | לא מכוסה |

- `book(name)` מחליף את `locate(first)` כמו שתואר, והבדיקה (החלק עם העמודה) מבחינה בין סבב 2 לסבב 3.
- אבל ההתנהגות לא עקבית: בלי העמודה, המועמדים מחושבים מ-`BookLines` עצמו, שמחזיק מסמך אחד לכל ordinal. לכן אין שם מועמד "לא מוחזק".
- בספר אישי שהוכנס פעמיים, עם עמודה, #7318 חוזר לאותו ספר.
- זה מקרה קצה, והבחירה ב"מכסה" שמרנית. לכן אני מציין את זה רק לשם ההחלטה.

#### 4. התיעוד: "אל תשמור" ו"שמור לפי setKey" באותה פסקה
העדכון ב-README:382, ‏API:541–545 וה-doc של `semantic_covered_books` (search_engine.rs:8160–8162) אומר שהמנוע לא שומר תשובה מטקסט לא קריא. אבל אותה פסקה ממשיכה: "cache the answer by `setKey`". האפליקציה לא יכולה לדעת שהתשובה הייתה זמנית, כי אין לכך דגל.
- ב-BODY ובפסקה "להחלטת המתחזקים" ב-VERDICT זה מוזכר, אבל לא בתיעוד עצמו.
- כדאי לכתוב בתיעוד במפורש: לקרוא רק אחרי `configureUserBooksLineSource`. או להחזיר דגל.

## מה אומת

### ממצאי סבב 2
| ממצא | סבב 2 + בדיקות סבב 3 (`2779026`) | סבב 3 (`2392c80`) |
|---|---|---|
| 1. נספח א (`an_answer_from_unreadable_text_is_not_kept_once_the_text_can_be_read`), הועתק כמו שהוא (רק rustfmt) | **נכשלת** | עוברת |
| 1. תרחישי QA: כיסוי בזמן שלא קריא ואחר כך קריא (`production` ו-`anchor`) | **נכשלות** | עוברות |
| 2. תיעוד `semanticCoverage`, `books_covered` ו-doc של `semantic_coverage` | — | עודכנו ונכונים (README:381, ‏API:529–531, ‏search_engine.rs:1005, 8088) |
| 3. `keyed_alone_short_is_exactly_a_key_of_the_line_alone` (5 מתכונים × 12 שכנים × 3 סידורים) | **נכשלת**: `"׃" in ["<h2>פרשת נשא</h2>", "׃"], normalization 4` | עוברת. `semantic_keys::tests`: ‏16/0 |
| 4. ordinal כפול, עם עמודה (נספח ב) | **לא מכוסה** | מכוסה. ראו ממצא 3 |

### מה כל קורא עושה עם None
| קורא | התנהגות בסבב 3 | נשמר משהו? |
|---|---|---|
| `coverage` | `any(answer != Some(true))`: None מכסה, לקריאה הזו בלבד | לא. `alone` שומר רק `Some`. בדיקות `*_covered_while_unreadable` עוברות |
| `drop_alone_short` | ההגעה נשארת, `known=false`, ו-`remember_arrivals` לא נקרא | **כן**: ה-`ScanPlan` נשמר ב-`ResolverCache` (ממצא 1) |
| `elsewhere_alone` | `== Some(true)`: None לא מדולג | לא. `moved` שומר מקומות לפני הסינון |

None לא מסתיר ספר באף קורא, וזה מוחזק ב-M2 בכיסוי. רק בתכנון הוא מכסה בטעות, לאורך זמן, וזה ממצא 1.

### הכלל החדש: `embedded_text` של החלון שווה לזה של השורה לבדה
- **בסיידקאר** (`chunker.rs:297`): `embedded_text` הוא `anchored_text`, "the first window, the key an index's column holds". `anchored_text` מחזיר None כשהשורה עצמה קצרה מ-`min_embeddable_chars`, וגם כשהנרמול מרוקן אותה. לכן הכלל הוא המפתח עצמו.
- **הבדיקה של ה-PR:** ה-oracle שלה (`ChunkKey::of(embedded_windows_with_notes(..)[0].text)`) שקול לכלל.
- **קיצור הדרך "שכן עם מפתח בעמודה ⇒ לא לבד" (`Some(false)`):** העמודה משמשת רק כש-`chunking.anchor().identity() == production_chunking().anchor().identity()`. ‏`anchor()` שומר את ה-normalization, כך שזה רק nv=1, בלי נרמול. שם שכן עם מפתח מוסיף ‎≥5‎ תווים, והקיצור מדויק. ב-Daas וב-Pardes אין עמודה.

### השינוי ב"סוף" (3 תווים) כבר לא "לבד"
- **נכון:** `anchored_text` מחזיר None כשהשורה עצמה קצרה מ-5 תווים, בלי קשר לשכנים. כל חמשת המתכונים יורשים `min_embeddable_chars: 5` מ-`production_chunking()`. לכן "סוף" אף פעם לא ממופתח, אין לו ערך בעמודה, ואין לו מפתח מחושב.
- **לא מסתיר רגרסיה:** שלושת הקוראים שואלים רק על שורות שנמצאו לפי מפתח: מועמדי כיסוי מהעמודה, הגעות מערכי הסט ופגיעות לפי מפתח. שורה בלי מפתח לא מגיעה אליהם, ולכן התשובה עליה לא משפיעה.
- **מה ההבדל בין הכללים:** הוא מופיע רק בשורות שלא ממופתחות. אצל שורות ממופתחות שני הכללים מסכימים, חוץ מהשכנים שהנרמול מוחק (Daas), ושם הכלל החדש הוא המדויק.
- **הבדיקה הקיימת:** ממשיכה לבדוק את 3 הכותרות שלבד, ובכל `keyed_chunkings` גם שהמפתח של כל שורה שנקבעה "לבד" הוא המפתח שלה לבדה.

### בדיקות סטטיות וייחוס
- `git diff 14ebd78c2 2392c80 -- rust/src/semantic_keys.rs | grep -c '^-[^-]'` = **0**. גם `Cargo.toml` ו-`Cargo.lock` לא השתנו, וב-`search_engine.rs` השתנו רק שורות `///`.
- הפניות `Otzaria/otzaria#7318`:

  | קובץ | מספר |
  |---|---|
  | `semantic_keys.rs` | 4 |
  | `semantic_resolver.rs` | 1 |
  | `search_engine.rs` | 1 |
  | בדיקות | 5 |

  אין `Issue #7318`.
- **ייחוס:**
  - המחבר וה-committer של ששת הקומיטים ושל `532cfa74af` (prbody) הוא `dudua99 <99@9900.co.il>`.
  - חיפוש של `co-authored|claude|anthropic|openai|chatgpt|gpt|codex|copilot|\bAI\b|🤖|generated with` בפאצ'ים, ב-BODY וב-VERDICT לא מצא כלום (exit 1).

## מדידות: בסיס מול סבב 2 מול סבב 3
השיטה כמו בסבב 2: dev build, ‏semantic-mock, Windows, באותה מכונה ובאותה הרצה.
- לכל צד הרצתי 3 פעמים את `short_lines_alone_timing` של ה-PR (בבסיס הועתקה) ו-3 פעמים את נספח ב של סבב 2 (`qa7318_timing_fresh_sessions`).
- כל תא הוא חציון של 6 דגימות, והטווח בסוגריים. בשורה "אחרי מסונן" יש 9 דגימות.
- כל "ראשון" נמדד בסשן חדש.

| מה נמדד | בסיס 14ebd78 | סבב 2 (88c46f2) | סבב 3 (2392c80) | סבב 3/בסיס | סבב 3/סבב 2 |
|---|---|---|---|---|---|
| חיפוש לא מסונן, ראשון | 498ms (465–516) | 537ms (504–612) | 551ms (529–650) | ‎1.11‎ | ‎1.03‎ |
| מסונן לספר ב (אין משותף), ראשון | 200ms (194–234) | 201ms (187–203) | 196ms (191–204) | ‎0.98‎ | ‎0.98‎ |
| מסונן לספר א (3000 כותרות בסט), ראשון | 336ms (321–392), **10 תוצאות** | 342ms (337–390), 0 | 352ms (343–369), 0 | ‎1.05‎ | ‎1.03‎ |
| `semantic_covered_books`, ראשון | 34ms (29–36) | 86ms (79–97) | 90ms (84–106) | **‎2.67‎** | ‎1.05‎ |
| `semantic_covered_books`, חוזר | 36ms (35–36) | 49ms (49–57) | 50ms (49–52) | ‎1.39‎ | ‎1.02‎ |
| `semantic_covered_books` אחרי מסונן לספר א | 36ms (32–37) | 50ms (48–51) | 49ms (42–71) | ‎1.37‎ | ‎0.99‎ |
| חיפוש שני (במטמון): לא מסונן / ספר ב | 2.9 / 0.5ms | 2.7 / 0.5ms | 2.7 / 0.5ms | ללא שינוי | ללא שינוי |

- **מול VERDICT ו-BODY:**
  - "+5–13% בחיפושים מול סבב 2": כאן נמדד ‎−2%‎ עד ‎+3%‎, כלומר בתוך הרעש. במכונה הזו לא ראיתי את התוספת של `embedded_text`.
  - "covered ראשון 61.8 מול 56.6": שם ‎+9%‎, כאן ‎+5%‎.
- **מול הבסיס:**
  - החיפושים בטווח של ‎0.98–1.11‎, והחיפוש הלא מסונן ‎+11%‎ כבר בסבב 2.
  - הכיסוי הראשון פי 2.7 (בסבב 2 נמדד פי 2.4).
  - הכיסוי החוזר יקר בכ-14ms מהבסיס, שהם פי 1.4. ב-BODY כתוב "~10ms".

## פקודות ותוצאות

### בדיקות ממוקדות (`--features semantic-mock`; בדיקות עם ספר אישי עם `--test-threads=1`)
| פקודה | עברו/נכשלו/ignored | הערה |
|---|---|---|
| `--lib semantic_keys::tests` על `2779026` (סבב 2 + בדיקות סבב 3) | 15/**1**/0 | נכשלת `keyed_alone_short_is_exactly_a_key_of_the_line_alone`, ב-Daas `"׃"` |
| `--lib semantic_keys::tests` על `2392c80` | 16/0/0 | |
| `--test semantic_artifact`, כל הקובץ + בדיקות ה-QA, על `2779026` | 89/**7**/1 | נספח א, נספח א החדש, ‏`anchor_{covered,filtered,unfiltered}`, ‏`production_covered`, ordinal כפול |
| אותו דבר על `2392c80` | 93/**3**/1 | נספח א החדש, ‏`anchor_filtered`, ‏`anchor_unfiltered` (ממצא 1) |
| בדיקות ה-QA + התיקון המוצע (`qa_fix_unknown_plan_not_cached.diff`) | 8/1/0 | הכשלון היחיד הוא בדיקת ה-ordinal הכפול בגרסה שבודקת גם בלי עמודה (ממצא 3) |
| נספח א החדש: ענף / עם התיקון | 0/**1** / 1/0 | |
| מוטציות M1–M5 (`mutation_M*.diff`), כל הקובץ | M1 90/6, ‏M2 92/4, ‏M3 96/0, ‏M4 93/3, ‏M5 93/3 | ממצא 2 |
| M4 + התיקון המוצע | 2/**3** | נספח א החדש הורג את M4 |

### התאמה ל-`rust-quality.yml`: ענף מול בסיס
- כל ההרצות עם `--manifest-path rust/Cargo.toml --locked`, וכל `cargo test` עם `--no-fail-fast`.
- הספירות הן עברו/נכשלו/ignored, בסכום על כל ה-targets.
- **הבסיס `14ebd78` לא הורץ שוב.** הערכים שלו מסבב 2, מהיום, באותה מכונה, באותו toolchain ובאותן פקודות. הבסיס לא השתנה מאז.

| שלב ב-CI | ענף `2392c80` | בסיס `14ebd78` (סבב 2) |
|---|---|---|
| `cargo fmt --all -- --check` | exit 0 | exit 0 |
| `clippy --all-targets` (default) | exit 0. ‏lib: 4 אזהרות, ‏lib test: 10. אותם קבצים ואותה ספירה כמו בבסיס | exit 0. ‏4 ו-10 |
| `clippy --all-targets --features semantic-mock` | exit 0. ‏4 ו-8, זהה לבסיס | exit 0. ‏4 ו-8 |
| `check --lib --features semantic-integration` | exit 0 | exit 0 |
| `test --all-targets` (default) | exit 0. **1278/0/42** (lib ‏1225/0/36) | exit 101. **1273/2/42** (lib ‏1220/2/36). נכשלו `lexical_checkpoint_tests::a_cancel_mid_scan…` ו-`query_plan_tests::callers_waiting…`, שניהם flaky שקיימים מראש |
| `test --all-targets --features semantic-mock` | exit 0. **1652/0/49** (lib ‏1422/0/42, ‏`semantic_artifact` ‏87/0/1) | exit 101. **1644/1/48** (lib ‏1418/1/42, ‏`semantic_artifact` ‏83/0/0). נכשלה `a_cancel_mid_scan…` (flaky) |
| `clippy --all-targets --features semantic-onnx` | exit 0. ‏4 ו-8 | לא הורץ |
| `test --all-targets --features semantic-onnx` | exit 0. **1392/0/53** (lib ‏1328/0/41) | לא הורץ |

**ההפרש בין הענף לבסיס תואם את מה שה-PR מוסיף:**
- ב-default: עוד 3 בדיקות ב-lib, שלוש בדיקות היחידה ב-`semantic_keys`.
- ב-mock: עוד 3 ב-lib ועוד 4 ב-`semantic_artifact`. בנוסף, `short_lines_alone_timing` מסומנת `#[ignore]`.
- ב-VERDICT: ‏mock ‏1649/0/49 מול 1642/0/48 (‎+7‎ ועוד ignored אחד), ו-default ‏1275 מול 1272 (‎+3‎). זה אותו הפרש.
- המספרים המוחלטים כאן גבוהים בשלוש, כמו בסבב 2.

**flaky:** בהרצות של הענף אף flaky מוכר לא נכשל: לא `a_cancel_mid_scan…`, לא `whole_book_range…` ולא `callers_waiting…`. אבל הבדיקה החדשה של נספח א יוצרת flaky חדש באותו תהליך, ו-0007 מתקן אותו (ראו "הסדרה הסופית", ‏(b)).

## אי-דיוקים ב-BODY.md וב-VERDICT.md
- "בתכנון (`drop_alone_short`): ההגעה נשארת, וה-arrivals של הספר לא נשמרים ב-view (`remember_arrivals`), כדי שהתשובה הזו לא תישאר לחיפושים הבאים". ‏VERDICT אומר את אותו דבר. זה נכון לגבי ה-view, אבל התכנון עצמו נשמר ב-`ResolverCache` (ממצא 1).
- "לא מצאתי דרך פשוטה ליצור ordinal כפול בבדיקה": אפשר להוסיף את אותו ספר פעמיים (נספח ב). ההתנהגות "מכסה כמו קודם" חלה רק עם עמודה (ממצא 3).
- "+5–13% על החיפושים מול סבב 2": כאן ‎−2%‎ עד ‎+3%‎. זה לא שגוי, אבל לא שוחזר.
- "כיסוי חוזר עדיין יקר ב-~10ms מהבסיס": כאן כ-14ms.
- "לא הורץ: semantic-onnx": כאן הורץ בענף (ראו הטבלה).
- המוטציה של נספח א ("כשה-resolver שומר שוב גם תשובה לא ידועה, היא נכשלת"): מאומתת (M1).
- ספירות הבדיקות, הנרמול ב-Daas, "סוף" ו-`book(name)`: מאומתים.

**ב-VERDICT הסופי (9 פאצ'ים):**
- "מוטציה ששורדת: ביטול השמירה המותנית של arrivals ב-drop_alone_short. אפשר להגיע לזה רק במרוץ ... כי תכנון על טקסט לא קריא נכשל קודם. לא חוסם.": **שגוי.** זה נכון רק לסט עם חלונות. בסט anchor עם עמודה התכנון לא נכשל ונשמר בכל הרצה, בלי מרוץ (ממצא 1).
- "READY": לא מסכים, בגלל ממצא 1.
- 0007, "9 מ-30 בזוג": כאן 16 מ-20 בזוג. הכיוון נכון, והבעיה חמורה יותר.
- 0007, "אחרי התיקון: 0 מ-30": כאן 0 מ-20. מאומת.
- "נספח א נכשל במוטציה (שמירת None כ"לא לבד"), גם אחרי ההעברה לתהליך נפרד": מאומת (M1 על `44ef178`).
- 0009, "ההתנהגות לא השתנתה": מאומת, בקוד ובבדיקות ה-QA.
- המספרים של 0009 (Linux): היחס בין 6 ל-9 פאצ'ים שוחזר כאן (פי 4 בערך). מול הבסיס לא נמדד.

## מה לא נבדק ולמה
- **המסלול התאורטי ב-Meivin** (discovery שהצליח או `Known::Unlooked` שנשאר מתכנון שבוטל, ואחריו Busy): לא שוחזר. הוא דורש תזמון של Busy או של ביטול בין שתי קריאות באותו תכנון.
- **כמה סטי anchor קיימים בשטח:** לא נמצא מידע באפליקציה המקומית.
- **הבסיס ב-CI:** לא הורץ מחדש. השתמשתי בתוצאות מסבב 2, מהיום, מאותה מכונה.
- **release, קורפוס אמיתי ו-Linux:** לפי ההנחיה.
- **שאר ה-jobs של `rust-quality.yml`:** ‏headless core, ‏32-bit, ‏indexing ב-release ו-flutter-bridge. בסבב 2 ה-core עבר, וסבב 3 לא משנה API, תלויות או features.
- **התיקון המוצע:** בדקתי אותו רק בבדיקות ה-QA (8/1, והכשלון הוא ממצא 3) ומול M4 (2/3). לא הרצתי איתו את כל `semantic_artifact`, את בדיקות היחידה של ה-resolver או את ה-CI. הוא גם לא מפורמט: שורה אחת ארוכה מ-100 תווים.
- **בסדרה הסופית, בגלל הסוללה:** המחשב היה על סוללה מ-23:14:45 (Kernel-Power 105, ‏`AcOnline=false`, ‏89%). בסביבות 23:57 המעבד ירד ל-1.1GHz, ובשעה 00:11 נשארו 20%. עצרתי את העבודה הכבדה ולא הרצתי:
  - את ה-CI על 9 הפאצ'ים (`ci9.sh`), חוץ מ-fmt.
  - את המדידה של 9 הפאצ'ים מול הבסיס (`s9_timing2.sh`, לסירוגין).
  - את הבדיקה של ה-pool עם מנוע שני (`s9_pool2.sh`).
  - את נספח א בדפוס של 0007 (`s9_blocker_iso.sh`), ואת כל `semantic_artifact` ובדיקות ה-resolver עם התיקון המוצע (`s9_fix.sh`).
  - `s9_rest.sh` מריץ את כל אלה ברצף, ו-`run.sh` מחכה בכל שלב לחשמל. ה-verdict לא תלוי בהם: ממצא 1 משוחזר בכל הרצה, ו-0007–0009 לא נוגעים בקוד שלו.

## קבצים זמניים
- כל בדיקות ה-QA, המוטציות והתיקון הזמני הוסרו מה-worktree.
- ה-diffs, הבדיקות והלוגים נמצאים ב-`<local path>`:
  - `blocker_test.rs.txt`: נספח א, הגרסה שהורצה. ‏`blocker_test_iso.rs.txt`: נספח א בדפוס של 0007.
  - `qa_dup_test.rs.txt`: נספח ב.
  - `qa_tests.rs.txt` ו-`qa_tests_all.diff`: תרחישי ה-QA.
  - `qa_fix_unknown_plan_not_cached.diff`: התיקון המוצע.
  - `mutation_M1…M5*.diff`.
  - `timing_table.py` ו-`timing_table.txt`.
  - הסקריפטים (`run.sh`, ‏`ci.sh`, ‏`r2check.sh`, ‏`mutations.sh`, ‏`timing.sh`, ‏`blocker_run.sh`).
  - לסדרה הסופית:
    - `qa9_tests.rs.txt`: בדיקות ה-QA של 0009.
    - `qa9_pool_test.rs.txt`: בדיקת ה-pool, שלא הורצה.
    - `timing_table9.py`, ‏`timing_table10.py`.
    - הסקריפטים: `s9_qa.sh`, ‏`s9_pool.sh`, ‏`s9_iso.sh`, ‏`s9_timing.sh`, ‏`s9_all.sh`, ‏`s9_rest.sh`, ‏`s9_timing2.sh`, ‏`s9_pool2.sh`, ‏`s9_blocker_iso.sh`, ‏`s9_fix.sh`, ‏`ci9.sh`.
  - `logs\`, ‏`prbody\` ו-`prbody9\`.
- את `rust/target` (‏14G) מחקתי בסוף. כדי להריץ את `s9_rest.sh` צריך לבנות מחדש.

---

## נספח א: שחזור ממצא 1 (מוסיפים לסוף `rust/tests/semantic_artifact.rs`; ‏`--features semantic-mock`)
- **בענף `2392c80`** הבדיקה נכשלת: `left: ([3 כותרות של uid:1], [3 כותרות של uid:1])`, ‏`right: ([], [])`.
- **עם `qa_fix_unknown_plan_not_cached.diff`** היא עוברת.
- היא משתמשת רק בעזרים שכבר קיימים בקובץ.
- היא משנה את `configure_user_books_line_source`, שהוא גלובלי לתהליך. לכן, כמו הבדיקה של 0007, הגוף שלה רץ בתהליך נפרד, וה-wrapper בודק שהוא עבר.
- **מה הורץ:** הגוף, באותו תהליך עם `--test-threads=1`. הוא נכשל ב-`2392c80` וב-`44ef178`, ועבר עם התיקון על `2392c80`. הגרסה עם ה-wrapper לא קומפלה (ראו "מה לא נבדק").

```rust
/// Otzaria/otzaria#7318: a search made while a personal book's text cannot be read plans with
/// its headings as "not alone", an answer for that call only. Under a legacy anchor-family set
/// with the `chunkKey` column, whose plans do not read text to discover windows, the plan must
/// not be kept: once the text can be read, a filtered and an unfiltered search answer as a fresh
/// engine does, not with the personal book's headings.
#[test]
fn a_plan_made_while_the_text_cannot_be_read_is_not_kept() {
    // It configures the process-wide personal-books line source, so it runs in a process of
    // its own, as an_answer_from_unreadable_text_is_not_kept_once_the_text_can_be_read does.
    let name = "a_plan_made_while_the_text_cannot_be_read_in_a_process_of_its_own";
    let output = Command::new(std::env::current_exe().unwrap())
        .args(["--ignored", "--exact", name, "--test-threads=1"])
        .output()
        .unwrap();
    let report = format!(
        "{}{}",
        String::from_utf8_lossy(&output.stdout),
        String::from_utf8_lossy(&output.stderr)
    );
    assert!(output.status.success(), "{report}");
    assert!(report.contains("1 passed"), "{report}");
}

#[test]
#[ignore = "run alone by a_plan_made_while_the_text_cannot_be_read_is_not_kept"]
fn a_plan_made_while_the_text_cannot_be_read_in_a_process_of_its_own() {
    use search_engine::api::search_engine::configure_user_books_line_source;
    const CHUMASH: &str = "/books/chumash.txt";
    const UID: &str = "uid:1";
    let rows = [
        "<h1>חומש במדבר</h1>",
        "",
        "<h2>פרשת במדבר</h2>",
        "",
        "<h3>אות א</h3>",
        "השפע הבא מן המקור הראשון טוב יותר מן השפע העובר דרך אמצעי",
        "<h2>פרשת נשא</h2>",
        "",
        "<h3>אות ב</h3>",
        "ענין אחר לגמרי שאין לו שום וקטור בסט הזה כלל ועיקר",
    ];
    let official = "<h1>חומש במדבר</h1>\n<h2>פרשת במדבר</h2>\n<h3>פרק א</h3>\n\
                    וידבר יהוה אל משה במדבר סיני באהל מועד באחד לחדש השני\n\
                    <h2>פרשת נשא</h2>\n<h3>פרק ד</h3>\nנשא את ראש בני גרשון גם הם לבית אבתם למשפחתם";
    let db_dir = TempDir::new().unwrap();
    let db = db_dir.path().join("user_books.db");
    {
        let conn = rusqlite::Connection::open(&db).unwrap();
        conn.execute_batch(
            "PRAGMA journal_mode=WAL;
             CREATE TABLE line (id INTEGER PRIMARY KEY AUTOINCREMENT, bookId INTEGER NOT NULL,
                                lineIndex INTEGER NOT NULL, content TEXT NOT NULL, heRef TEXT,
                                tocEntryId INTEGER);
             CREATE INDEX idx_line_book_index ON line(bookId, lineIndex);
             CREATE TABLE zstd_dict (id INTEGER PRIMARY KEY, dict BLOB NOT NULL);",
        )
        .unwrap();
        for (index, row) in rows.iter().enumerate() {
            conn.execute(
                "INSERT INTO line (bookId, lineIndex, content) VALUES (1, ?1, ?2)",
                rusqlite::params![index as i64, row],
            )
            .unwrap();
        }
    }
    let mut books = default_books();
    books.push(("חומש", "/מקרא/חומש", CHUMASH, 2, official.to_string()));
    let library = build_library_under(&books, false, production_chunking().anchor());
    // The personal book's hits; a search that fails while the text cannot be read has none.
    let personal = |engine: &SearchEngine, facets: &[&str]| -> Vec<(String, String)> {
        engine
            .search_semantic(
                "פרשת נשא".to_string(),
                facets.iter().map(|facet| facet.to_string()).collect(),
                10,
                0,
                SemanticLexicalMode::Exact,
                0,
                SemanticRetrievalMode::SemanticOnly,
                None,
                false,
                false,
                None,
                &SemanticCancellationToken::new(),
                None,
            )
            .unwrap()
            .results
            .into_iter()
            .filter(|hit| hit.file_path == UID)
            .map(|hit| (hit.file_path, hit.snippet_html))
            .collect()
    };
    let db_path = db.to_string_lossy().into_owned();
    // Readable while indexing, so the book keeps its text in the database.
    configure_user_books_line_source(Some(db_path.clone())).unwrap();
    let mut engine = library.engine();
    engine.open_semantic_artifact(library.input()).unwrap();
    engine
        .add_text_book(
            "ספר אישי".to_string(),
            "/אישי".to_string(),
            UID.to_string(),
            rows.join("\n"),
            None,
            TextStorage::LibraryDb,
            None,
            None,
        )
        .unwrap();
    engine.commit().unwrap();
    // Unreadable for a moment (not configured yet, busy, failed): a filtered and an unfiltered
    // search are made, and plan.
    configure_user_books_line_source(None).unwrap();
    personal(&engine, &["/אישי"]);
    personal(&engine, &[]);
    configure_user_books_line_source(Some(db_path)).unwrap();
    let after = (personal(&engine, &["/אישי"]), personal(&engine, &[]));
    let fresh = library.engine();
    fresh.open_semantic_artifact(library.input()).unwrap();
    let expected = (personal(&fresh, &["/אישי"]), personal(&fresh, &[]));
    configure_user_books_line_source(None).unwrap();
    assert_eq!(expected, (Vec::new(), Vec::new()));
    assert_eq!(after, expected);
}
```

## נספח ב: הצעה לבדיקה של `book(name)`: ספר שכל ordinal שלו כפול
- **ב-`2392c80` וב-`44ef178`:** עוברת עם עמודה, ונכשלת בלי עמודה (`twice` בלי `personal.txt`). ראו ממצא 3.
- **בסבב 2:** נכשלת גם עם עמודה.
- אם ההחלטה היא שהספר יכוסה רק עם עמודה, או שלא יכוסה כלל, צריך לשנות את ה-assert השני בהתאם.

```rust
/// Otzaria/otzaria#7318: a book whose lines are indexed twice (added again without deleting it
/// first) holds each ordinal twice, and its lines keep one document of each. Coverage finds the
/// book by its name, not through its first candidate: the book is covered as the base covers
/// it, not skipped. A book whose only lines with the set are headings alone, held once,
/// covers nothing.
#[test]
fn qa7318c_a_book_holding_each_ordinal_twice_is_covered_as_before() {
    const CHUMASH: &str = "/books/chumash.txt";
    const PERSONAL: &str = "/books/personal.txt";
    let official = "<h1>חומש במדבר</h1>\n<h2>פרשת במדבר</h2>\n<h3>פרק א</h3>\n\
                    וידבר יהוה אל משה במדבר סיני באהל מועד באחד לחדש השני\n\
                    <h2>פרשת נשא</h2>\n<h3>פרק ד</h3>\nנשא את ראש בני גרשון גם הם לבית אבתם למשפחתם";
    let personal = "<h1>חומש במדבר</h1>\n\n<h2>פרשת במדבר</h2>\n\n<h3>אות א</h3>\n\
                    השפע הבא מן המקור הראשון טוב יותר מן השפע העובר דרך אמצעי\n\
                    <h2>פרשת נשא</h2>\n  \n<h3>אות ב</h3>\n\
                    ענין אחר לגמרי שאין לו שום וקטור בסט הזה כלל ועיקר";
    for without_column in [false, true] {
        let mut books = default_books();
        books.push(("חומש", "/מקרא/חומש", CHUMASH, 2, official.to_string()));
        let library = build_library_of(&books, without_column);
        let mut engine = library.engine();
        engine.open_semantic_artifact(library.input()).unwrap();
        let covered = |engine: &SearchEngine| {
            engine
                .semantic_covered_books(
                    dir_string(&library.vectors),
                    &SemanticCancellationToken::new(),
                )
                .unwrap()
                .file_paths
        };
        let book = ("ספר אישי", "/אישי", PERSONAL, 3, personal.to_string());
        add_books(&mut engine, &[book.clone()]);
        let once = covered(&engine);
        add_books(&mut engine, &[book]);
        let twice = covered(&engine);
        eprintln!("QA3 dup without_column={without_column}: once={once:?} twice={twice:?}");
        assert_eq!(
            once,
            [BERACHOT, CHUMASH, GENESIS].map(str::to_string),
            "once, without column: {without_column}"
        );
        assert_eq!(
            twice,
            [BERACHOT, CHUMASH, GENESIS, PERSONAL].map(str::to_string),
            "twice, without column: {without_column}"
        );
    }
}
```
