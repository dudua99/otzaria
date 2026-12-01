# #5538 ביצועי PDF: תוכנית מקצה לקצה לשיפור pdfrx ואוצריא — CPU, זיכרון, רינדור וחיפוש
filed: 2026-11-19 by yom-chadash | labels:  | assigned: palmoni5,yom-chadash | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

**סטטוס מאומת — סבב בדיקה שלישי, 28 בנובמבר 2026 (UTC):** הסוקר הראשי ושלושה סוכנים בדקו מחדש את קוד החבילה, התלות שאוצריא צורכת, מיזוגים, CI ושחזורים. **39 המשימות המקוריות המסומנות קיימות כמימוש; ארבע נותרו חלקיות: M01, M02, Q02, S02.** נוספו בסוף גוף ה־issue **עשר משימות המשך T01–T10**, ובהן השלמת מסלול נוסף של E11. אין לפתוח מחדש מימושים שכבר קיימים רק משום שנדרש כיסוי נוסף.

**השדרוג כבר הושלם:** [אוצריא #6126](https://github.com/Otzaria/otzaria/pull/6126) מוזג; [ה־lockfile](https://github.com/Otzaria/otzaria/blob/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab/pubspec.lock#L1359-L1394) נועל `pdfrx 3.2.0`, `pdfrx_engine 0.10.0` ו־`pdfium_dart/pdfium_flutter 0.4.4` ל־`Y-PLONI/pdfrx@0ec79a92f9466c64da902acda8c8ed599bf8b7e3`. אוצריא נבדקה ב־`af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab`, עם Flutter 3.47.9 / Dart 3.13.7. קוד production של ה־pin זהה ל־upstream `202dce2c14fe92c2d9103660d535ce92daa8a3d0`; ההבדלים הם SDK/CI/tests/תיעוד. עשרת ה־PRים **#870–#876, #878–#880 מוזגו ב־26 בנובמבר ונכללים בקוד התלות**. CoreGraphics נשאר backend ניסיוני שאינו מנוע האפליקציה הנוכחי.

**מה עדיין פתוח:** M01 — מדידת release/profile של האפליקציה הנוכחית; M02 — מדיניות ושילוב APIs אופציונליים ואימות, לאחר שהאימוץ וה־migration כבר בוצעו; Q02 — מכשירים/מדפסת/שינה ו־release QA; S02 — טיפול אפליקטיבי בדיווחי פונטים מאוחרים, וב־Web גם T05. `#5800/#5865` נסגרו ללא מיזוג; `#5944/#5945` מוזגו.

**אימות בסבב הזה:** 584 מקרי בדיקה קיימים עברו מקומית (194 Node, 192 Dart engine, 198 Flutter), לצד שחזורים חדשים שמאשרים את הפערים. [CI של התלות המדויקת](https://github.com/Y-PLONI/pdfrx/actions/runs/45914105411) ו־[Flutter Tests של אוצריא על ה־HEAD שנבדק](https://github.com/Otzaria/otzaria/actions/runs/46194650993) הסתיימו בהצלחה. אין כאן מדידת האצה כוללת, RSS או FPS של release.

**[דוח הבדיקה: סטטוס, ראיות, מגבלות, תעדוף ותנאי קבלה](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7246854707) · [קוד השחזורים המלא וארכיון הנספח המקורי](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7246848001).** הפתיח הקודם ופרטי M01/M02 הישנים נשמרו בארכיון שבדוח. הסעיפים המקוריים להלן שומרים את מקורות הסבבים הקודמים ומדידותיהם; הקישורים ל־commits ישנים הם הראיות ההיסטוריות של אותם תיקונים.

**משמעות הסימון:** `[x]` = המימוש והבדיקות של המשימה הושלמו. אין פירושו שכל שימוש ב־API או מכשיר נבדק, ואין להסיק אחוז ״שלמות״ מהספירה. הקוד אומץ; החלטות מדיניות, אימות אפליקטיבי ומכשירים נותרים במשימות המפורשות.

## מטרה

להפחית באופן מדיד את זמן פתיחת ה־PDF, ההמתנה לעמוד חד, העבודה המבוזבזת ברינדור ובחיפוש, צריכת המעבד ושיאי הזיכרון של pdfrx ושל השילוב שלה באוצריא — תוך שמירה על חדות, עברית/RTL, בחירה, ניווט, הדפסה ותקינות מסמכים.

זהו **Issue מעקב עם משימות נפרדות וקריטריוני קבלה**, בעקבות בדיקה מקבילה של שלושה סוכני סקירה ובדיקת אינטגרציה ואימות נוספת. אין כאן הבטחה ל״שלמות״ או לשיעור האצה שטרם נמדד. סגירתו צריכה להתבסס על תיקונים, בדיקות ותוצאות השוואתיות, ולא על סיום רשימת רעיונות.

## בסיס הסריקה המקורית — 19 בנובמבר 2026 (היסטורי; הסטטוס העדכני בראש ה־issue)

| רכיב | הגרסה שנבדקה |
|---|---|
| upstream espresso3389/pdfrx | [7bc7928882e4f445e21af9860d42f88e68816102](https://github.com/espresso3389/pdfrx/commit/7bc7928882e4f445e21af9860d42f88e68816102), הכנת pdfrx 3.0.3 |
| האפליקציה Otzaria/otzaria | [5f36632113ff87425de525b009f7b1125d75fb2c](https://github.com/Otzaria/otzaria/commit/5f36632113ff87425de525b009f7b1125d75fb2c), ענף dev |
| חבילת Git שאוצריא צורכת בפועל | [Otzaria/pdfrx@f8f29ee20d8cd895122fccba35439f888a9135e8](https://github.com/Otzaria/pdfrx/commit/f8f29ee20d8cd895122fccba35439f888a9135e8); pdfrx 2.12.1, engine 0.9.2, pdfium_dart 0.4.2; pdfium_flutter 0.4.2 ממקור hosted |
| הפרסומים שאומתו ב־pub.dev | pdfrx 3.0.3, pdfrx_engine 0.9.5, pdfium_dart/pdfium_flutter 0.4.4 |
| פער SDK מהותי | upstream דורש Flutter ≥3.50 ו־Dart ≥3.14; תהליכי הבנייה באוצריא מוצמדים כעת ל־Flutter 3.47.7 |

מקורות: [תלות pdfrx](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/pubspec.yaml#L59-L67), [overrides](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/pubspec.yaml#L218-L228), [lockfile](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/pubspec.lock#L1351-L1386), [דרישות upstream](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/pubspec.yaml#L1-L23), [SDK ב־CI של אוצריא](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/.github/workflows/flutter_tests.yml#L119-L127), [פרסום pdfrx](https://pub.dev/packages/pdfrx), [API של pdfrx_engine](https://pub.dev/api/packages/pdfrx_engine), [API של pdfium_dart](https://pub.dev/api/packages/pdfium_dart), [API של pdfium_flutter](https://pub.dev/api/packages/pdfium_flutter).

**כיסוי:** widgets/layout/rendering/cache; native PDFium/FFI/worker ולייפסייקל; WASM והתקשורת עם ה־worker; HTTP/range/disk cache; טקסט, חיפוש, בחירה וקישורים; export/assembly; backend הניסוי CoreGraphics; אריזה, CI ומסלולי אוצריא.

**רמת הראיות:**

- **שוחזר:** 12 בדיקות Node הקיימות עברו. ארבע בדיקות אבחוניות נוספות הורצו על שני ה־SHAs של pdfrx: דליפת הקצאת input ב־WASM אמיתי; Promise שנותר pending אחרי שגיאת Worker באמצעות mock; המשך שימוש ב־availability אחרי close במסלול range באמצעות mocks; הפעלת assemble חוזרת ב־WASM אמיתי.
- **ממצא קוד:** התנאים, ההקצאות והסיבוכיות המפורטים להלן אומתו במקור. כאשר לא הורץ Flutter, זה מצוין.
- **ניסוי ביצועים מוצע:** tile reuse, שינוי מסלול חיפוש/העברות ותקצוב מסתגל מחייבים מדידת לפני/אחרי; אין להם מספרי שיפור מוכחים בסקר הזה.
- **לא הורצו כאן:** Flutter/Dart analyze/tests, אפליקציית אוצריא, פרופיל native/GPU או מטריצת מכשירים. SDK של Flutter/Dart אינו מותקן בסביבת הבדיקה. אין להסיק מהצלחת בדיקות Node על תקינות שאר הפלטפורמות.

## עבודה קיימת שיש לשמר ולחבר אליה

הקוד כבר כולל אינדקס מרחבי לעמודים, טעינה ורינדור הדרגתיים ב־native, תעדוף עמודים נראים, ביטול עבודות, תקציב תמונות משותף עם reservations, מטמון טקסט מוגבל, תוצאות חיפוש קלות יותר והשהיית עבודה במציג מוסתר. באוצריא כבר קיימים תקציב משותף של 96 MiB לחלון, 48 MiB לטאב המחולקים בין מציגי PDF, sizing מותאם למסך, השהיית partial של 120 ms ופינוי בעת הסתרה/לחץ זיכרון. אלה נקודות מוצא, לא משימות להוסיף מחדש.

התקציב הוא **אומדן תמונות וחוצצים**, לא תקרת RSS של התהליך. תמונות pinned יכולות לחרוג ממנו; הוא אינו כולל אוטומטית את כל ה־Dart heap, זיכרון PDFium, פונטים, טקסט, buffers אחרים או כל החלונות. לתצוגת ההדפסה קיים גם תקציב נפרד.

מקורות: [חוזה התקציב](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_image_cache_budget.dart#L6-L9), [96 MiB](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/lib/pdf_book/utils/pdf_image_budget.dart#L1-L12), [תקציב וסקלת תצוגה](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/lib/pdf_book/utils/pdf_rendering_policy.dart#L13-L40), [השהיית partial](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/lib/pdf_book/view/pdf_book_screen.dart#L1350-L1363), [lifecycle ופינוי](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/lib/pdf_book/view/pdf_book_screen.dart#L4130-L4165), [תקציב הדפסה נפרד](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/lib/printing/print_preview_controller.dart#L14-L26).

- **#5018** כבר מרכז את המעבר לחבילות הרשמיות. צריך לרענן אותו מול הפרסומים וה־SDK הנוכחיים; בדיקות ה־debug ההיסטוריות שבו אינן אישור אוטומטי ל־3.0.3.
- **#4527** כבר מרכז את זהות PDFium ו־ABI/סנכרון מול printing ב־Linux. יש לחבר אליו את שער האינטגרציה, ולא לפתוח מסלול כפול.
- [espresso3389/pdfrx#820](https://github.com/espresso3389/pdfrx/pull/820), המוזכר כהמתנה ב־pubspec של אוצריא, **כבר מוזג**. עצם המיזוג אינו מחליף בדיקת migration.
- #3491, #4175 ו־#3579 מספקים תרחישי גלילה, המתנה לעמוד וחדות. אין בסקר הזה הוכחה שכל דיווח נגרם מאחד הממצאים להלן.

## סדר עבודה

| שלב | מה מקבלים | עדיפות |
|---|---|---|
| 1 | baseline שניתן לשחזור + CI שמריץ את הרגרסיות הרלוונטיות | תנאי לכל טענת שיפור |
| 2 | אימוץ שיפורים שכבר קיימים upstream ותיקון lifetime/המתנות/שמירה | P1 |
| 3 | הקטנת העבודה והזיכרון בחיפוש, בחירה, קישורים ותזמון | P1–P2 |
| 4 | ניסויי tiles, העברות, streaming ו־CoreGraphics | P2, לפי מדידה |
| 5 | QA באוצריא ובפלטפורמות היעד, גרסאות אמיתיות ו־rollout מבוקר | שער סיום |

P1 כאן מציין משימה בעדיפות גבוהה; הוא אינו טענה שכל מסלול משוחזר בכל מכשיר. סעיפי Web הם חלק מבדיקת החבילה כולה, גם כאשר אוצריא משתמשת ב־native.

## א. מדידה ושילוב השיפורים הקיימים

### M01 — baseline של אוצריא ושל החבילה

- [ ] **להשלים מדידות השוואתיות על האפליקציה וה־pin הנוכחיים.** כלי המדידה וה־scheduler כבר מומשו; [pdfrx#880](https://github.com/espresso3389/pdfrx/pull/880) מוזג ונצרך. תוצאות #5871/#5872/#5873 שייכות לניסויים קודמים ומראות מגמה מעורבת; #5944 מוזג והסיר את הניסוי הקבוע והרצות כפולות. קורפוס אמיתי, חזרות מבוקרות, מדידות profile/release ומטריצת מכשירים עדיין פתוחים. 584 הבדיקות בסבב השלישי ושחזורים סינתטיים אינם תחליף ל־baseline הזה.

כבר קיימים [benchmark לפתיחה/עמודים/קישורים](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/tool/pdf_open_benchmark.dart#L31-L70), [probe של אוצריא](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/tool/perf_probe/pdf_real_file_open_probe.dart#L81-L115) ו־[מדידת פעילות בזמן מנוחה](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/integration_test/pdf_bookview_idle_probe_test.dart#L98-L115). להוסיף זמן לתוכן ראשון **בנפרד** מזמן לתמונה חדה; frame build/raster, CPU time, peak/steady RSS, Dart heap/native allocations, אומדן image/GPU, queue latency, rendered/cancelled pixels, hits/misses/evictions ובקשות/בתים ברשת.

**scheduler native — המימוש הושלם:** [#880](https://github.com/espresso3389/pdfrx/pull/880) הסיר את סריקת הביטול הריבועית בעבודות רגילות; קוד זה נמצא ב־pin הנוכחי. מדידת 50,005,000→0 בדיקות ביטול בתור 10,000 עבודות היא תוצאת הסבב הקודם, לא מדידת עומק תור או CPU של אוצריא. היתרה כאן היא מדידת האפליקציה; compute ארוך שאינו מפנה את העובד מטופל בנפרד ב־T03.

**קבלה:** corpus עם hashes וגרסאות, פקודות לשחזור, build מסוג profile/release, מכשירים ותנאים זהים, cold/warm נפרדים, חימום וחזרות; median/p95/p99 ופיזור. המטריצה מפורטת בסוף. לקבוע ספי רגרסיה אחרי מדידת הרעש. אין להמיר בדיקות debug או counters לאומדן האצה של release.

### M02 — השלמת מדיניות השילוב לאחר שדרוג pdfrx 3.2.0

- [ ] **להשלים מדיניות שימוש ואימות באוצריא לאחר האימוץ שכבר בוצע.** [#6126](https://github.com/Otzaria/otzaria/pull/6126) מוזג; ארבע חבילות ה־PDF נעולות ל־SHA המלא לעיל, עם Flutter 3.47.9 ומנוע Windows המותאם. `layoutStrategy`, מבנה תוצאות החיפוש החדש ותקציב התמונות החדש כבר נצרכים. #5805/#5808/#5944/#5945 מוזגו; #5800 נסגר ללא מיזוג. **אין משימה פתוחה של עצם שדרוג התלות או backport של עשרת ה־PRים האחרונים.**

**היתרה:** למדוד ולבחור מדיניות `useCompactText` (כבוי כברירת מחדל, ויכול להכפיל extraction בחיפוש ראשון צפוף); להחליט אם דרושים maxResults/pagination ובאיזה UX מוצגת תוצאה חלקית; לבדוק את האפליקציה על ה־pin הנוכחי. שינויי חיפוש/צבע שמכריחים עדיין relayout מטופלים ב־T01. דיווחי פונטים מאוחרים שייכים ל־S02; אימוץ API אינו מחליף את חיבורו לצרכן.

**קבלה:** לשמור lockfile אמיתי ו־enforce-lockfile, SDK ומנוע מותאם; לוודא טקסט קנוני/עברית/RTL, כריכה, גדלים מעורבים, עיגון, zoom, selection ו־completeness. להשוות את מדיניות החיפוש על corpus עם ובלי התאמות צפופות לפני הפעלתה כברירת מחדל. counters של layout ל־100/1,000/10,000 עמודים נכללים ב־T01. [הסבר ושחזורים עדכניים](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7246854707); הנימוקים המקוריים למעבר נשמרו בארכיון באותו דוח.

## ב. תיקוני משאבים, המתנות ותקינות

### R01 — פינוי זיכרון בכשל פתיחה ב־WASM

- [x] **להריץ cleanup גם כש־FPDF_LoadMemDocument נכשל, לפני שנוצר docHandle תקין. — P1** **בוצע — מומש ונבדק:** [pdfrx#870](https://github.com/espresso3389/pdfrx/pull/870), מוזג ב־26 בנובמבר 2026. הושלם מסלול URL/full-body ו־HTTP-200 fallback באמצעות בעלות הקלט הרשומה הקיימת; cleanup בכשל טעינה/metadata, סיסמאות חוזרות וקבצים וירטואליים ייחודיים. אותן 15 רגרסיות נכשלות ב־baseline ועוברות בתיקון; ב־50 סיסמאות שגויות לקלט של 1,048,575 בתים: 52,428,750 בתים שנשארו מוקצים ירדו לאפס. אלה מוני הקצאות wrapper, לא RSS. שיפור Web/WASM; קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

במסמך קטן מ־1 MiB מוקצה input buffer; ה־free מועבר כ־onDispose ל־_loadDocument. אם docHandle הוא 0, הפונקציה מחזירה error בלי להפעיל את ה־cleanup. מקורות: [ההקצאה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L1303-L1318), [החזרה בכשל](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L1375-L1387).

**שחזור בפועל:** בקובץ encrypted.pdf הכלול בריפו, 1,328 bytes, חמישה ניסיונות עם סיסמה שגויה ב־WASM המצורף החזירו errorCode 4. ספירת malloc/free ברמת wrapper נשארה 1/2/3/4/5 הקצאות, בהתאמה 1,328/2,656/3,984/5,312/6,640 bytes. אלה הקצאות input חיות, **לא מדידת RSS**. התוצאה זהה בשני ה־SHAs.

**קבלה:** אין input allocation שנשאר אחרי כשל; לכסות סיסמה שגויה ואחריה נכונה, ביטול ספק סיסמה, PDF פגום, פתיחה מעל/מתחת לסף והחרגה בהכנת metadata. cleanup בדיוק פעם אחת בכל שלב.

### R02 — lifetime של מסמך Web בזמן range I/O

- [x] **להגן על פעולות בתהליך מפני close/dispose ולהפסיק תוצאות ישנות. — P1** **בוצע — מומש ונבדק:** [pdfrx#854](https://github.com/espresso3389/pdfrx/pull/854) — מוזג ל־upstream; המימוש והבדיקות הושלמו. lifetime/generation לפעולות Web, ביטול המתנות Range והמתנה לשחרור פעולות לפני השמדת PDFium; 75 בדיקות Node ו־15 בדיקות Chrome עברו, כולל בניות Web ו־WASM. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

פעולת render יכולה להמתין להורדת range, בעוד closeDocument סוגר docHandle ומשחרר availability. לאחר ה־await הלולאה עשויה להשתמש במצב הישן. מקורות: [המתנת availability](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L1238-L1272), [closeDocument](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L1621-L1631).

**שחזור מוגבל ומפורש:** worker.js האמיתי עם download דחוי ו־native exports מדומים: render → המתנה לרשת → close → השלמת ההורדה הוביל לקריאת availability אחרי close. **לא הורצה כאן קריסת browser אמיתית.**

**קבלה:** lease/refcount או פרוטוקול lifetime שקול, generation/abort checks אחרי await, ו־dispose שמסיים או מבטל בעלות בטוחה; אפס native calls על handle שסגור. לכסות render/text/links/page reload, כמה מסמכים, רשת איטית וסגירה חוזרת. יש להשתמש בפתרון מסודר כמו ההגנה הקיימת ב־native, לא להסתפק ב־isDisposed לפני await.

### R03 — כשל Worker לא משאיר Futures תלויים

- [x] **לדחות בקשות ממתינות ולשחרר callbacks בעת כשל/סגירה של Worker. — P1** **בוצע — מומש ונבדק:** [pdfrx#857](https://github.com/espresso3389/pdfrx/pull/857) — מוזג ל־upstream; המימוש והבדיקות הושלמו. כשל סופי אחד מסיים בקשות, מרוקן callbacks ומשבית Worker, עם timeout לאתחול ו־cleanup בכשל postMessage. בשחזור 256 בקשות תלויות ו־128 callbacks הפכו ל־256 דחיות ומפות ריקות; 71 בדיקות Node ובדיקת כשל Worker בדפדפן עברו. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

worker.onerror רק כותב ללוג; requestCallbacks נשאר במפה וה־Promises אינם נפתרים. גם כשל סינכרוני ב־postMessage צריך cleanup. מקור: [ה־communicator](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_client.js#L1-L64).

**שחזור:** client.js אמיתי ו־Worker מדומה; לאחר sendCommand והפעלת onerror, ה־Promise נשאר pending גם לאחר סבב event loop.

**קבלה:** כל בקשה מסתיימת success/error/cancel פעם אחת; callback maps מתרוקנות; failure/readiness timeout מוגדר; הודעות מדור Worker ישן אינן מתקבלות בדור חדש. restart, אם ימומש, חייב להסביר ש־handles ישנים בטלים ולא לבצע retry שקט לפעולה ששינתה מסמך.

### R04 — timeout גם על גוף HTTP וביטול פתיחה שננטשה

- [x] **להוסיף body idle/total deadlines וביטול אמיתי של ההעברה. — P1** **בוצע — מומש ונבדק:** [pdfrx#846](https://github.com/espresso3389/pdfrx/pull/846) — מוזג ל־upstream; המימוש והמיזוג הושלמו. נא לא לשכפל. deadlines לגוף התגובה, abort וסגירת transport, שחרור locks והתאוששות PDFium; 79 בדיקות מקומיות. ללא API ציבורי חדש לביטול פתיחה. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

timeout חל על client.send, אך לולאת response.stream ללא deadline; היא מחזיקה גם synchronized. headers יכולים להגיע מיד וה־body להיתקע. במסלול custom-reader, PDFium עלול להמשיך להמתין לקריאה. מקורות: [timeout על headers](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdf_file_cache.dart#L505-L527), [body ללא deadline](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdf_file_cache.dart#L566-L576), [השלמת native read](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfium_file_access.dart#L18-L25).

**קבלה:** שרת בדיקה עם headers בלבד, chunk ואז stall, טפטוף איטי, short body וניתוק. זמן הסיום עומד במדיניות, subscription/client וה־locks משתחררים, בלוקים חלקיים אינם מסומנים תקינים והבקשה הבריאה הבאה עובדת. הביטול צריך להגיע לבעל המשאב; Future.timeout חיצוני בלבד אינו מבטל I/O או native work.

### R05 — באוצריא: לא לאבד מסמך שנפתח אחרי timeout

- [x] **להסדיר ownership של פתיחת PDF באינדוקס, כולל late completion. — P1, אפליקציה** **בוצע — מומש ונבדק:** [אוצריא #5785](https://github.com/Otzaria/otzaria/pull/5785), מוזג; 256 בדיקות וניתוח מלא עברו.

ב־_extractPdfPages יש await PdfFontFallback.openFile(...).timeout(60s) לפני ה־try/finally שמחזיק את המסמך. אם הפתיחה מסתיימת בהצלחה אחרי ה־timeout, התוצאה כבר אינה מגיעה למשתנה document ואין במסלול הזה סגירה של המסמך המאוחר. זהו **ממצא lifetime בקוד**, לא דליפה שנמדדה כאן בהרצת אוצריא. מקור: [פתיחה וחילוץ באינדוקס](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/lib/indexing/repository/indexing_repository.dart#L1778-L1805).

**קבלה:** פתיחה מדומה שמסתיימת אחרי deadline משוחררת בדיוק פעם אחת; פתיחה שמסתיימת בזמן נשארת אצל הצרכן; retry/cancel/סגירת אינדוקס אינם יוצרים מסמכים יתומים. לבדוק גם timeouts של loadText: הם אינם ביטול, ואין לצבור retries של אותה עבודה בזמן שה־worker עדיין מבצע אותה.

### R06 — מסלול partial-only: פינוי מטמון והשלמת טעינה

- [x] **לתקן את מסלול enableLowResolutionPagePreview=false, עם ובלי shared budget. — P1** **בוצע — מומש ונבדק:** [pdfrx#842](https://github.com/espresso3389/pdfrx/pull/842) — מוזג ל־upstream; המימוש הושלם. פינוי partials בתקציב המקומי והשלמת callback הטעינה; נבדק גם עם shared budget. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

שני ממצאים נפרדים באותו מסלול:

- רשימת מועמדי הפינוי נבנית רק מ־pageImages; partials נשמרים ב־pageImagesPartial. ללא previews, הרשימה יכולה להישאר ריקה ולכן ה־legacy trim לא רץ, בעוד התקציב המקומי כמעט בלתי מוגבל. מקורות: [התקציב המקומי](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L287-L291), [מועמדי הפינוי](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2512-L2520), [הפעלת trim](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2686-L2700).
- onDocumentLoadFinished מחכה לתמונת preview ב־pageImages, ולכן partial שמוצג היטב אינו משלים את ההמתנה. מקור: [תנאי השלמת טעינה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L764-L801).

**תחולה:** קיים גם ב־fork. אוצריא כבר מוסרת shared budget ולכן אין לייחס לה מכאן מטמון תמונות בלתי מוגבל.

**קבלה:** פינוי מאיחוד previews/partials או בעלות מרכזית שקולה; אחרי מאות עמודים כמות התמונות והבתים מתייצבת לפי התקציב והחריג הנראה המתועד. callback הטעינה מסתיים בדיוק לפי החוזה גם במצב partial-only. לכסות zoom, magnifier, החלפת מסמך, failure ו־dispose; reservations ותמונות משתחררים.

### R07 — למנוע ניסיונות רינדור אינסופיים בזמן מנוחה

- [x] **להגדיר retry/backoff ולבודד failure מ־cancellation ומחסור זמני בתקציב. — P1** — **בוצע** ב־[pdfrx#835](https://github.com/espresso3389/pdfrx/pull/835); **ה־PR מוזג**.

המסלול הוא failure → שחרור reservation → הודעת budget → repaint → בקשת preview חדשה, כשהתמונה עדיין חסרה. זו התנהגות חוזרת שמופיעה גם בבדיקה קיימת, לא טענה שמנגנון retry חסר. מקורות: [needsPreview](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2608-L2612), [בקשה מידית](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L3110-L3128), [failure ו־finally](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L3191-L3249), [הודעה בשחרור](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_image_cache_budget.dart#L182-L189), [repaint](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2410-L2412), [הבדיקה הקיימת](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/test/pdf_viewer_visible_render_state_test.dart#L210-L243).

**קבלה:** עמוד שמחזיר null או נכשל תמיד מפסיק לצרוך ניסיונות לאחר policy מוגדרת; idle אינו גורם לרינדור רצוף. כשל זמני מתאושש, שינוי content/scale רלוונטי או retry מפורש מאפסים את המצב. לשמור visibleRenderState ויכולת להבחין בתקלות; ב־native catch כללי מחזיר null כיום, ולכן יש לתכנן אבחון בלי לשבור API.

### R08 — PdfPageView: תוצאה מאוחרת ו־null אינם נועלים תמונה שגויה/ריקה

- [x] **לשמור request generation ולסמן הצלחה רק אחרי תוצאה נוכחית. — P1** **בוצע — מומש ונבדק:** [pdfrx#856](https://github.com/espresso3389/pdfrx/pull/856) — מוזג ל־upstream; המימוש והבדיקות הושלמו. תוצאות render/decode ישנות נפסלות ומתפנות; null/כשל מאפשרים ניסיון חדש, ותמונה קיימת ניתנת לשימוש חוזר. 114 בדיקות Flutter עברו, וכן בדיקות ImageBitmap בדפדפן ובניות Web/WASM. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

_pageSize נכתב לפני הרינדור; חזרה עם null אינה משחזרת אותו, ולכן אותה מידה יכולה להיחסם מהמשך ניסיון. אחרי await נבדק mounted בלבד. helper הרינדור בודק cancel לפני המרת התמונה האסינכרונית, אך לא אחריה. מקורות: [PdfPageView](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_widgets.dart#L426-L471), [המרת התמונה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/pdfrx_flutter.dart#L95-L105).

**קבלה:** null ואחריו הצלחה באותה מידה מתאוששים; שינוי page/document/size בזמן decode והשלמת הבקשות בסדר הפוך מציגים רק את האחרונה. כל תמונה שנזרקה משתחררת פעם אחת. הסעיף עוסק ב־widget הציבורי; אין כאן טענה שהתמונות הממוזערות המותאמות של אוצריא משתמשות דווקא בו.

### R09 — assemble/encodePdf ב־Web צריכים להיות יציבים בחזרה ללא עריכה

- [x] **לעדכן את מיפוי pages/proxies אחרי assemble מוצלח ולהוסיף בדיקת idempotence. — P1** **בוצע — מומש ונבדק:** [pdfrx#855](https://github.com/espresso3389/pdfrx/pull/855) — מוזג ל־upstream; המימוש והבדיקות הושלמו. זהות עמודים מתעדכנת לאחר assembly, פעולות שמירה מתואמות ונשמרים סדר/סיבוב/ייבוא גם בשמירות חוזרות ובמחיקה. 66 בדיקות Node ו־12 בדיקות דפדפן עברו, כולל פתיחה מחדש והשוואת תוכן/פיקסלים; גם בניות Web/WASM עברו. כל 15 עבודות ה־CI עברו. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

_PdfDocumentWasm.assemble משנה את המסמך ב־worker, אך חוזר עם modified בלי לרענן את אינדקסי העמודים בצד Dart. encodePdf קורא assemble בכל שמירה. מקור: [assemble ו־encodePdf](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/wasm/pdfrx_wasm.dart#L679-L739).

**שחזור:** ב־WASM האמיתי נוצרו שלושה עמודים ברוחב 100/200/300. שתי פקודות assemble עם indices=[2,0,1] הניבו תחילה [300,100,200] ולאחר מכן [200,300,100]. הקשר לשתי שמירות ב־API נובע מקריאת קוד Dart; לא הורץ כאן Flutter Web end-to-end.

**קבלה:** assemble פעמיים או encode פעמיים ללא עריכה אינם משנים שוב סדר/rotation/imports; פלט שנפתח מחדש מציג אותו תוכן. מיפוי proxies, caches ואירועי שינוי מתעדכן; אין להוכיח idempotence רק לפי bytes כי metadata עשוי להשתנות.

### R10 — native export: לבדוק כשל שמירה

- [x] **לבדוק FPDF_SaveAsCopy ולדווח על כשל במקום להחזיר buffer חלקי כהצלחה. — P1** **בוצע — מומש ונבדק:** [pdfrx#875](https://github.com/espresso3389/pdfrx/pull/875), מוזג ב־26 בנובמבר 2026. תוצאת FPDF_SaveAsCopy נבדקת, כשל זורק PdfException במקום להחזיר פלט חלקי. 17 רגרסיות (12 נכשלו בבסיס, כולן עוברות בתיקון), 156 בדיקות מסמכים, סקירה עצמאית ו־15/15 עבודות CI עברו.

ב־native ערך החזרה של FPDF_SaveAsCopy אינו נבדק לפני byteBuffer.toBytes(); ב־Web כבר קיימת בדיקת ערך חזרה. מקורות: [native export](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1585-L1611), [בדיקה ב־Web](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L2751-L2756).

**קבלה:** failure injection בכתיבה וב־PDFium מסתיים בשגיאה ברורה, משחרר callback ובעלות, ולא מפרסם PDF חלקי כמסמך תקין. לשמר flags של incremental/removeSecurity. בדיקת correctness זו נפרדת מהוספת streaming בסעיף E09.

## ג. הקטנת CPU, latency וזיכרון

### E01 — ביטול ותעדוף רינדור ב־Web צריכים להגיע ל־worker

- [x] **להעביר generation מזהה לרינדור, priority וביטול למסלול העבודה ולהגדיר נקודות yield. — P1** **בוצע — מומש ונבדק:** [pdfrx#861](https://github.com/espresso3389/pdfrx/pull/861) — מוזג ל־upstream; המימוש והבדיקות הושלמו. תעדוף עד ה־worker, ביטול תור/המתנה ל־ranges, yield ומניעת starvation. בבדיקת WASM: 33 רינדורים / 7,920,000 פיקסלים ירדו לרינדור אחד / 240,000; העמוד הנראה הסתיים ראשון. מגבלת קריאת PDFium סינכרונית מתועדת. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

_PdfPageWasm.render מקבל cancellationToken ו־priority אבל אינו משתמש בהם ואינו שולח אותם. ה־worker מבצע FPDF_RenderPageBitmap סינכרוני. בדיקת ביטול מאוחרת ב־renderForDisplay עשויה למנוע הצגת תמונה ישנה, אך אינה חוסכת את רינדורה. מקורות: [פרמטרים שאינם מועברים](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/wasm/pdfrx_wasm.dart#L888-L933), [מסלול render ב־worker](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L1740-L1848).

**קבלה:** עבודה שבוטלה לפני התחלה אינה נכנסת ל־PDFium; עמוד נראה עוקף speculative queue; למדוד ולתעד cancellation latency, לרבות פעולות PDFium שאינן ניתנות לעצירה באמצען. לתכנן progressive rendering עם yield אם ה־WASM מאפשר, או לפרסם מגבלה ולספק לפחות ביטול תור. לא להניח שהודעת cancel תטופל באמצע קריאה סינכרונית ללא yield, ולא לפתוח workers בלתי מוגבלים כקיצור דרך.

### E02 — Select All/Copy בלי להחזיק geometry של ספר שלם

- [x] **להוסיף מסלול copy זורם שאינו צובר geometry של כל הטווח, ולהקטין את bookkeeping של pins. — P1** — **בוצע** ב־[pdfrx#834](https://github.com/espresso3389/pdfrx/pull/834); **ה־PR מוזג**.

כל העמודים בין קצוות הבחירה pinned; getSelectedTextRanges טוען טקסט ו־charRects לכל עמוד ורק אחר כך מחבר strings. מטמון 8 MiB/16 עמודים מתיר חריגה עבור pinned; בכל הכנסה trim בונה מחדש union של pins וסורק entries. בבחירה גדולה זה יכול לצבור גם עבודה ריבועית. מקורות: [pins](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2414-L2432), [טעינת כל הטווח](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L5109-L5130), [join](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L5158-L5167), [trim בכל הכנסה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/pdf_page_text_cache.dart#L48-L64), [סריקת pins](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/pdf_page_text_cache.dart#L89-L95).

**קבלה:** בהעתקת 1,000+ עמודים geometry מוגבל לחלון/קצוות/מנה; הטקסט המועתק עצמו וה־clipboard נמדדים בנפרד. selection interval מיוצג בלי לבנות אלפי pins מחדש בכל עמוד. API שמחזיר במפורש את כל הטווחים יכול להישאר, אך copy רגיל לא חייב להשתמש בו. לשמר עברית, סדר, רווחים, RTL ושיתוף בין מציגים. זהו retention מתוכנן כיום, לא הוכחת leak.

### E03 — חיפוש וטקסט: לא לעבד ולהעביר geometry מלאה בכל שאילתה

- [x] **לפרופל extraction/transfer/formatting/matching בנפרד ולבנות מסלול קומפקטי כאשר הוא משתלם. — P1 למדידה ותכנון** **בוצע — profiling ציבורי/AOT ב־#5896/#5901 ומסלול קומפקטי חדש ב־[pdfrx#873](https://github.com/espresso3389/pdfrx/pull/873), מוזג ב־26 בנובמבר 2026.** Native מעצב ב־worker ומחזיר מחרוזת; אינדקס נפרד מוגבל ל־4 MiB/4,096 עמודים; geometry נטענת לעמודים עם התאמה. בחמש סריקות ללא התאמה של 80 עמודים: 400→80 חילוצים, ואומדן מטמון 5,252,896→520,480 בתים. 456 בדיקות מנוע ו־91 Flutter עברו. `useCompactText` כבוי כברירת מחדל: סריקה ראשונה עם התאמות צפופות עשויה להכפיל חילוץ; geometry זמנית עדיין נחוצה. נשמרת זהות לטקסט הקנוני, כולל מגבלות נרמול עברית קיימות; אימוץ וקורפוס אמיתי במעקב M02/Q02.

loadText של native מחלץ GetUnicode וגם GetCharBox לכל תו; loadStructuredText מוסיף עיבוד סינכרוני ב־isolate של הקורא לאחר await. החיפוש משתמש בטקסט מובנה לכל עמוד, גם כשאין בו תוצאה. lightweight search results חוסכים retention בתוצאות, אך אינם מבטלים את חילוץ ה־geometry. מקורות: [חילוץ native](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1892-L1935), [formatter אחרי await](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/pdf_text_formatter.dart#L46-L74), [סריקת החיפוש](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_text_searcher.dart#L341-L359).

**כיוון מימוש:** אינדקס טקסט מנורמל קומפקטי ובעל תקציב, שימוש חוזר בין queries, lazy geometry להדגשות, ו־formatting ברקע או במנות ברות ביטול. נרמול עברית כבר מתבצע ב־worker ועלול להזדקק לגיאומטריה זמנית; אין לוותר עליו כדי לטעון שהמסלול ״text only״.

**קבלה:** parity של טקסט ותוצאות עבור עברית/ניקוד/legacy fonts/טורים/RTL+LTR/regex/rotated pages; תוצאות של session ישן אינן מתפרסמות לתוך session חדש אחרי ביטול או החלפת query. למדוד שוב חיפוש באותו מסמך מעל גודל המטמון, ולהראות איזו עבודה נחסכה בפועל. אין להבטיח ביטול באמצע FPDFText_LoadPage כאשר המנוע אינו מאפשר זאת.

### E04 — קישורים: תקציב מטא־דאטה ו־single-flight

- [x] **להגביל את בעלות הקישורים ברמת המסמך והמציג, ולמנוע הצטברות בקשות זהות. — P2** **בוצע — מימוש upstream:** [pdfrx#839](https://github.com/espresso3389/pdfrx/pull/839) — מומש ונבדק, מוזג ל־upstream. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

_CanvasLinkPainter._links גדל לפי עמודים שבוקרו. לפני synchronized אין pending map, ולכן frames/hover בזמן load איטי יכולים להוסיף closures רבים. הבדיקה הפנימית מונעת extraction חוזר לאחר הצלחה, אך אינה מונעת את התור בזמן ההמתנה. נוסף לכך PdfPageLinkCache כבר מאחד קריאות חילוץ לאותו PdfPage ולמצב auto-detection באמצעות אותו Future, ושומר את התוצאות לאורך חיי העמוד. היעד הוא מניעת closures מיותרים בתור המציג ותחימת retention בשתי השכבות; LRU במציג לבדו אינו מגביל בהכרח את הבעלות שבמסמך. מקורות: [מפת הקישורים](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L7100-L7125), [enqueue](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L7146-L7165), [מטמון העמוד](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/pdf_page.dart#L92-L150).

**קבלה:** לכל page/generation לכל היותר בקשה ממתינה אחת; metadata במאות עמודים עתירי קישורים מוגבל במדיניות מפורשת; עבודות שיצאו מאזור העניין/מציג מוסתר נפסלות; failures משחררים pending state; החלפת annotations ו־auto-link mode שומרת correctness.

### E05 — HTTP cache: reuse יעיל עם מדיניות freshness תקינה

- [x] **לרכז את החלטות reuse/storage/revalidation, לעדכן 304 ולהימנע מבקשות מיותרות. — P1 correctness, P2 יעילות** **בוצע — מימוש upstream:** [pdfrx#837](https://github.com/espresso3389/pdfrx/pull/837) — מומש ונבדק, מוזג ל־upstream. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

cache hit ללא רשת מותנה כיום ב־mustRevalidate && isFresh. max-age טרי בלי must-revalidate עדיין פונה לרשת. זו עבודה מיותרת אפשרית, ולא כשלעצמה הפרת HTTP. מנגד no-cache/no-store אינם נאכפים במסלול; שילוב no-cache,must-revalidate,max-age יכול לדלג על validation. 304 חוזר לפני רענון metadata. מקורות: [reuse](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdf_file_cache.dart#L377-L393), [304](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdf_file_cache.dart#L526-L527), [parsing/freshness](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/http_cache_control.dart#L92-L155); [RFC 9111 §§4, 4.3.4, 5.2.2](https://www.rfc-editor.org/rfc/rfc9111.html).

**קבלה:** פתיחה חוזרת של קובץ מלא וטרי יכולה לבצע אפס בקשות; no-cache מחייב validation; no-store אינו משאיר entry מתמיד לשימוש חוזר; must-revalidate מגביל stale reuse; 304 מעדכן שדות רלוונטיים בלי לסמן ranges חסרים כזמינים. לכסות Age/Date/Expires, metadata חסר או פגום, auth identity, gzip/chunked ו־sparse cache. אין לתקן באמצעות היפוך boolean יחיד.

### E06 — תקציב גם לסך תוצאות החיפוש

- [x] **להגדיר policy אופציונלית של count/bytes, streaming או pagination עם מצב completeness מפורש. — P2** **בוצע — מומש ונבדק:** [pdfrx#853](https://github.com/espresso3389/pdfrx/pull/853) — מוזג ל־upstream; המימוש והבדיקות הושלמו. `maxResults` אופציונלי מגביל צבירה תוך־עמודית, עם מצב completeness וספירה מלאה רק לאחר סריקה מלאה; 82 בדיקות חיפוש. מדידת 40,000 תוצאות עם תקרה 200: 200 תוצאות נשמרו ועמוד אחד נטען. בחירת תקרה והצגת תוצאות חלקיות באוצריא במעקב M02/Q02.

כל pageMatches נשמרים; תוצאה קלה עדיין מחזיקה context ו־rects. הרבה matches או regex ארוך יכולים לצבור זיכרון למרות bounded context לכל match. מקורות: [איסוף ללא תקרת session](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_text_searcher.dart#L350-L367), [תוצאת חיפוש קומפקטית](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/pdf_text.dart#L295-L345).

**קבלה:** שאילתה נפוצה מאוד אינה חורגת מהמדיניות שנבחרה; next/previous, מספר כולל/לא ידוע והמשך טעינה מוגדרים; אין truncation שקט. להבחין בין virtualization של רשימת UI לבין retention של backend, ובין הבעלות של session לבין snapshots שהצרכן בוחר לשמור.

### E07 — תיאום prefetch באוצריא עם התקציב והעבודה הנראית

- [x] **למנוע מתצוגות מקדימות עצמאיות להתחרות ביניהן; למדוד גם רינדורים כפולים. — P2, אפליקציה** **בוצע — מומש ונבדק באוצריא:** [#5806](https://github.com/Otzaria/otzaria/pull/5806), מוזג; 101 בדיקות ירוקות, 8 רגרסיות נכשלו מול dev. הגנת תקציב, ביטול וזהות תוכן/scale ומוני render/ownership. CI ירוק על ראש #5806; השוואת CPU וזמן לעמוד חד ב־release ממשיכה ב־M01.

אוצריא מרנדרת כפולות סמוכות בתור נפרד בנוסף ל־viewer. priority ברירת המחדל נמוך, אבל reservation משתמש ב־tryReserve בלי keepNeeded. כך speculative work עשוי לפנות תמונות לא pinned שה־viewer עדיין צריך, בניגוד להגנה הקיימת במסלול prefetch של upstream. זהו **סיכון churn שנובע מהמדיניות**, לא thrashing שנמדד כאן. מקורות: [רינדור ו־reservation](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/lib/pdf_book/view/pdf_book_screen.dart#L2968-L3018), [תור כפולות](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/lib/pdf_book/view/pdf_book_screen.dart#L3270-L3337), [הגנת prefetch ב־upstream](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L3166-L3189).

**קבלה:** תחת תקציב קטן, תור נמוך אינו מפנה תמונות שיידרשו מיד שוב; יש לסמן entries נחוצים ולשחרר את הסימון בזמן. visible request יכול לקבל מדיניות שונה. לרשום render key/content generation/scale כדי למדוד duplication בין viewer, כפולות, thumbnails ו־snapshots; לשתף תמונות רק עם ownership ו־disposal מוגדרים. להשוות CPU וזמן לעמוד חד מול עלות הזיכרון, בלי פשוט להגדיל cacheExtent.

### E08 — להעביר עבודת פיקסלים יקרה ממסלול UI ולצמצם העברות

- [x] **לפרופל ולשפר את מסלול PDFium → pixels → Flutter image לפי backend. — P2** **בוצע — מומש ונבדק:** [pdfrx#862](https://github.com/espresso3389/pdfrx/pull/862) — מוזג ל־upstream; המימוש והבדיקות הושלמו. מסלול display-only ב־Web חוסך 33,177,600 בתים של raw output ב־4K תוך שמירת raw API/fallback/alpha; המרת premultiplied alpha ב־native עברה ל־worker עם yield וביטול. מתועדת הפשרה שנמדדה בין תגובתיות לזמן רינדור כולל. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

ב־native, premultipliedAlpha מפעיל לולאה על כל הפיקסלים אחרי await על ה־isolate הקורא; זהו דגל opt-in, ולא טענה שכל רינדור viewer עובר בו. גם Image.toPdfImage מחליף R/B בלולאה אחרי קריאת pixels. יצירת Flutter image עוברת דרך ImmutableBuffer/codec. מקורות: [premultiplication](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1862-L1884), [המרת image](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/pdfrx_flutter.dart#L122-L169).

ב־Web, גם כשהמסלול מחזיר ImageBitmap, הוא יוצר ומעביר במקביל raw BGRA buffer מלא; יצירת ה־bitmap מקצה גם buffer להמרת BGRA→RGBA. לבדוק מסלול display-only שמחזיר bitmap בלבד כאשר נתמך, עם fallback ובלי לשבור את חוזה PdfImage.pixels של ה־API הקיים. זהו ממצא מקור, לא מדידה של כל העותקים בדפדפן/GPU. מקורות: [raw buffer ו־transfer](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L1786-L1815), [המרת bitmap](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L1832-L1847).

**קבלה:** למדוד קודם איפה הזמן והעותקים בפועל; להעביר conversion מתאים ל־worker/native/vectorized path עם alpha/color parity. למדוד 4K/transparency, raw API מול display API, retained/pending/peak bytes וזמן UI. ב־Web כבר יש ImageBitmap ו־transferables; לא להציג את הוספתם כמשימה חסרה. zero-copy/GPU texture הם אפשרויות לבדיקה בלבד, לא שכתוב אוטומטי.

### E09 — export גדול בלי עותקים מלאים מיותרים

- [x] **save-to-file/sink/stream לצד encodePdf שמחזיר bytes. — P2** **בוצע — sink כללי בחבילה מומש ונבדק ב־[pdfrx#872](https://github.com/espresso3389/pdfrx/pull/872), מוזג ב־26 בנובמבר 2026.** API נוסף עם backpressure, ביטול, טיפול ב־short writes ובכשלי יעד/PDFium; native אינו צובר פלט מלא. ב־PDF של 64 עמודים וכ־64 MiB פלט, חציון peak RSS ירד 332.21→78.82 MiB (76.3%), בחמש הרצות AOT לכל מסלול. 472 בדיקות מנוע עברו. Web/custom משתמשים ב־fallback שמחזיק פלט מלא; `encodePdf` הקיים ו־R10 נשארים נפרדים. צד אוצריא הקודם מוזג: #5866, #5875/#5877/#5878/#5880, #5892–#5895 ו־#5898. אימוץ API ו־QA של מסמכים/ספקים/מכשירים ממשיכים ב־M02/Q02.

native צובר BytesBuilder ואז toBytes; Web מגדיל buffer ומעתיק בסוף לגודל המדויק. encodePdf המחזיר Uint8List חייב להחזיק את הפלט המלא לפי חוזהו; היעד הוא API נוסף ו/או הקטנת עותקים, לא להכריז שכל buffer הוא leak. מקורות: [native](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1585-L1607), [Web](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L2710-L2764).

**קבלה:** מדידת peak memory בייצוא קבצים גדולים והפרדה בין input/output/transient copies; sink עם backpressure, failure/cancel cleanup, בדיקת short writes ופרסום קובץ רק אחרי הצלחה. לשמר compatibility ו־incremental/security flags. אין להחזיר את באג padded buffer שכבר תוקן ב־Web.

### E10 — ranges ומטמון דיסק: לשפר לפי דפוס הגישה

- [x] **למדוד coalescing של ranges, single-flight ו־quota למטמון הדיסק. — P2** **בוצע — מומש ונבדק:** [pdfrx#878](https://github.com/espresso3389/pdfrx/pull/878), מוזג ב־26 בנובמבר 2026. איחוד דרישות שכבר התקבלו עד 4 בלוקים/4 MiB (למעט בלוק יחיד גדול יותר שהוגדר), single-flight, בקשת HTTP אחת למסמך בכל רגע, סריאליזציה של גישת דיסק ו־quota של 512 MiB/1,024 רשומות/30 ימים במרחב המטמון החדש, עם הגנת קבצים פעילים ובעלות בין תהליכים; זו מכסת תוכן שמור ולא תקרת דיסק קשיחה או פינוי המטמון הישן. במדידת PDF אמיתי של 14.16 MB, בקשות לעמוד ראשון ירדו מ־8 ל־5 באותם bytes ופיקסלים, ופתיחה חמה לא ביצעה בקשות. ברשת המוגבלת שנמדדה התקצר הזמן בכ־7.7%–13%; תזמון loopback מהיר היה רועש ואין טענת האצה כללית. 108 בדיקות ממוקדות עברו ב־Linux וב־macOS, 107 ו־skip מתועד של יצירת symlink ב־Windows; מקרי crash, בעלים פעיל ושני מנקים עברו בשלושתן. כל 18 עבודות ה־CI עברו.

PdfFileCache מנהל קובץ/בלוקים אך אינו מספק כאן מנהל quota כללי לפי bytes/age. _downloadBlock מקבל blockCount, והגישה הנוכחית ברובה סדרתית. מקורות: [בעלות הקובץ](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdf_file_cache.dart#L37-L115), [קורא הבלוקים](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdf_file_cache.dart#L415-L465), [הורדת ranges](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdf_file_cache.dart#L494-L518).

**קבלה:** מדידת time-to-first-page, מספר בקשות ו־bytes עבור linearized/non-linearized PDFs ורשת מהירה/איטית. אם מאחדים ranges או מוסיפים parallelism — גבול מפורש, dedup, fairness וביטול; למנוע full download מיותר כשהשרת והמסמך מאפשרים range יעיל; fallback מלא צפוי מתועד ונבדק. quota אינו מוחק קובץ פעיל; לפנות רק cache בבעלות החבילה ולכבד זהות auth. אי אפשר להניח שבלוקים גדולים או יותר הורדות במקביל תמיד מהירים יותר.

### E11 — partial regions ו־hit testing במסמכים צפופים

- [x] **לבדוק שתי אופטימיזציות נקודתיות ולהכניס רק מה שמראה תועלת. — P2** **בוצע — שני החלקים מומשו ונבדקו. hit testing:** [pdfrx#858](https://github.com/espresso3389/pdfrx/pull/858), מוזג ל־upstream; נא לא לשכפל את החלק הזה. אינדקס גיאומטרי עם תקציב משוער 256 KiB וארבעה עמודים; 76 בדיקות Flutter עברו. ב־400 שאילתות על 10,000 תווים: 2,986,200 בדיקות מרחק ירדו ל־7,160 (99.76% פחות); זו מדידת השאילתות בלבד. **partial regions:** [pdfrx#863](https://github.com/espresso3389/pdfrx/pull/863), מוזג ל־upstream; reuse של תמונה קיימת/ממתינה עם שוליים מוגבלים ותקצוב מלא. באותו רצף 20 הזזות: 21→1 רינדורים, 840,000→62,500 פיקסלים ו־0/20→20/20 פריימים חדים בציור הבא, גם בתקציב מקומי וגם משותף. 208 בדיקות Flutter עברו. החלק של #858 לא שוכפל. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

Partial image משמש שוב רק כשהמלבן והסקלה תואמים בדיוק; תזוזה קטנה יכולה לרנדר מחדש אזור חופף. מועמדים: quantization לפיקסלים, אזור מעט מורחב או tiles מוגבלים. מקור: [partial reuse](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L3274-L3307).

בבחירת טקסט, hit testing עדיין עובר על charRects בעמוד; מועמד נפרד הוא אינדקס line/fragment והחזקת bounds מחושבים. מקורות: [בחירת תו](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L4101-L4128), [fallback בגרירה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L4906-L4937).

**קבלה:** להגיש כשתי מדידות/PRs קטנות: rendered pixels וזמן עד חדות ב־small pans; זמן drag ו־candidate count בעמוד OCR צפוף. אין seams, blur או שינוי בסדר הבחירה; לשמר עברית, טורים, סיבובים, רווחים ו־annotations. תוספת הזיכרון של אינדקס/tiles כלולה בתקציב.

### E12 — CoreGraphics: backend ניסיוני עם תקציב ולייפסייקל משלו

- [x] **להשלים מדידה ו־scheduler לפני הצגתו כתחליף ביצועים. — P2, Apple/ניסיוני** **בוצע — מומש ונבדק:** [pdfrx#876](https://github.com/espresso3389/pdfrx/pull/876), מוזג ב־26 בנובמבר 2026. תור native סדרתי ומוגבל ל־64 ממתינות, priority/FIFO/מניעת הרעבה, ביטול, מחסום close וגבול bitmap של 128 MiB. קלט custom נכתב לקובץ בבעלות המסמך דרך buffer אחד של 128 KiB, ללא העתקת כל המסמך ב־channel; המקור נשמר עד סגירה מאושרת. שמונה קבוצות native אמיתיות ו־21 בדיקות Flutter עברו גם ב־macOS וגם בסימולטור iOS, כולל עברית/UTF-16 ופיקסלים מול PDFKit, סיסמאות ו־50 מחזורי חיים; כל 17 עבודות ה־CI עברו. מדידות לפני/אחרי בתהליכים נפרדים כלולות ב־PR: זמן תמונה נראית מתחילת batch ירד בחציון 36.220→6.237 ms ב־macOS ו־53.130→11.509 ms בסימולטור; מתועדות גם נסיגות CPU/זמן render וזיכרון. שש דגימות לאחר חימום לכל variant; p95 אמפירי בלבד. זהו backend ניסיוני ומדד native, לא הוכחת זמן Flutter frame, ביצועי מכשיר פיזי או עליונות על PDFium.

openCustom מקצה Uint8List בגודל כל המסמך ואז מעביר אותו ב־channel; ה־Swift plugin מפעיל את הפעולות דרך ה־method handler. יש לבדוק על thread traces היכן render/text חוסמים ולתכנן תור מוגבל, priority, cancellation ולייפסייקל. מקורות: [openCustom](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_coregraphics/lib/pdfrx_coregraphics.dart#L149-L182), [channel handler](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_coregraphics/darwin/pdfrx_coregraphics/Sources/PdfrxCoregraphicsPlugin.swift#L16-L49), [render](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_coregraphics/darwin/pdfrx_coregraphics/Sources/PdfrxCoregraphicsPlugin.swift#L331-L431).

**קבלה:** file-backed/custom-reader strategy לקובץ גדול בלי עותק מלא נוסף כאשר אפשר; queue מוגבל ו־dispose תקין; השוואת first/sharp frame, memory ו־CPU על iOS/macOS. בדיקת עברית, קישורים, בחירה, fonts והיכולות החסרות המתועדות. אוצריא אינה אמורה להחליף backend רק כדי להקטין binary; ההדפסה וה־native handle APIs שלה מחייבים תאימות.

## ד. רגרסיות, אריזה ותנאי סיום

### Q01 — CI שמריץ את הבדיקות, ולא רק בונה דוגמאות

- [x] **להוסיף suites דטרמיניסטיות ל־CI ולשמור ביצועים במסלול profile/release נפרד.** **בוצע — מומש ונבדק:** [pdfrx#874](https://github.com/espresso3389/pdfrx/pull/874), מוזג ב־26 בנובמבר 2026. גילוי אוטומטי והרצה של סוויטות המנוע, המציג, Node וכל בדיקות הדפדפן; Flutter 3.50.1 כבסיס קבוע, canary נפרד לגרסה המשתנה ומסלול AOT ידני למדידות/ארטיפקטים ללא ספי תזמון בבדיקות. תוקנו בדיקות נתיבים קנוניים ב־Windows/macOS ותצפית על סגירת socket צפויה בבדיקת ביטול. כל 15 עבודות CI על הראש הסופי עברו, כולל מנוע מלא ב־Windows/macOS והרצת Chrome אמיתית.

כבר קיימות בדיקות רבות; Build Test מריץ רשימה מצומצמת של native-assets/gate/שני widget tests ו־12 בדיקות worker. בניית הדוגמה ו־pana אינן מריצות אוטומטית את כל בדיקות HTTP/search/cache/selection. מקורות: [בדיקות macOS](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/.github/workflows/build-test.yml#L159-L170), [gate ב־Linux](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/.github/workflows/build-test.yml#L200-L203), [Web](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/.github/workflows/build-test.yml#L305-L315), [analysis](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/.github/workflows/pana-analysis.yml#L60-L65).

**קבלה:** להריץ את suites של worker priorities/lifetimes, HTTP/cache/range, structured text/Hebrew/search, image budgets, visible state ו־selection; להוסיף את הרגרסיות לכל סעיף לעיל; להריץ Web browser tests למסלולי Dart↔JS↔WASM בנוסף ל־Node. לבחור SDK קבוע ל־baseline, עם canary נפרד ל־stable מתעדכן. לסמן platform skips במפורש. מדידת performance noisy לא הופכת לבדיקת unit שבירה; thresholds נקבעים מהתפלגות baseline.

### Q02 — בטיחות תזמון, אריזה ובדיקת אוצריא בפלטפורמות היעד

- [ ] **להריץ QA של האפליקציה ושל ה־release bundle בפועל על הגרסה שכבר אומצה.** מומשו Linux/Windows #5803, Android #5809, macOS #5812 ו־iOS #5813 — כולם עברו native CI. לייפסייקל/1–10 טאבים/50 סגירות #5830 ו־Windows/Linux ARM64 #5832 עברו CI; רב־חלונות עם אינדוקס/הדפסה ו־Windows release #5837 עבר CI. מכשירים, מדפסת ושינה פיזיים נותרו פתוחים; Q02 חלקי. CI של התלות המדויקת ושל Flutter Tests על af6dab90 הסתיים בהצלחה בסבב השלישי; הבדיקות הפיזיות נשארות תנאי סגירה.

להמשיך להשתמש בסריאליזציה וב־process-wide gate הקיימים. CPU נמוך/latency משופר אינם מצדיקים גישה מקבילית לא מוגנת לאותו PDFium. לחבר בדיקות viewing+indexing+printing+multi-window ל־#4527, ולא להסיר ספרייה בגלל שם דומה או ״כפילות״. native-assets/Apple packaging כבר מטפלים בחלק מהכפילויות — לשמור את הבדיקות ולא לבנות מנגנון חדש בלי צורך.

**קבלה:** Windows/Linux x64+ARM64 לפי התמיכה, Android חלש ובינוני, iOS/macOS, ובחבילה גם Web. לאמת גרסאות וסמלי PDFium ו־loader paths ב־artifact אמיתי; פתיחה/סגירה/ביטול תוך הדפסה וחיפוש; resize, שינה/חזרה, חלון נסתר, לחץ זיכרון והרבה טאבים. כל pin חדש חייב לעבור analyze, suites רלוונטיות ו־build/QA על ה־HEAD הסופי; לתעד גם מבחנים שלא הורצו.

## מטריצת מדידה וקבלה

| ממד | תרחישים |
|---|---|
| מסמכים | 10/100/1,000/10,000 עמודים; סריקות כבדות, OCR צפוף, טקסט עברי מנוקד, טורים, mixed RTL/LTR, הרבה annotations/links, גדלים וסיבובים מעורבים |
| פתיחה | קובץ מקומי ו־HTTP; cold/warm; עמוד 1 ואמצע/סוף; linearized ושאינו linearized; סיסמה שגויה/נכונה; קובץ פגום |
| אינטראקציה | גלילה איטית ומהירה, שינוי כיוון, זום/pan קטנים, תצוגת ספר וכריכה, resize, DPR 1/2/3 |
| עומס מקביל | 1/5/10 טאבים, כמה חלוניות וחלונות, thumbnails, page-turn snapshots, חיפוש/אינדוקס והדפסה |
| טקסט | שאילתה נדירה ונפוצה, start near end + wrap, הקלדה/ביטול מהירים, repeated query, select-all/copy ארוך |
| לייפסייקל | 50–100 מחזורי open/render/close, הסתרה וחזרה, memory pressure, stalled network, worker failure ו־dispose בזמן range/render |
| export | שינוי סדר/rotation/imports ושתי שמירות ללא עריכה נוספת; קובץ גדול; short write/failure/cancel |

**יעדי סיום מוצעים — אלה שערי קבלה לתכנון, לא תוצאות שכבר הושגו:**

1. לכל P1 בדיקת רגרסיה שממחישה את המצב הקודם ומוכיחה את ההתנהגות המתוקנת.
2. אין request/future/lease פתוח ללא בעלים או deadline במדיניות; לאחר teardown מוני resources שבבעלות החבילה חוזרים לערך ההתחלתי.
3. אין גידול בלתי חסום במסלול partial-only, קישורים, תוצאות החיפוש או geometry בזמן copy כאשר הופעלה מדיניות מוגבלת. חריגי visible/pinned/output מתועדים ונמדדים.
4. אין רינדור חוזר ללא גבול בזמן מנוחה ואין רינדור חדש של תור שבוטל. חיפוש ואינדוקס אינם מרעיבים רינדור נראה; למדוד queue latency ולא רק throughput.
5. פריימי scroll/zoom ללא שינוי geometry אינם מבצעים עבודה לפי סך עמודי הספר. למדוד מול תקציב המסך: 16.7 ms ב־60 Hz או 8.3 ms ב־120 Hz; לקבוע p95/p99 ו־jank target לכל קבוצת מכשירים אחרי baseline.
6. ה־after משפר את המדדים שנבחרו, בלי להעביר את המחיר לזיכרון/חדות/עבודה ברקע. לא לאשר על סמך median בלבד כאשר p95 או peak memory מחמירים.
7. רינדור והעתקת עברית, סדר עמודים, קישורים, חיפוש, rotation והדפסה עוברים parity ו־QA. הזיכרון נבחן גם אחרי warmup/סגירה, עם הבחנה בין allocator high-water לבין allocations חיים.
8. לתעד לכל משימה: commit/PR, fixtures, environment, לפני/אחרי, correctness tests, trade-off והאם upstream שוחרר. סעיף ניסויי שלא הוכיח תועלת נסגר עם הנתונים והנימוק, ולא עם שכתוב שלא הוכח.

**רצף מומלץ:** M01+Q01 → M02 במקביל לתיקוני R01–R10 ו־E01 → E02–E07 → ניסויי E08–E12 → Q02 ומדידת השוואה מלאה. פיצול ל־PRs ממוקדים יאפשר לבדוק את תרומתו של כל שינוי ולבטל רגרסיה בלי לאבד שיפורים אחרים.

## נספח: שחזורים שניתן להריץ

הנספח המקורי מ־19 בנובמבר נשמר כלשונו ב־[ארכיון השחזורים](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7246848001), לצד השחזורים החדשים של הסבב השלישי. הקוד הישן מתעד כשלים שכבר תוקנו; יש להשתמש ב־pin ובשחזורים העדכניים לבדיקת הממצאים החדשים.

## סבב שני — 17 משימות נוספות

[פירוט מלא לכל S01–S17: מקורות, היקף, שחזורים ותנאי קבלה](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7007904416). ארבע בדיקות JavaScript חדשות הורצו מול upstream ומול ה־fork; שני מודלי ספירת פעולות מסומנים בנפרד. לא נמדדו כאן ביצועי Flutter/Dart או RSS של אוצריא.

- [x] **S01 — שיתוף גוף הפונט בין aliases ורענון מטמון מדורג.** חבילה, P2. **בוצע — מומש ונבדק:** [pdfrx#849](https://github.com/espresso3389/pdfrx/pull/849) — מוזג ל־upstream; המימוש והמיזוג הושלמו. נא לא לשכפל. שיתוף payload חי ב־native/Web ורענון IndexedDB לפי revision; 40 aliases: עותק חי אחד, ורענון ללא שינוי ללא קריאות payload. רשומות האחסון הקבוע עדיין לפי face. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.
- [ ] **S02 — איחוד פתרון ורישום פונטים בין מסמכים מקבילים.** חבילה ואוצריא, P2. **חלקי:** [pdfrx#838](https://github.com/espresso3389/pdfrx/pull/838) מוזג upstream. [אוצריא #5865 נסגר ללא מיזוג והמשימה נשארה פתוחה](https://github.com/Otzaria/otzaria/pull/5865#issuecomment-7113354059). **הדיווח הנדרש בחבילה מומש ונבדק ב־[pdfrx#879](https://github.com/espresso3389/pdfrx/pull/879), מוזג ב־26 בנובמבר 2026:** דיווח native נפרד לכל פעולת מסמך, כולל עמוד כשאין עמימות, גם בטעינה הדרגתית, חילוץ ורינדור; אין drain גלובלי או המתנה לפתיחת מסמכים אחרים. 453 בדיקות מנוע עברו מקומית; 13 רגרסיות עברו ב־Linux, Windows ו־macOS (10 נכשלו בבסיס); כל 18 עבודות ה־CI על הראש הסופי עברו. **הקוד אומץ ב־#6126. נותר החלק האפליקטיבי:** חיבור לדיווחים מאוחרים מחילוץ/רינדור ורענון רק של המסמך הרלוונטי, ללא חסימת מסמכים אחרים. המנוי הנוכחי אוסף רק את אירועי הפתיחה ואז מתבטל. ב־Web נדרש גם תיקון ייחוס הדיווחים שב־T05. אין לשכפל את מימוש native שכבר מוזג.
- [x] **S03 — העברת קלט PDF פעם אחת וצמצום hashing והעתקות במסלול הפתיחה.** חבילה, P2. **בוצע — מומש ונבדק:** [pdfrx#852](https://github.com/espresso3389/pdfrx/pull/852) — מוזג ל־upstream; המימוש והבדיקות הושלמו. קלט Web משותף בין ניסיונות סיסמה, העברת בעלות מפורשת, hashing אסינכרוני, העתקה native יעילה וגבולות asset/subview תקינים. 161 בדיקות native, 66 Node ותשע בדיקות Chrome חדשות עברו. מסלול הפתיחה דרך `loadDocumentFromData` טופל גם הוא ב־R01/#870; קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.
- [x] **S04 — בעלות יחידה ופינוי תקין בכשל פתיחת native, כולל short reads.** חבילה, P1. **בוצע — מימוש upstream:** [pdfrx#836](https://github.com/espresso3389/pdfrx/pull/836) — מומש ונבדק, מוזג ל־upstream. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.
- [x] **S05 — תיקון חוזה reloadPages, מחיקת עמודים וחלוקת רענון גדול למנות.** חבילה, P1. **בוצע — מומש ונבדק:** [pdfrx#841](https://github.com/espresso3389/pdfrx/pull/841) — מוזג ל־upstream; המימוש הושלם. תיקון חוזה reloadPages, רענון לאחר שינוי מספר העמודים ומנות מדידה שמפנות מקום לרינדור נראה. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.
- [x] **S06 — מניעת פתיחה מחדש ב־PdfDocumentViewBuilder כאשר key המסמך לא השתנה.** חבילה, P1. **בוצע — מומש ונבדק:** [pdfrx#840](https://github.com/espresso3389/pdfrx/pull/840) — מוזג ל־upstream; המימוש הושלם. בבדיקת 100 rebuilds לאותו קובץ: 101 פתיחות הפכו לפתיחה אחת. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.
- [x] **S07 — תיאום טעינה הדרגתית ומניעת מדידות עמודים כפולות בין צרכנים.** חבילה ואוצריא, P1. **בוצע:** [pdfrx#833](https://github.com/espresso3389/pdfrx/pull/833) מוזג upstream; בצד אוצריא [#5805](https://github.com/Otzaria/otzaria/pull/5805), מוזג, מונע loader נוסף בתמונות ממוזערות — 27 בדיקות ו־CI ירוק. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.
- [x] **S08 — הפרדת זהות תוכן מגיאומטריה כדי שמטמון לא יציג עמוד ישן.** חבילה, P1. **בוצע — מומש ונבדק:** [pdfrx#847](https://github.com/espresso3389/pdfrx/pull/847) — מוזג ל־upstream; המימוש והמיזוג הושלמו. נא לא לשכפל. invalidation של תוכן/הזזה, שחרור עמודים שנמחקו ושימור reuse במדידת metadata בלבד; שש רגרסיות פיקסלים נכשלות בבסיס ועוברות בתיקון. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.
- [x] **S09 — הפניית התראות תקציב רק למציגים שצריכים להתעדכן או להמשיך עבודה.** חבילה ואוצריא, P2. **בוצע — מומש ונבדק:** [pdfrx#851](https://github.com/espresso3389/pdfrx/pull/851) — מוזג ל־upstream; המימוש והבדיקות הושלמו. התראות תקציב מעירות מציג ממתין, בעל תמונה שפונתה או מציג שהתקציב המרבי שלו השתנה. ב־20 מחזורי רינדור: 40 ו־160 בניות/ציורים מיותרים בחלונות נחים ירדו ל־0; 160 בדיקות Flutter עברו. נשמרת התקדמות אחרי שחרור הגנות זיכרון. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.
- [x] **S10 — חישוב גבולות מילים פעם אחת והקטנת הקצאות בנרמול עברית.** חבילה, P2. **בוצע — מימוש upstream:** [pdfrx#832](https://github.com/espresso3389/pdfrx/pull/832) מוזג.
- [x] **S11 — עדכון תוצאות וקטעי הקשר לפי עמוד במקום בנייה מחדש בחיפוש מעגלי.** אוצריא, P1. **בוצע — מומש ונבדק:** [אוצריא #5783](https://github.com/Otzaria/otzaria/pull/5783), מוזג; 31 בדיקות עברו.
- [x] **S12 — הדגשות לפי דרישה אחרי חיפוש מתקדם, בלי סריקת PDF מלאה נוספת.** אוצריא וחבילה, P2. **בוצע — מומש ונבדק:** [אוצריא #5788](https://github.com/Otzaria/otzaria/pull/5788), מוזג; 28 בדיקות חדשות, סוויטה מורחבת וניתוח מלא עברו.
- [x] **S13 — שימוש בתשובת HTTP 200 שהורדה במקום הורדה מלאה שנייה.** Web, P1. **בוצע — מומש ונבדק:** [pdfrx#843](https://github.com/espresso3389/pdfrx/pull/843) — מוזג ל־upstream; המימוש הושלם. בבדיקת קובץ 1 MiB ו־HTTP 200 במקום Range: שתי הורדות מלאות הפכו לאחת. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.
- [x] **S14 — איחוד הורדות Range חופפות וספירת payloads שנשמרו בפועל.** Web, P2. **בוצע — מומש ונבדק:** [pdfrx#860](https://github.com/espresso3389/pdfrx/pull/860) — מוזג ל־upstream; המימוש והבדיקות הושלמו. איחוד בקשות חופפות ושמירת/ספירת backing buffers ייחודיים; 100 בקשות לאותו בלוק ירדו לבקשה אחת, 6,553,600→65,536 בתים. 79 בדיקות Node עברו, כולל מירוצי HEAD/206, כשל/ניסיון חוזר ו־HTTP 200. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.
- [x] **S15 — אינדקס לבלוקים במקום chunks.find מתחילת הרשימה בכל read.** Web, P2. **בוצע — מומש ונבדק:** [pdfrx#871](https://github.com/espresso3389/pdfrx/pull/871), מוזג ב־26 בנובמבר 2026. מיון chunks, חיפוש בינארי וסמן מתקדם בקריאה שחוצה בלוקים; חיפוש availability בינארי, בלי עותק payload או map נוסף. ב־2,048 קריאות נקודתיות: 4,198,400→24,577 בדיקות offset; microbenchmark של 32,768 קריאות: 53.864→8.675 ms בסדר עולה ו־72.258→12.144 ms בסדר מעורבב. 175 בדיקות Node עברו, לרבות PDFium WASM אמיתי עם התאמת טקסט ופיקסלים. מדדי הקריאה אינם זמן פתיחת האפליקציה; insertion שלא לפי הסדר עשוי להזיז references.
- [x] **S16 — מדידת עמודים לפי הצורך בהדפסת טווח ובתצוגה מקדימה.** אוצריא, P2. **בוצע — מומש ונבדק:** [אוצריא #5786](https://github.com/Otzaria/otzaria/pull/5786), מוזג; 50 בדיקות עברו.
- [x] **S17 — ביטול timers/renders של המגדלת לאחר הסתרתה ושחרור תוצאות מאוחרות.** חבילה, P2. **בוצע — מומש ונבדק:** [pdfrx#848](https://github.com/espresso3389/pdfrx/pull/848) — מוזג ל־upstream; המימוש והמיזוג הושלמו. נא לא לשכפל. 50 גרירות קצרות: רינדורים מיותרים לאחר הסתרה 50→0; 15 בדיקות lifecycle חדשות. נשמרת מגדלת מותאמת שמוגדרת כגלויה. קוד החבילה כלול בתלות שאומצה ב־#6126; יתרת מדיניות השילוב ובדיקות המכשירים במעקב M02/Q02.

**קבלה משותפת:** לכל משימה בדיקת רגרסיה ומדידת לפני/אחרי לפי M01/Q01. S04/S05/S08 מגינים על תקינות המשאבים והתוכן; אופטימיזציות מאושרות לפי מדידה, בלי לפגוע בעברית, בחדות, בניווט ובהדפסה. פרטי הסבב כוללים גם את HEAD החדש של אוצריא ואת מגבלות האימות.

## סבב שלישי — משימות המשך לאחר אימות הגרסה הנצרכת

[הדוח המלא, מקורות קוד קבועים, שחזורים ותנאי קבלה](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7246854707) · [קוד האבחון](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7246848001). כל סעיף להלן מפנה להסבר בעל אותו ID בדוח. אלה תשעה מסלולים נוספים והשלמת כיסוי אחת של E11; הסימון הישן של מימושים שהושלמו נשמר.

- [ ] **T01 — P1, חבילה ושילוב:** להפריד repaint/עדכון חיפוש מ־relayout ולהימנע מסריקת מידות כל הספר בשינוי צבע או progress ללא שינוי geometry. קבלה: 20 notifications/rebuilds בספרי 100/1,000/10,000 עמודים ללא O(N) scans; שינוי geometry אמיתי עדיין תקין.
- [ ] **T02 — P1, חיפוש:** לחלק התאמות תוך־עמודיות למנות שמפנות זמן לתור האירועים ולבדוק generation. קבלה: ביטול רץ לפני יצירת כל 50,000 התוצאות; סדר, completeness ו־maxResults נשמרים.
- [ ] **T03 — P1, אוצריא/native:** למדוד ולחלק compose/import/reorder ל־batches cooperative כדי שרינדור נראה לא יחכה לייצוא כולו. לשמר gate, vector/RTL ו־cleanup; להגדיר במפורש את מגבלת SaveAsCopy האטומית.
- [ ] **T04 — P1 תקינות, native HTTP:** לקבע representation/validator בין בקשות Range ולמנוע hybrid של בלוקים משתי גרסאות באותו אורך. לכסות ETag שהשתנה, 200 fallback ומקור ללא validator חזק; לא להחליף bytes תחת מסמך חי.
- [ ] **T05 — P1 תקינות, Web/S02:** לבודד דיווחי פונטים לפי מסמך ופעולה, כולל await/reload ואותו face בשני מסמכים. לא לשנות את שיתוף payload התקין ולא לשכפל את תיקון native #879.
- [ ] **T06 — P2, אינדוקס:** להוסיף backpressure וביטול עבודות שלא התחילו כאשר timeout משאיר extraction של עמודים שונים ממתין. קבלה: worker חסום אינו גורם לתור בלתי מוגבל; late completion ו־close נשארים בבעלות יחידה.
- [ ] **T07 — P2, Web ranges:** להסיר סריקות/העתקת references ריבועיות בתחזוקת sparse intervals, תוך שימור הקריאה הבינארית, coalescing ובעלות buffers. לבדוק scale וגם תקציב זיכרון לאינדקס.
- [ ] **T08 — P2, Web metadata:** מנות מדידה עם yield לתור האירועים, cancellation/generation ותקרת עבודה; render/cancel ייקרא לפני סיום מדידת 1,000 עמודים. לשמר snapshot ואיחוד צרכנים.
- [ ] **T09 — P2, נגישות:** cache מוגבל של שורות ו־bounds לפי גרסת הטקסט; pan יעדכן transform ללא סריקת charRects מחדש. לשמר labels, סדר קריאה, RTL ופוקוס נגישות.
- [ ] **T10 — P2, השלמת E11:** לאפשר partial reuse גם ב־goToPosition לפי content/scale/coverage, בלי release בלתי מותנה. להוסיף אותו רצף ניווט לשני ה־APIs ובדיקת תקציב מקומי/משותף; לא נמצא כרגע שימוש ב־API הזה באוצריא.

**מועמד P3 למדידה בלבד:** hover בעמוד עתיר קישורים עדיין סורק את המלבנים. אין להוסיף אינדקס לפני בדיקת עלות אמיתית ותקציב; פרטים בדוח. אין לטעון לחיסכון כולל על סמך operation counters או זמני debug.

## Comments
**yom-chadash** 2026-11-19T11:33:
# סבב בדיקה שני — 17 משימות נוספות לחיסכון בעבודה ובזיכרון

נערכה סריקה נוספת של שלושה סוכנים ושל הסוקר הראשי, מול המשימות שכבר נכללו ב־#5538. המיקוד בסבב הזה: פונטים ובעלות על נתוני מקור, טעינה חוזרת של מטא־דאטה, עדכוני widgets ומטמונים, שכבת החיפוש באוצריא, ואלגוריתם מטמון ה־Range ב־Web.

**גרסאות:** upstream נשאר ב־7bc7928882e4f445e21af9860d42f88e68816102; ה־fork הנצרך נשאר f8f29ee20d8cd895122fccba35439f888a9135e8. ענף dev של אוצריא התקדם ל־[4d4e7011b18363552baf70e69d5f7e6d33c7a670](https://github.com/Otzaria/otzaria/commit/4d4e7011b18363552baf70e69d5f7e6d33c7a670). אומת שאין שינוי בקובצי PDF/printing/indexing, ב־lib/main.dart או בתלויות הרלוונטיות לעומת הסבב הראשון. קישורי אוצריא להלן מוצמדים ל־HEAD הזה.

**ראיות חדשות:** ארבע בדיקות אבחון של קוד JavaScript האמיתי הורצו על שני ה־SHAs של pdfrx: HTTP fallback, הורדות מקבילות לאותו בלוק, סיבוכיות חיפוש בלוק ומטמון פונטים. ה־HTTP, ה־native והאחסון המדומים מצוינים בכל תרחיש. שני מודלים נוספים סופרים פעולות בלולאות שנגזרו מהמקור; הם אינם הרצת Dart או מדידת FPS/CPU/RSS. לא הותקן כאן Flutter/Dart, ולא נטענת האצה מספרית של אוצריא.

## S01 — לשתף את גוף הפונט בין aliases ולעדכן את המטמון בהדרגה
**תחום:** חבילה, native + Web; **P2**.

ב־native, כל addFontFile יוצר _FontSource חדש; קריאת טבלה דרך fullData טוענת ושומרת את כל הקובץ. addFontData יוצר עותק Uint8List נוסף. אין שיתוף בין רישומים נפרדים של אותו קובץ/תוכן תחת שמות PDF שונים. באוצריא fallback יכול למפות שמות שונים לאותו Tinos או קובץ מערכת. ב־Web המטמון המתמיד ממופתח לפי face, ו־reloadFonts טוען את כל הרשומות מחדש גם ללא שינוי. handles חיים ממשיכים להחזיק מקורות קודמים.

מקורות: [רישום מקורות native](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L292-L332), [fullData](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L503-L542), [reload/getAll ב־Web](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L2144-L2205), [מיפוי aliases](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L2287-L2301), [fallback באוצריא](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/pdf_book/utils/pdf_font_fallback.dart#L112-L141).

**תחולת native:** הממצא נוגע למצב שבו ה־custom font mapper מותקן. עם useProcessWidePdfiumGate המימוש מדלג על התקנתו; אין לייחס את אותה החזקת מקורות גם למצב הזה. מקורות הקובץ ב־native נטענים במלואם רק בשימוש הראשון, ולא כל פונט שנסרק נטען מיד כולו. [תנאי ההתקנה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L75-L77).

**שחזור:** ב־mapper האמיתי עם native/store מדומים, שלושה aliases של אותם 4,096 bytes החזיקו שלושה buffers — 12,288 bytes. reload ללא שינוי, כאשר שלושה handles ישנים נשארו חיים, הגדיל את הבעלות לשישה buffers — 24,576 bytes. שחרור ה־handles הוריד חזרה לשלושה. זהו retention מיותר שנמדד בבעלות buffers, לא הוכחת leak בלתי מוגבל ולא RSS.

**משימה וקבלה:** מקור משותף לפי תוכן או זהות קובץ/גרסה ו־font offset, טבלת aliases נפרדת ועדכון הרשומות שהשתנו בלבד. למדוד גם disk/IndexedDB וקריאות קובץ. עשרות aliases של פונט אחד אינם שומרים עשרות עותקי payload; reload ללא שינוי אינו קורא ומחליף את כל ה־payloads. לשמר weight/italic/charset/TTC ולשמור מקור חי כל עוד PDFium מחזיק handle; פינוי רק לפי בעלות ותקציב מפורשים.

## S02 — לאחד פתרון ורישום של אותו פונט בין מסמכים
**תחום:** חבילה ושילוב באוצריא; **P2**.

prepare כבר מאוחד באמצעות Future משותף. לעומתו loadMissingFonts מסיר כפילויות רק בתוך קריאה אחת; _registeredFaces מתעדכן אחרי await, וה־resolver מופעל עוד לפני בדיקת הסט. שני מסמכים יכולים לפתור/לטעון/לרשום אותו targetFace במקביל, וכל קריאה שבה נרשם פונט מפעילה reloadFonts. זה עשוי לצבור I/O, העתקות, טעינת מטמון מחדש ופתיחות חוזרות של מסמכים.

מקורות: [resolve/register/reload](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/pdf_font_resolver.dart#L241-L321), [פתיחה מחדש לאחר fallback](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/pdf_book/utils/pdf_font_fallback.dart#L25-L50).

**משימה וקבלה:** single-flight של resolution/loading/registration עם מפתח הכולל מאפייני query, context ודור תצורת הפונטים; איחוד reloads לאצווה. במבחן מקביל של עשרה מסמכים הזקוקים לאותו פונט מתקבל רישום אחד לכל זהות רלוונטית, בלי כפל הורדות. כל ממתין מקבל תוצאה שמאפשרת לו לרענן את המסמך שלו — אין להחזיר לו בטעות "לא נטענו פונטים" ולמנוע התאוששות. כשל משחרר את הבקשה המשותפת ומאפשר retry. איפוס/reconfigure לא משאירים _registeredFaces שאינו תואם ל־backend.

## S03 — להקטין העתקות של קלט PDF ועבודה סינכרונית לפני פתיחה
**תחום:** API של החבילה, בעיקר Web/openData; **P2**.

ב־Web, openData מקבל allowDataOwnershipTransfer אך אינו מעביר transfer list; בכל ניסיון סיסמה נשלח שוב המסמך המלא. בלי sourceName נוצר SHA-256 סינכרוני של כל הקלט גם ב־Web וגם ב־native. במסלול native של openData קיימת גם לולאת העתקה בית־בית אל חוצץ הקריאה. אין לייחס זאת ל־openFile של אוצריא או ל־PrintPdfSource, שכבר נותן שם ומשתמש ב־setRange.

מקורות: [Web openData/hash](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/wasm/pdfrx_wasm.dart#L203-L229), [לולאת ניסיון סיסמה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/wasm/pdfrx_wasm.dart#L298-L327), [native hash/copy](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L668-L743), [חוזה ownership](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/pdf_document.dart#L83-L102).

**משימה וקבלה:** להעלות נתונים ל־worker פעם אחת ולנסות סיסמאות באמצעות מזהה מקור; לכבד ownership transfer רק כאשר הותר ובטוח, כולל typed-data subviews ו־offset/length. כשל/ביטול משחרר מקור. לבדוק hashing ברקע או מזהה יציב שמספק הצרכן, ולהשתמש בהעתקה קבוצתית ב־native כשאפשר. במדידת PDF גדול + כמה סיסמאות, מספר העברות הקלט המלא אינו גדל עם מספר הניסיונות; אין detach של buffer שהצרכן עדיין רשאי להשתמש בו. דגל ההעברה מתועד כ־Web-only, ולכן התעלמות ממנו ב־native אינה לבדה הפרת חוזה.

## S04 — בעלות יחידה בעת כשל פתיחת native וקריאות קצרות
**תחום:** native; **P1 תקינות ומשאבים**.

לאחר יצירת pdfDoc, catch ב־fromPdfDocument מפעיל dispose בלי await. במקביל, catch ב־openCustom משחרר את input buffer או file-access באופן עצמאי. ה־disposeCallback מיועד לשחרר אותו משאב לאחר סגירת PDFium. כשל בטעינת metadata/הודעת fonts יכול לכן להוביל לפינוי מוקדם ולמסלול פינוי כפול. כשל עוד לפני יצירת pdfDoc מחייב לבדוק גם מי סוגר את handle שכבר נפתח. זהו ממצא מסלולי בעלות בקוד; לא הורצה קריסת native.

בנוסף, המסלול ששומר את כל קלט openCustom בזיכרון מתעלם ממספר הבתים שהחזיר read; מסלול on-demand כבר בודק שהקריאה מלאה.

מקורות: [בעלות input/catch](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L759-L823), [יצירה ו־catch](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1066-L1126), [disposeCallback לאחר close](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1527-L1540), [בדיקת read on-demand](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfium_file_access.dart#L18-L25).

**משימה וקבלה:** state ברור להעברת בעלות ו־cleanup שניתן להפעיל בבטחה פעם נוספת; await לסגירה לפני שחרור backing storage. fault injection בכל שלב מוכיח close/free/destroy בדיוק פעם אחת, ללא handle יתום וללא קריאה לחוצץ ששוחרר. short/zero/negative read נדחה או מושלם לפי חוזה מתועד, בלי להעביר ל־PDFium זיכרון שלא מולא. לכסות מעל/מתחת לסף הקלט ו־onDispose שזורק.

## S05 — reloadPages שמרענן באמת, ומשלים שינוי במספר העמודים
**תחום:** native; **P1 תקינות, P2 תזמון**.

החוזה אומר ש־pageNumbersToReload=null מרענן את כל העמודים. המימוש מתחיל בסט ריק ומוסיף רק עמודים שנוספו: כאשר המספר לא השתנה לא נטען אף עמוד. כאשר מספר העמודים קטן, Iterable.generate מקבל אורך שלילי. מעבר לכך, רשימה מפורשת גדולה נמדדת בקריאת worker אחת בעדיפות גבוהה, ללא חלוקת העבודה הקיימת בפתיחה הדרגתית.

מקורות: [חוזה reload](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/pdf_document.dart#L305-L308), [המימוש](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1381-L1447), [חלוקה קיימת למדידות](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1233-L1274).

**משימה וקבלה:** להבחין בין null, רשימה ריקה ורשימה מפורשת; להתאים pages להוספה/מחיקה ולפרסם invalidation נכון לטקסט, קישורים ותמונות. לחלק רענון גדול למנות עם lifetime ותעדוף תקינים. שינוי native ואחריו reloadPages() מתבטא במציג; מחיקת עמוד אינה זורקת בגלל אורך שלילי; רענון אלפי עמודים אינו מרעיב render נראה. לתאם עם S08 כדי שחיסכון ברינדור לא יציג תוכן ישן.

## S06 — rebuild של PdfDocumentViewBuilder אינו פותח מחדש אותו מסמך
**תחום:** widget ציבורי; **P1 לעבודה מיותרת/תקינות lifecycle**.

didUpdateWidget משווה את אובייקט documentRef ולא את key שלו. constructors מסוג file/asset/uri יכולים ליצור ref חדש עם אותו key בכל rebuild. כאשר ה־builder הוא המאזין האחרון ו־autoDispose מופעל, הסרת המאזין הישן מפנה את ה־listenable ואת המסמך; החיבור הבא יוצר טעינה חדשה של אותו מקור.

מקורות: [השוואת ref](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_widgets.dart#L175-L217), [פינוי כשהמאזין האחרון עוזב](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/pdf_document_ref.dart#L483-L507).

**משימה וקבלה:** להשתמש בזהות המשאב לפי key וב־listenable מוחזק, עם טיפול מפורש בשינוי שמשמעותו reload. עשרות rebuilds עם אותו מקור/אותו key גורמים לפתיחה אחת, בלי מחזורי dispose/render חדשים. שינוי key אמיתי עדיין מחליף את המסמך. לבדוק גם שני צרכנים ו־autoDispose=false. באוצריא ה־thumbnail panel משתף ref קיים; אין לייחס לו אוטומטית את תרחיש ה־constructor החדש.

## S07 — טעינת metadata הדרגתית אחת לכל מסמך
**תחום:** builder/engine ואוצריא; **P1 למדידה ותיקון כפל עבודה**.

_onDocumentChanged של ה־builder מחדש subscription ומפעיל loadPagesProgressively בכל הודעה, גם כשזה אותו document. התקדמות הורדת range מודיעה למאזינים. בנוסף, viewer ו־thumbnail builder יכולים ליזום טעינה הדרגתית במקביל. ב־native לכל קריאה יש snapshot ותור מדידה משלה, ללא Future משותף לכל המסמך; המדידות יכולות לחפוף ולהוסיף אירועים ועבודה על כל רשימת העמודים. PdfViewer עצמו כבר מכיל guard לפי זהות המסמך.

מקורות: [הפעלת loader חוזרת](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_widgets.dart#L207-L217), [התראות progress](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/pdf_document_ref.dart#L547-L550), [מצב מקומי לכל טעינה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1138-L1229), [thumbnail builder](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/pdf_book/view/pdf_thumbnails_screen.dart#L150-L165).

**הבדל backend:** ב־WASM כבר יש synchronized סביב הטעינה ההדרגתית; אין לייחס לו את אותה חפיפה של מדידות native. קריאות חוזרות עדיין נצברות ומבצעות עבודה לאחר מכן. [המסלול ב־WASM](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/wasm/pdfrx_wasm.dart#L475-L529).

**משימה וקבלה:** single-flight/תזמון משותף למדידות לפי מסמך, איחוד יעדי עמודים ושמירת callbacks לכל צרכן; guard על התחלת טעינה ב־builder. לאפשר thumbnail לצרוך עמודים שכבר נמדדו בלי להתחיל סריקה מלאה נוספת. בבדיקה עם viewer+thumbnail ועדכוני רשת צפופים, מוני מדידות לעמוד אינם מוכפלים לפי מספר ההודעות/הצרכנים; ביטול צרכן אחד אינו מבטל עבודה הנחוצה לאחר.

## S08 — זהות תוכן נפרדת מזהות geometry במטמון התמונות
**תחום:** viewer/cache; **P1 תקינות של אופטימיזציה**.

הימנעות מרינדור חוזר אחרי מדידת גודל היא שיפור קיים שכדאי לשמור. אך makeCacheImageForPageDirty משווה רק width/height/rotation. _onDocumentEvent מפעיל אותה גם עבור שינוי תוכן או moved. החלפת שני עמודים שכבר רונדרו ובעלי אותם ממדים יכולה להשאיר תמונות מהסדר הישן; מידות זהות אינן הוכחה לתוכן זהה.

מקורות: [אירועי שינוי](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L737-L747), [החלטת תקפות](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L5453-L5472), [fingerprint גיאומטרי](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L5579-L5585), [אירוע moved/modified](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1453-L1482).

**משימה וקבלה:** content revision/source identity לצד geometry revision, ו־remap בטוח כאשר עמוד זז. מבחן עם עמודים שווי־גודל אך שונים בצבע/תוכן מוכיח reorder ו־native content reload נכונים. מדידה בלבד עם geometry זהה עדיין חוסכת render; אין לתקן באמצעות מחיקה גורפת של כל תמונות הספר בכל אירוע.

## S09 — שינוי בתקציב משותף אינו בונה מחדש כל מציג פעיל
**תחום:** viewer/shared budget; **P2**.

commit מוצלח משחרר reservation ומזמן notification; כל viewer נראה המשתמש בתקציב מפעיל _invalidate, גם אם המטמון שלו לא השתנה ואינו ממתין להקצאה. _invalidate מזרים עדכון ל־StreamBuilder ומפעיל גם עדכון visibleRenderState. כבר קיימת איחוד התראות בתוך microtask, אך השלמות render נפרדות עדיין יוצרות fanout בין מציגים.

מקורות: [איחוד microtask](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_image_cache_budget.dart#L134-L140), [commit/dispose](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_image_cache_budget.dart#L163-L189), [listener](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2410-L2412), [rebuild](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L840-L850), [invalidate](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L3035-L3039).

**משימה וקבלה:** להפריד שינוי תמונה בבעלות viewer מהתפנות capacity; להעיר capacity waiters בלבד או להשתמש בדורות/איחוד עדכונים מתאים. למדוד 2/5 מציגים נראים, כאשר רק אחד טוען. מציג מוכן שאין לו שינוי אינו עושה build/paint על כל completion של שכנו; מציג חסום בתקציב כן מתעורר כשאפשר להתקדם. לא להסיר התראות עיוור וליצור starvation. טאבים מוסתרים כבר מסוננים כאן.

## S10 — נרמול עברית: לחשב מאפייני token פעם אחת ולהעתיק רק כשצריך
**תחום:** טקסט native; **P2**.

בדיקת _sameLine מחשבת שוב את bounding box של ה־token הראשון עבור כל token אחר. comparator של המיון מחשב מחדש boxes של שני tokens בכל השוואה. נוסף לכך, נוצרות מראש רשימות codes/boxes לכל העמוד, גם כשהפונקציה תחזיר בסוף את הטקסט המקורי. אוצריא מפעילה גם normalizeHebrewText וגם decodeLegacyHebrewText, ולכן זה מסלול רלוונטי לה.

מקורות: [העתקות ובדיקת שורה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/pdf_hebrew_text_normalizer.dart#L41-L109), [box/mיון](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/pdf_hebrew_text_normalizer.dart#L226-L242), [הפעלה באוצריא](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/main.dart#L365-L368).

**מודל פעולות בלבד:** בשורה סינתטית עם token ראשון בן 1,000 תווים ועוד 1,000 tokens בני שני תווים, בדיקת השורה לבדה מבקרת 1,004,000 מלבני תווים; חישוב חד־פעמי של boxes דורש 3,000 ביקורים. זהו מקרה מחמיר של סיבוכיות, לא פרופיל של ספר טיפוסי או הבטחת האצה.

**משימה וקבלה:** token descriptors עם bounds/direction/classification מחושבים מראש, ו־copy-on-write תוך התחשבות ב־legacy decoding. לבחון ספרים רגילים לצד OCR עם שורות חריגות. הפלט וסידור charRects זהים עבור ניקוד, מספרים, סימני פיסוק, mixed scripts ו־Windows-1255; למדוד allocations ועבודה לעמוד, ולא להסיר נרמול כדי להשיג מספר טוב.

## S11 — אוצריא: עדכון תוצאות חיפוש לפי העמוד שהשתנה
**תחום:** שכבת האפליקציה; **P1 למדידה ותיקון עבודה מצטברת**.

keptMatchCount מזהה רק הרחבה בסוף רשימת התוצאות. כאשר החיפוש מתחיל באמצע הספר וחוזר לתחילתו, תוצאות מוקדמות מתווספות לפני הקודמות; keptCount חוזר 0, והרשימה, אובייקטי SearchResult וה־snippets נבנים מחדש. שדרוג עץ התוצאות ב־upstream שב־M02 אינו פותר את ההעתקות האלה בשכבת האפליקציה.

מקורות: [זיהוי prefix בלבד](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/pdf_book/view/pdf_search_screen.dart#L213-L224), [יצירת התוצאות מחדש](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/pdf_book/view/pdf_search_screen.dart#L813-L841), [התחלה מחדש מעמוד היעד](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/pdf_book/view/pdf_search_screen.dart#L601-L610).

**מודל פעולות בלבד:** 1,000 עמודים × 10 תוצאות, פרסום כל 10 עמודים: התחלה בעמוד 1 מייצרת 10,000 תוצאות; התחלה בעמוד 501 ואז wrap מייצרת במצטבר 382,500. תדירות הפרסום במודל נבחרה במפורש; היישום בפועל מוגבל בזמן בין הודעות, ולכן זה אינו מספר שנמדד באפליקציה.

**משימה וקבלה:** תוצאות/קבוצות במנות לפי page+query generation וזהות match יציבה; לחשב snippet רק לתוצאה חדשה או לפי צורך תצוגה. בניסוי wrap, הוספת batch אינה בונה מחדש את כל התוצאות הקודמות. לשמור mapping לניווט, מיון, מספרי התאמה, קיבוץ וגלילה לעמוד נוכחי. בדיקות גם מול ה־fork וגם אחרי M02.

## S12 — הדגשה אחרי חיפוש מתקדם אינה צריכה לסרוק שוב כל עמוד
**תחום:** אוצריא + API לחיפוש מוגבל בעמודים; **P2**.

החיפוש המתקדם כבר מחזיר תוצאות עם מספרי עמודים. _updateAdvancedHighlight בונה תבנית ואז _schedulePdfHighlight מתחיל סריקת pdfrx ללא הגבלת עמודים, כדי למצוא את מיקומי ההדגשות. בכך נסרקים גם עמודים שאינם תוצאות. זהו כפל סריקה שונה מהקטנת עלות extraction לכל עמוד בסעיף E03.

מקורות: [תוצאות → תבנית הדגשה](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/pdf_book/view/pdf_search_screen.dart#L651-L659), [התחלת סריקה מלאה](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/pdf_book/view/pdf_search_screen.dart#L461-L474), [ניווט לתוצאת המנוע](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/pdf_book/view/pdf_search_screen.dart#L486-L490).

**משימה וקבלה:** אפשרות page set/range או lazy highlighting לעמודי תוצאות ולעמוד הנראה; הרחבה בעת ניווט כשנדרשת לפי חוזה המוצר. מסמך של אלפי עמודים עם מספר תוצאות קטן אינו מחלץ geometry מכל הספר רק לשם ההדגשה. אין לשנות את משמעות החיפוש הפשוט, את fuzzy/proximity/alternate words או את היכולת להדגיש עמוד שאליו המשתמש ניווט. תוצאות ה־index יכולות להיות חלקיות: לציין completeness ולהימנע מהנחה שכל יתר העמודים בהכרח ריקים.

## S13 — Web: להשתמש בתשובת HTTP 200 שכבר הורדה
**תחום:** Web, preferRangeAccess=true; **P1 לחיסכון מיותר ברשת ובפתיחה**.

כאשר שרת מתעלם מ־Range ומחזיר 200, PdfRangeCache.download קורא ושומר את כל הגוף ואז מחזיר false. loadDocumentFromUrlWithRangeAccess מחזיר null, ו־loadDocumentFromUrl מבצע fetch מלא נוסף. זו הורדה כפולה ממש; fallback מלא בפני עצמו הוא התנהגות לגיטימית.

מקורות: [מסלול fallback](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L736-L765), [קריאת גוף 200](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L1004-L1023), [זריקת תוצאת range](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L1061-L1077).

**שחזור בקוד האמיתי עם fetch מדומה:** מסמך 1 MiB גרם לשתי בקשות — הראשונה Range: bytes=0-65535 והשנייה ללא Range — ולקריאת 2 MiB של גופי תשובות לפני מסירת קלט של 1 MiB לטעינה. אין כאן מדידת רשת חיצונית.

**משימה וקבלה:** להעביר את הגוף שכבר התקבל למסלול פתיחה מלאה עם בעלות ברורה. שרת ללא Range גורם לגוף מלא אחד בלבד; אין כפילות התקדמות או שמירת העותק הישן לאחר המעבר. לכסות password retry, cancellation, credentials ותשובה 200 אחרי שכבר התקבלו חלקים.

## S14 — Web: לאחד הורדות חופפות ולספור את הזיכרון הנשמר באמת
**תחום:** Web range cache; **P2**.

download בודק רק ranges שהושלמו; אין מפת בקשות בתהליך. פקודות worker אסינכרוניות יכולות לחפוף, ולכן שתי קריאות לאותו בלוק יכולות לעבור יחד את בדיקת המטמון. addData מוסיף כל chunk ל־chunks אך bytesCached סופר את איחוד הטווחים בלבד: payload כפול נשאר בזיכרון בלי להופיע במונה הזה.

מקורות: [addData](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L944-L969), [download](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L1004-L1043), [פקודות אסינכרוניות](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L2977-L3014).

**שחזור בקוד האמיתי עם fetch דחוי:** שתי קריאות שונות בתוך אותו בלוק 64 KiB יצרו שתי בקשות ושני chunks; bytesCached היה 65,536 בעוד payloads בבעלות המטמון הסתכמו ב־131,072 bytes.

**משימה וקבלה:** single-flight לפי בלוקים/טווחים חופפים, אחסון שאינו משאיר עותקים חופפים, ומונה payload bytes נפרד מכיסוי לוגי. מאה בקשות ממתינות לאותו בלוק אינן מורידות ושומרות מאה עותקים; כשל/ביטול לא משאיר Promise תקוע. תקצוב זיכרון ופינוי צריכים לכבד את חוזה הקריאה הסינכרוני של PDFium ואת lifetime של S13/R02 — אין לפנות bytes שעדיין נדרשים בלי אפשרות אספקה מחדש בטוחה.

## S15 — Web: אינדקס בלוקים במקום חיפוש מתחילת הרשימה בכל read
**תחום:** Web range cache; **P2**.

כל מקטע של read מחפש את ה־chunk באמצעות chunks.find מתחילת הרשימה. קריאה אחת מכל אחד מ־N בלוקים שהורדו בסדר יכולה לבצע N(N+1)/2 בדיקות candidates, אף שהכיסוי כבר רציף. זהו אלגוריתם אחר ממדיניות הורדות הדיסק שב־E10.

מקור: [קריאה מהמטמון](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/assets/pdfium_worker.js#L975-L997).

**שחזור עם המחלקה האמיתית ובלוקים של 64 KiB:** 128/256/512 קריאות על 128/256/512 בלוקים דרשו בהתאמה 8,256/32,896/131,328 בדיקות predicate. נמדדו מוני פעולות, לא זמן או RSS.

**משימה וקבלה:** block map או אינדקס טווחים עם חיפוש נקודתי ו־cursor לקריאה חוצת בלוקים. עלות lookup גדלה לפי מספר הקריאות/המקטעים שנקראו ולא לפי כל ההיסטוריה בכל קריאה. לבדוק chunks בסדר אקראי, חפיפות, קריאה חוצת גבולות ו־full-download fallback. כל עלות האינדקס נכללת במדידת הזיכרון.

## S16 — אוצריא: מטא־דאטה לפי הצורך בהדפסה ובתצוגה המקדימה
**תחום:** אפליקציה, printing; **P2**.

_composeNUp פותח את המקור ללא useProgressiveLoading, גם כאשר מודפסים רק כמה עמודים מספר ארוך; הנתונים שבהם הוא משתמש בצד Dart הם בעיקר pageCount, בעוד הייבוא מתבצע ב־PDFium. פתיחה רגילה מודדת את כל העמודים. גם PrintPreviewController.load ממתין למידות כל טווח ההדפסה לפני ה־render הראשון. בפתיחות המשך כבר יש progressive=true, וסגירת המסמך בין פעולות היא החלטה קיימת למניעת deadlock.

מקורות: [פתיחה לפני קומפוזיציה](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/printing/view/printing_screen.dart#L944-L987), [המתנה למידות הטווח](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/printing/print_preview_controller.dart#L94-L124), [פתיחה מלאה/הדרגתית](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1113-L1117), [מדידת כל העמודים](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1264-L1295), [בעלות המקור](https://github.com/Otzaria/otzaria/blob/4d4e7011b18363552baf70e69d5f7e6d33c7a670/lib/printing/print_pdf_source.dart#L18-L39).

**משימה וקבלה:** להימנע ממדידת כל הספר לצורך ייצוא טווח מצומצם; להראות preview ראשון אחרי מדידת העמודים הנחוצים ולספק גדלים מדויקים לשאר לפי הצורך. למדוד 5 עמודים מתוך ספר של 10,000 לעומת הדפסת כולו, זמן ל־preview ראשון ומספר מדידות. לשמור N-up/RTL/גדלים מעורבים ו־vector output. לא לבטל את serialize/await dispose או להחזיר את מסלול ה־reader שכבר תועד כגורם ל־deadlock; כל שינוי בבעלות מחייב בדיקת viewing+printing.

## S17 — הפסקת magnifier מבטלת גם עבודות שהוזמנו עבורו
**תחום:** viewer במגע/בחירת טקסט; **P2**.

סיום גרירה עוצר ticker ומסמן שאין גרירה. ציור המציג הראשי מוריד pin/needed מתמונות magnifier קיימות, אך אינו מבטל בהכרח את timers/tokens של ה־magnifier ואת רשימת העמודים הנראים האחרונה שלו. callback של partial בודק שהמציג הראשי נראה, ולא שה־magnifier עדיין מוצג; render שכבר אינו שימושי יכול להתחיל או להסתיים לאחר ההסתרה. מדובר בעבודה מיושנת סופית, לא טענה ללולאה אינסופית או leak.

מקורות: [סיום גרירה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L4864-L4872), [הורדת pins בלבד](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2377-L2385), [timer של partial](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L3293-L3323), [מטמון נפרד למגדלת](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L4757-L4777).

**משימה וקבלה:** lifecycle/generation מפורש למגדלת; ביטול timers ובקשות שטרם התחילו, ביטול שיתופי לפעילות קיימת ושחרור תוצאות מאוחרות. drag קצר שנגמר לפני partial delay אינו מתחיל רינדור מגדלת מאוחר; לא מתחילות עבודות חדשות אחרי ההסתרה; לאחר שהביטול והעבודות הקיימות הסתיימו אין reservation/pin פעיל מטעמה. עד לסיום בפועל, עבודה שכבר פועלת נשארת מחויבת בתקציב. בדיקות צריכות לשמור תמיכה ב־shouldShowMagnifier=true מותאם ובמציג הראשי שנשאר פעיל.

## סדר מימוש והרחבת המדידה

S13 ו־S06 הם מסלולים ממוקדים לחיסכון בעבודה מיותרת. S01/S02, S07 ו־S11 ראויים לפרופיל מוקדם באוצריא; S10 מחייב corpus של עברית לצד מקרי קצה. S04/S05/S08 הם שערי תקינות למשאבים ולמטמון. להרחיב את M01/Q01 עם counters של font payloads, פתיחות למסמך, מדידות לעמוד, בניית snippets, התראות למציג, range requests ו־chunk probes.

לכל מימוש: בדיקת רגרסיה, נתוני לפני/אחרי על אותו build ומכשיר, ובדיקה שלא הועבר המחיר מ־CPU לזיכרון או ממהירות לתוכן שגוי. המשימות החדשות מצטרפות לשערי הקבלה הקיימים ב־Issue.


## נספח — שחזורים וספירת פעולות

קוד האבחון מתעד את ההתנהגות לפני תיקון; assertions המזהים תקלה צריכים להתחלף בציפיות תקינות בבדיקות הרגרסיה. אף סקריפט אינו משנה את קוד ה־repository. בדיקות JavaScript הורצו ב־Node v24.22.3. לשמור כל סקריפט מחוץ ל־checkout ולהעביר את נתיב ה־checkout; להריץ מול שני ה־SHAs שבמבוא.

<details>
<summary>א. S13–S15: הורדה כפולה, range מקביל וחיפוש בלוקים — קוד worker אמיתי</summary>

ה־fetch מדומה; מטמון ה־Range וה־URL loader הם הקוד מה־checkout. בבדיקת 200 הוחלפה רק פתיחת ה־PDF הסופית כדי לבודד את ההורדות. ספירת predicates אינה מדידת זמן או זיכרון תהליך.

```bash
node /path/to/round2-root-audit.cjs /path/to/pdfrx
```

```javascript
// Diagnostics against actual checkout code; assertions document pre-fix behavior.
const fs = require('node:fs');
const vm = require('node:vm');
const path = require('node:path');
const assert = require('node:assert/strict');
const root = process.argv[2] || process.cwd();

function context() {
  const c = {
    self: { location: { href: 'round2-audit' } },
    console: { log() {}, warn() {}, error() {} },
    TextEncoder, TextDecoder, Uint8Array, Uint8ClampedArray, Float32Array,
    ArrayBuffer, onmessage: null, postMessage() {},
    fetch() { throw new Error('Unexpected external network access'); },
  };
  vm.createContext(c);
  vm.runInContext(fs.readFileSync(path.join(root, 'packages/pdfrx/assets/pdfium_worker.js'), 'utf8'), c);
  return c;
}

async function fullDownloadFallback() {
  const result = await vm.runInContext(`(async () => {
    const payload = new Uint8Array(1024 * 1024);
    const calls = [];
    let bodyBytesRead = 0;
    fetch = async (_url, options) => {
      calls.push(options.headers.Range || null);
      return {
        status: 200, ok: true,
        headers: { get: key => key === 'content-length' ? String(payload.length) : null },
        arrayBuffer: async () => { bodyBytesRead += payload.length; return payload.slice().buffer; },
      };
    };
    Pdfium.wasmExports = Object.fromEntries([
      'FPDFAvail_Create', 'FPDFAvail_Destroy', 'FPDFAvail_IsDocAvail',
      'FPDFAvail_GetDocument', 'FPDFAvail_IsPageAvail', 'FPDFAvail_IsFormAvail'
    ].map(name => [name, () => { throw new Error('Unexpected native call'); }]));
    loadDocumentFromData = params => ({ inputBytes: params.data.byteLength });
    const opened = await loadDocumentFromUrl({ url: 'https://fixture.test/pdf', preferRangeAccess: true });
    return { requests: calls, bodyBytesRead, openedBytes: opened.inputBytes };
  })()`, context());
  assert.deepEqual(Array.from(result.requests), ['bytes=0-65535', null]);
  assert.equal(result.bodyBytesRead, 2 * result.openedBytes);
  console.log(JSON.stringify({ test: 'actual URL loader; mocked server ignores Range and returns full 200 twice', ...result }));
}

async function concurrentRanges() {
  const result = await vm.runInContext(`(async () => {
    let requests = 0, release;
    const barrier = new Promise(resolve => release = resolve);
    fetch = async () => {
      requests++;
      if (requests === 2) release();
      await barrier;
      return {
        status: 206,
        headers: { get: key => key === 'content-range' ? 'bytes 0-65535/1048576' : null },
        arrayBuffer: async () => new Uint8Array(65536).buffer,
      };
    };
    const cache = new PdfRangeCache('https://fixture.test/pdf', {}, false);
    await Promise.all([cache.download(0, 64), cache.download(128, 64)]);
    return { requests, chunks: cache.chunks.length, uniqueBytes: cache.bytesCached,
      retainedPayloadBytes: cache.chunks.reduce((n, c) => n + c.data.byteLength, 0) };
  })()`, context());
  assert.equal(result.requests, 2);
  assert.equal(result.uniqueBytes, 65536);
  assert.equal(result.retainedPayloadBytes, 131072);
  console.log(JSON.stringify({ test: 'actual PdfRangeCache concurrent reads of one aligned block; mocked fetch barrier', ...result }));
}

function chunkLookup() {
  const results = vm.runInContext(`(() => {
    const results = [];
    Pdfium.memory = { buffer: new ArrayBuffer(8) };
    for (const count of [128, 256, 512]) {
      const cache = new PdfRangeCache('https://fixture.test/pdf', {}, false);
      for (let i = 0; i < count; i++) cache.addData(i * 65536, new Uint8Array(65536));
      let probes = 0;
      cache.chunks.find = function (predicate) {
        return Array.prototype.find.call(this, (item, index, array) => {
          probes++;
          return predicate(item, index, array);
        });
      };
      for (let i = 0; i < count; i++) {
        if (cache.read(i * 65536, 0, 1) !== 1) throw new Error('read failed');
      }
      results.push({ count, reads: count, chunkPredicateCalls: probes, cachedBytes: cache.bytesCached });
    }
    return results;
  })()`, context());
  for (const r of results) assert.equal(r.chunkPredicateCalls, r.count * (r.count + 1) / 2);
  console.log(JSON.stringify({ test: 'actual cache.read with 64 KiB contiguous chunks; counted predicates, not time/RSS', results }));
}

(async () => {
  await fullDownloadFallback();
  await concurrentRanges();
  chunkLookup();
})().catch(error => { console.error(error); process.exitCode = 1; });
```

</details>

<details>
<summary>ב. S01: פונטים זהים תחת aliases ורענון מטמון — mapper/reload אמיתיים</summary>

מיפוי ו־reload מתוך המקור; native ואחסון מדומים, bytes סינתטיים שאינם fixture של פונט אמיתי. הסקריפט סופר buffers שה־mapper מחזיק, ולא RSS או עלות רינדור.

```bash
node /path/to/round2-font-audit.cjs /path/to/pdfrx
```

```javascript
// Temporary audit: executes the actual JS font mapper/cache-reload functions.
// Uses mock native exports and a mock persisted-store read, not PDF rendering or RSS measurement.
const fs = require('node:fs');
const vm = require('node:vm');
const path = require('node:path');
const assert = require('node:assert/strict');
const root = process.argv[2] || process.cwd();
const context = {
  self: { location: { href: 'audit' } },
  console: { log() {}, warn() {}, error() {} },
  TextEncoder, TextDecoder, Uint8Array, Float32Array, ArrayBuffer,
  onmessage: null, postMessage() {},
};
vm.createContext(context);
vm.runInContext(fs.readFileSync(path.join(root, 'packages/pdfrx/assets/pdfium_worker.js'), 'utf8'), context);
(async () => {
  const result = await vm.runInContext(`(async () => {
    Pdfium.memory = new WebAssembly.Memory({ initial: 1 });
    Pdfium.wasmExports = { malloc: () => 32, free() {} };
    pdfFontMapper = new PdfFontMapper();
    const stored = [];
    const payload = new Uint8Array(4096).fill(7).buffer;
    // Independent registrations/messages of identical bytes under distinct PDF faces.
    for (const face of ['AliasA', 'AliasB', 'AliasC']) {
      const data = payload.slice(0);
      pdfFontMapper.addFontData({ face, data, resolvedFace: 'SameFallbackFont' });
      stored.push({ face, data: data.slice(0), resolvedFace: 'SameFallbackFont' });
    }
    function snapshot() {
      const cached = new Set(Object.values(pdfFontMapper.cachedFontsByFace).map(font => font.data.buffer));
      const retained = new Set([...Object.values(pdfFontMapper.cachedFontsByFace),
        ...Object.values(pdfFontMapper.mappedFonts)].map(font => font.data.buffer));
      return { cachedSourceBuffers: cached.size, retainedSourceBuffers: retained.size,
        retainedSourceBytes: [...retained].reduce((sum, buffer) => sum + buffer.byteLength, 0) };
    }
    const initial = snapshot();
    // Simulate PDFium retaining handles obtained from the real mapper across a reload.
    const handles = ['AliasA', 'AliasB', 'AliasC'].map(face =>
      pdfFontMapper._createMappedFontHandle(pdfFontMapper.cachedFontsByFace[face]));
    let storeReadCalls = 0;
    let recordsRead = 0;
    PdfFontPersistentCache.instance = { async loadAll() {
      storeReadCalls++;
      recordsRead += stored.length;
      // An IndexedDB getAll returns materialized records; emulate fresh buffer ownership.
      return stored.map(record => ({ ...record, data: record.data.slice(0) }));
    } };
    await reloadFonts();
    const afterUnchangedReload = snapshot();
    await reloadFonts();
    const afterSecondReload = snapshot();
    for (const handle of handles) pdfFontMapper.deleteFont(0, handle);
    const afterHandleRelease = snapshot();
    return { inputBytes: payload.byteLength, initial, afterUnchangedReload,
      afterSecondReload, afterHandleRelease, storeReadCalls, recordsRead };
  })()`, context);
  assert.equal(result.initial.cachedSourceBuffers, 3);
  assert.equal(result.afterUnchangedReload.retainedSourceBuffers, 6);
  assert.equal(result.afterHandleRelease.retainedSourceBuffers, 3);
  assert.equal(result.storeReadCalls, 2);
  assert.equal(result.recordsRead, 6);
  console.log(JSON.stringify({ test: 'actual worker font-mapper/reload code; mock native and persistent store; synthetic bytes; not RSS', ...result }, null, 2));
})().catch(error => { console.error(error); process.exitCode = 1; });
```

</details>

<details>
<summary>ג. S10–S11: מודלים נגזרי־מקור לספירת פעולות — אינם הרצת Dart</summary>

הסקריפט בודק שהתבניות הרלוונטיות נמצאות במקור ומדגים את הלולאות במודל Python. הוא אינו מריץ את המנרמל או ממשק אוצריא, אינו מודד תדירות הודעות אמיתית ואינו benchmark של האפליקציה.

```bash
python /path/to/round2-text-models.py /path/to/pdfrx /path/to/otzaria
```

```python
"""Source-derived operation-count models, NOT Dart/Flutter execution or timing.

Models only the loops identified in source; counts are not end-to-end speedups.
"""

from pathlib import Path
import json
import sys

UPSTREAM = Path(sys.argv[1])
APP = Path(sys.argv[2])
normalizer = (UPSTREAM / 'packages/pdfrx_engine/lib/src/pdf_hebrew_text_normalizer.dart').read_text()
assert '_sameLine(_tokenBox(boxes, tokens.first.$1, tokens.first.$2), _tokenBox(boxes, t.$1, t.$2))' in normalizer
search_ui = (APP / 'lib/pdf_book/view/pdf_search_screen.dart').read_text()
assert 'identical(matches.first, previous.first)' in search_ui
assert 'identical(matches[previous.length - 1], previous.last)' in search_ui
assert 'if (keptCount == 0) _searchResults = [];' in search_ui


def normalizer_same_line_guard(first_length, following_count):
    # All boxes share a nonzero-height baseline, so every sameLine check succeeds.
    lengths = [first_length] + [2] * following_count
    boxes = [(i, 10, i + 1, 0) for i in range(sum(lengths))]
    tokens = []
    start = 0
    for length in lengths:
        tokens.append((start, start + length))
        start += length
    visits = 0

    def token_box(token):
        nonlocal visits
        left = bottom = float('inf')
        right = top = -float('inf')
        for i in range(*token):
            visits += 1
            l, t, r, b = boxes[i]
            left, top, right, bottom = min(left, l), max(top, t), max(right, r), min(bottom, b)
        return left, top, right, bottom

    def same_line(a, b):
        h = max(abs(a[1] - a[3]), abs(b[1] - b[3]))
        return h > 0 and abs((a[1] + a[3]) / 2 - (b[1] + b[3]) / 2) < h * .5

    current = not any(not same_line(token_box(tokens[0]), token_box(t)) for t in tokens)
    current_visits = visits
    visits = 0
    precomputed = [token_box(t) for t in tokens]
    proposed = not any(not same_line(precomputed[0], box) for box in precomputed)
    assert current == proposed
    assert current_visits == first_length * len(tokens) + sum(lengths)
    return dict(first_token_characters=first_length, following_tokens=following_count,
                total_character_rectangles=len(boxes), current_box_character_visits=current_visits,
                precomputed_box_character_visits=visits)


def app_result_mapping(page_count, matches_per_page, notify_every_pages, start_page):
    pages = [[object() for _ in range(matches_per_page)] for _ in range(page_count)]
    batches = {}
    previous = []
    mapped_count = grouping_count = publications = 0
    order = list(range(start_page - 1, page_count)) + list(range(start_page - 1))
    for scanned, page in enumerate(order, 1):
        batches[page] = pages[page]
        if scanned % notify_every_pages and scanned != page_count:
            continue
        matches = [match for p in sorted(batches) for match in batches[p]]
        kept = 0
        if previous and len(matches) >= len(previous):
            if matches[0] is previous[0] and matches[len(previous) - 1] is previous[-1]:
                kept = len(previous)
        mapped_count += len(matches) - kept
        # New SearchResult list identity resets grouping; append keeps prior groups.
        grouping_count += len(matches) - kept
        previous = matches
        publications += 1
    return dict(page_count=page_count, matches_per_page=matches_per_page,
                notification_batch_pages=notify_every_pages, start_page=start_page,
                publications=publications, final_matches=len(previous),
                result_constructions_and_snippet_calls=mapped_count,
                grouping_result_visits=grouping_count)


print(json.dumps({
    'evidence_kind': 'source-derived deterministic loop models; no Dart/Flutter or frame-time measurement',
    'normalizer_same_line_guard': [normalizer_same_line_guard(n, n) for n in (500, 1000, 2000)],
    'app_results_append': app_result_mapping(1000, 10, 10, 1),
    'app_results_wraparound': app_result_mapping(1000, 10, 10, 501),
    'app_results_wraparound_twice_pages': app_result_mapping(2000, 10, 10, 1001),
}, indent=2))
```

</details>

**yom-chadash** 2026-11-19T11:38:
@palmoni5 
שים לב ששיפורים רבים בupstream אנו לא צורכים.
בנוסף, שים לב ששוחררה היום גרסה חדשה.

**Y-PLONI** 2026-11-19T13:29:
@palmoni5 
כשאתה מבצע משימות - **חובה** לסמן כאן!

**yom-chadash** 2026-11-19T13:41:
## בוצע — S05/S06/S13/R06; ארבעת ה־PRים מוזגו ל־pdfrx

הסוכן הראשי ושלושה סוכנים עבדו במקביל, משימה אחת לכל סוכן, בהתאם לחלוקה שנרשמה כאן **לפני תחילת המימוש**. ארבעת ה־PRים נפתחו אל `espresso3389/pdfrx:master`:

| משימה | אחראי | PR | תיקון ותוצאה שנמדדה |
|---|---|---|---|
| **S06** | הסוכן הראשי | [pdfrx#840 — Preserve document builder loads across equal resource keys](https://github.com/espresso3389/pdfrx/pull/840) | שמירת המסמך וה־listenable כאשר ה־resource key לא השתנה. לאחר 100 rebuilds לאותו קובץ: **101 פתיחות → 1**, ו־**100 סגירות → 0** בזמן ה־rebuilds. |
| **S05** | סוכן native | [pdfrx#841 — Fix native page reloads and yield between measurement chunks](https://github.com/espresso3389/pdfrx/pull/841) | תיקון reloadPages ללא פרמטר, הוספת/מחיקת עמודים, ניקוי טקסט של עמודים שהוסרו ורענון במנות. בבדיקת 128 עמודים עם עלות מבוקרת של 2ms לעמוד, הרינדור הנראה התחיל אחרי **10 מדידות במקום 128**. |
| **R06** | סוכן viewer | [pdfrx#842 — Fix partial-only image eviction and initial load completion](https://github.com/espresso3389/pdfrx/pull/842) | פינוי partials ללא previews וסיום onDocumentLoadFinished. בביקור ב־120 עמודים עם תקציב מקומי 12 KiB: **120 תמונות → 3**, ו־**491,520 → 12,288 בתים של פיקסלים שנשמרו** — ירידה של **97.5%** בתרחיש הבדיקה. |
| **S13** | סוכן Web | [pdfrx#843 — Reuse complete HTTP responses during Web range loading](https://github.com/espresso3389/pdfrx/pull/843) | שימוש בגוף HTTP 200 שכבר התקבל במקום הורדה נוספת. לקובץ 1 MiB: **2 בקשות ו־2 MiB → בקשה אחת ו־1 MiB**. נבדק גם מעבר 206→200 עם PDFium WASM אמיתי, כולל פתיחה, רינדור וסגירה. |

### בדיקות ושילוב

- נוספו **48 בדיקות רגרסיה** בארבעת ה־PRים, עם כיסוי לכשלים, החלפת מסמך, תוצאות מאוחרות, dispose ובעלות על משאבים לפי המסלול.
- כל PR נבדק בנפרד. בדיקות לפני/אחרי הורצו גם מול upstream המקורי `6fcdea49529437946bbfc220d19db99d2a275b97`; פקודות השחזור, התוצאות ומגבלות המדידה מפורטות בכל PR.
- בוצעה גם בדיקת שילוב: כל ארבעת השינויים הוחלו יחד ללא קונפליקטים, ו־**244 בדיקות עברו: 136 מנוע/native, 82 Flutter ו־26 Node/Web**.
- בדיקות analysis ממוקדות, formatting ו־`git diff --check` עברו; סוויטות הרגרסיה נוספו ל־CI המתאים.
- ההעלאה אומתה מול אותם עצי Git שנבדקו מקומית. בדיקות GitHub Actions הופעלו; סטטוס הריצות העדכני מוצג בכל PR.

### תחולת המדידות והמשך המעקב

המספרים הם תוצאות של תרחישי בדיקה נשלטים: ספירת פתיחות, סדר מדידות/רינדור, משך חיי תמונות ונפח payload. **לא נמדדו כאן RSS, GPU או שיפור מקצה לקצה באוצריא.** ב־R06, shared budget כבר הגביל את המטמון גם לפני התיקון; אוצריא כבר משתמשת בו, ולכן אין לייחס לה ירידה של 97.5% בזיכרון מתוך בדיקת התקציב המקומי. ב־S05, שינוי תוכן בלי שינוי גיאומטריה הופרד למשימת S08, שכעת בוצעה ב־[pdfrx#847](https://github.com/espresso3389/pdfrx/pull/847); ב־S13, משימות חיי המשאבים R01/R02 נפרדות.

**S05/S06/S13/R06 מסומנות בגוף ה־issue כ״בוצע״. כל ארבעת ה־PRים #840–#843 מוזגו; אין להתחיל עבורן מימוש כפול.** אימוץ באוצריא ומטריצת M02/Q02 נשארים פתוחים.

<details>
<summary>חלוקת העבודה שנרשמה לפני תחילת המימוש — הסבב הושלם</summary>

בתחילת הסבב הוקצו **ארבעה PRים נפרדים** ל־espresso3389/pdfrx, והחלוקה נרשמה בגוף ה־issue לפני תחילת המימוש כדי למנוע כפילות. **כל ארבע המשימות להלן בוצעו, וה־PRים שלהן מוזגו.**

| משימה | אחראי בסבב | מימוש מתוכנן |
|---|---|---|
| **S05** | סוכן native | תיקון reloadPages אחרי עדכון/מחיקת עמודים וחלוקת רענון גדול למנות |
| **S06** | הסוכן הראשי | שמירת מסמך פתוח ב־PdfDocumentViewBuilder כאשר resource key לא השתנה |
| **S13** | סוכן Web | פתיחה מגוף HTTP 200 שכבר הורד, ללא הורדה מלאה נוספת |
| **R06** | סוכן viewer | פינוי מטמון partial-only ו־onDocumentLoadFinished ללא previews |

הבסיס המשותף: `espresso3389/pdfrx@6fcdea49529437946bbfc220d19db99d2a275b97`. לכל משימה נוספו בדיקות רגרסיה וראיות לפני/אחרי; קישורי ה־PRים והתוצאות מופיעים בדוח הסיום למעלה. גם ה־PRים הקודמים #832–#839 מוזגו.

</details>

**yom-chadash** 2026-11-19T17:51:
## בוצע — R04/S01/S08/S17; ארבעה PRים פתוחים ב־pdfrx

עבדנו לפי החלוקה שסומנה כאן לפני תחילת המימוש: הסוכן הראשי ושלושה סוכנים, משימה אחת ו־PR נפרד לכל אחד. ארבעת ה־PRים פתוחים מול master, ואינם טיוטות. נא להמשיך עבודה ומשוב ב־PRים המקושרים כדי למנוע עבודה כפולה.

| משימה ואחראי | PR | שינוי ותוצאת לפני/אחרי |
|---|---|---|
| **R04 — סוכן HTTP/native** | [pdfrx#846](https://github.com/espresso3389/pdfrx/pull/846) | deadlines לגוף התגובה, ביטול ההעברה ושחרור subscription/client/lock. ב־timeout מוגדר של 200ms, שני תרחישי stall נשארו ממתינים מעבר ל־3 שניות לפני התיקון; אחריו הסתיימו ב־219ms וב־202ms, עם ביטול וסגירה בפועל. כולל sockets אמיתיים והתאוששות worker של PDFium. |
| **S01 — סוכן פונטים** | [pdfrx#849](https://github.com/espresso3389/pdfrx/pull/849) | שיתוף payload חי ורענון מדורג ב־native/Web. 40 aliases לאותו קובץ: קריאות מלאות 40→1; פתיחה ועוד 100 רענונים ללא שינוי: 101→1. ב־Web, רענון ללא שינוי: קריאות payload מהמאגר 40→0; עם handles ישנים, 80 buffers→1. |
| **S08 — סוכן viewer** | [pdfrx#847](https://github.com/espresso3389/pdfrx/pull/847) | הפרדת שינוי תוכן ממדידת metadata. שש בדיקות פיקסלים עם PDFium אמיתי נכשלו קודם בהחלפת סדר, עריכת תוכן או מחיקת עמוד, ועוברות כעת. מדידה לפי דרישה באותה גיאומטריה מוסיפה אפס רינדורי preview/partial. |
| **S17 — הסוכן הראשי** | [pdfrx#848](https://github.com/espresso3389/pdfrx/pull/848) | ביטול timers ורינדורים של מגדלת נסתרת, שחרור pins ותוצאות מאוחרות. ב־50 גרירות קצרות: רינדורי partial שהתחילו אחרי ההסתרה ירדו 50→0. נשמרת תמיכה במגדלת מותאמת שנשארת גלויה. |

### אימות ושילוב

כל PR כולל בדיקות רגרסיה, השוואה לאותו בסיס upstream והוראות שחזור. נוספו בדיקות ל־CI. בוצעה סקירה צולבת; מקרי קצה בבעלות aliases, שינוי symlink והתאוששות IndexedDB תוקנו ונבדקו לפני פרסום תיקון הפונטים.

**כל ארבעת השינויים יחד עברו 466 בדיקות נפרדות:**

- **297** בדיקות מנוע/native, כולל PDFium אמיתי, HTTP, metadata ופונטים.
- **115** בדיקות Flutter לתוכן, מגדלת, בחירה, מטמון ותקציב תמונות.
- **54** בדיקות Node של worker, metadata, range responses ופונטים.
- ניתוח **19 קובצי Dart שהשתנו**: ללא בעיות. formatting, פענוח YAML ו־diff-check עברו.

קוד הייצור והבדיקות התמזגו אוטומטית. נדרש רק לשמר שני צעדי CI סמוכים באותו אזור קובץ workflow. ענף השילוב מקומי לצורך בדיקה בלבד; לא נפתח PR חמישי.

הבסיס המשותף: `e8f427e960180f8e62f4380f1a23970ac51999d9`.
עץ השילוב שנבדק: `efaee1255c10619de924643ff54514a488d59f27`.
תוכן כל ענף שהועלה אומת לפי Git tree מול התוכן שנבדק מקומית.

| PR | commit שפורסם |
|---|---|
| #846 | `ff1d9bea42f1593c994d954b813e84e28682d090` |
| #847 | `cd1be3b7ffbaf6ff63e20dff83e6382300cf4963` |
| #848 | `78c5c3a6ba44da8a019941c348d2caebd858a6c6` |
| #849 | `ced723d6e8cbcd30ffe3ba93be4a848bdb416204` |

### תחולה ומה נשאר למעקב

הסימון כהושלם מתייחס למימוש ולבדיקה ב־pdfrx. **סקירה ומיזוג upstream, אימוץ באוצריא ומטריצת M02/Q02 עדיין נדרשים.**

המדידות הן ספירות משאבים/פעולות ותרחישי שחזור מבוקרים; לא נמדדו RSS או frame-time של אוצריא. רשומות הפונטים הקבועות עדיין נשמרות לפי face; השיתוף הוא של הזיכרון החי והרענון. ב־native השיפור חל כאשר custom font mapper מותקן, ואינו מותקן במצב process-wide gate. R04 מבטל בקשות HTTP שנתקעו ואינו מוסיף API ציבורי לביטול פתיחה.

Chromium מקומי נחסם לפני הרצת בדיקות Web בגלל socket אסור; בדיקות IndexedDB משתמשות ב־mock עם טרנזקציות, ולא נטען שאומתה סביבת דפדפן מקומית. בדיקות Web המתאימות חוברו ל־CI. קובץ בדיקות viewer מלא נתקע בהרצה משולבת מוקדמת והופסק; המקרים הרלוונטיים עברו בנפרד, וכל שש סדרות ה־widget של בדיקת השילוב הסופית הסתיימו בהצלחה. **עדכון CI בזמן הפרסום:** בדיקות ה־Web ב־GitHub עברו בכל ארבעת ה־PRים, כולל מסלול Web החדש של S08. ב־#846 הסתיימו Build Test ו־Pana בהצלחה; ב־#847 כל עשרת jobs של Build Test ו־Pana עברו. ב־#848 וב־#849 עדיין פועלות חלק מבדיקות הפלטפורמות. אין לבלבל זאת עם בדיקת IndexedDB בדפדפן אמיתי — בדיקות הפונטים ממשיכות להשתמש ב־mock המתועד. סטטוס CI עדכני מוצג בכל PR.

<details>
<summary>חלוקת העבודה שנרשמה לפני תחילת המימוש — הסבב הושלם</summary>

## תיעוד חלוקת העבודה לפני המימוש

בתחילת הסבב הוקצו לסוכן הראשי ולשלושה סוכנים ארבעה PRים נפרדים ל־`espresso3389/pdfrx:master`. נקראו גוף ה־issue, סקירת S01–S17 והעדכונים הקודמים; אומת אז שכל PRי #832–#843 כבר מוזגו ושאין PR פתוח באותם תחומים בעת הבחירה. **R04/S01/S08/S17 בוצעו ומסומנות `[x]` בגוף ה־issue, גם כל עוד PRי #846–#849 ממתינים למיזוג.**

| משימה | אחראי | תיקון מתוכנן ואימות |
|---|---|---|
| **R04** | סוכן HTTP/native | deadline לגוף HTTP וביטול ההעברה בפועל; בדיקות שרת תקוע, טפטוף, גוף קצר והתאוששות |
| **S01** | סוכן פונטים | שיתוף payload בין aliases ורענון מקורות שהשתנו בלבד ב־native/Web; ספירת buffers וקריאות payload |
| **S08** | סוכן viewer | הבחנה בין שינוי תוכן למדידת geometry; בדיקות החלפת עמודים שווי־מידות, reload ותוצאות מאוחרות |
| **S17** | הסוכן הראשי | ביטול timers ורינדורים של מגדלת מוסתרת, טיפול ב־late results ושחרור pins/reservations; בדיקות lifecycle ומצב מותאם |

הבסיס המשותף בסבב: `e8f427e960180f8e62f4380f1a23970ac51999d9` (master במועד תחילת העבודה, אחרי הכנת pdfrx 3.1.0). לכל משימה נוספו בדיקות רגרסיה, ראיות לפני/אחרי והסבר לתחולת המדידה. קישורי ה־PRים והתוצאות מופיעים בדוח הסיום למעלה. אימוץ באוצריא ו־QA בפלטפורמות שלא נבדקו נשארים פתוחים.

</details>

**yom-chadash** 2026-11-19T18:23:
## הושלם — ארבעה PRs נוספים, ארבע המשימות סומנו כהושלמו

העבודה חולקה מראש לסוכן הראשי ושלושה סוכנים. המימוש והבדיקות של **S09, S03, E06, R02** הושלמו, והסעיפים סומנו `[x]` גם כשה־PRs עדיין פתוחים, בהתאם למשמעות הסימון ב־issue. כולם מבוססים כעת על upstream `acf9d86d0bf52221fa449c975a2b84ee7c042146`, ללא התנגשויות מולו.

| משימה ואחראי | PR | שינוי וראיה מדידה |
|---|---|---|
| **S09 — הסוכן הראשי** | [#851 — התראות תקציב תמונות ממוקדות](https://github.com/espresso3389/pdfrx/pull/851) | ב־20 מחזורי רינדור, מציג נח אחד: 40 בניות ו־40 ציורים מיותרים → 0; ארבעה מציגים נחים: 160/160 → 0. נשמרות התראות לפינוי תמונה, שינוי תקציב ומציג שממתין לקיבולת. |
| **S03 — סוכן קלט PDF** | [#852 — בעלות על קלט PDF והעברה חד־פעמית](https://github.com/espresso3389/pdfrx/pull/852) | PDF מוצפן של 16,778,544 bytes בשישה ניסיונות פתיחה: שש העברות מלאות → אחת; bytes שהועתקו בגבול ה־worker: 100,671,264 → 16,778,544. נוספו גם העתקת native יעילה וגבולות subview/asset תקינים. |
| **E06 — סוכן חיפוש** | [#853 — הגבלת תוצאות ומצב שלמות מפורש](https://github.com/espresso3389/pdfrx/pull/853) | בתרחיש 80 עמודים × 500 התאמות, הפעלת `maxResults: 200` מורידה שמירה של 40,000 תוצאות ל־200 וטעינת טקסט של 80 עמודים לעמוד אחד. החיפוש החלקי מסומן במפורש; ברירת המחדל נשארת ללא הגבלה. |
| **R02 — סוכן Web/WASM** | [#854 — הגנת lifetime בזמן Range I/O](https://github.com/espresso3389/pdfrx/pull/854) | בשבע פעולות שנקטעו בסגירה: שבע קריאות ל־handle סגור → אפס; כל שבע הפעולות מסתיימות לפני שחרור תגובת הרשת המאוחרת. 20 מחזורי real-WASM מסתיימים ללא הקצאות או callbacks שנשארו במעקב. |

המספרים הם ספירות פעולה והקצאות/תוצאות מנוהלות בתרחישי בדיקה מבוקרים; הם אינם מדידות FPS, RSS או ביצועים כוללים באוצריא. הוראות שחזור וגבולות המדידה נמצאים בכל PR.

### בדיקות ושילוב

**449 בדיקות שילוב עברו**: **87 Node, 161 מנוע/native ו־201 Flutter**. נבדק העץ `45039464547a6b34e5afd4514eaf925ca3772b29` על בסיס `acf9d86`. כל 14 קובצי Dart שהשתנו עברו analysis ופורמט; YAML, נוכחות כל סוויטות הרגרסיה ו־diff checks עברו. קוד הייצור של ארבעת השינויים השתלב אוטומטית; שתי חפיפות ב־CI חוברו תוך שמירת כל הסוויטות. לא נפתח PR חמישי.

בנפרד, ה־CI של הענפים הסופיים אישר **תשע בדיקות Chrome חדשות ב־#852** (וגם שש קיימות), ו־**15 בדיקות Chrome ב־#854**, וכן בניות Web רגילות ו־WASM בשניהם. ההרצה המקומית של Chromium מוגבלת בסביבה; הצלחת הדפדפן מבוססת על הרצות GitHub Actions בפועל.

### CI — תמונת מצב בעת הסיום

| PR | HEAD שנבדק | Checks שעברו | Checks שעדיין רצים או בתור |
|---|---|---:|---|
| [#851](https://github.com/espresso3389/pdfrx/pull/851) | `cd01185` | 12/15 | `ios-swiftpm` (queued), `macos-cocoapods` (in_progress), `macos-swiftpm` (queued) |
| [#852](https://github.com/espresso3389/pdfrx/pull/852) | `a372dc6` | 12/15 | `ios-cocoapods` (in_progress), `macos-cocoapods` (in_progress), `macos-swiftpm` (queued) |
| [#853](https://github.com/espresso3389/pdfrx/pull/853) | `d848ab7` | 14/15 | `macos-cocoapods` (in_progress) |
| [#854](https://github.com/espresso3389/pdfrx/pull/854) | `b3a15ad` | 11/15 | `macos-cocoapods` (queued), `macos-swiftpm` (queued), `ios-cocoapods` (queued), `ios-swiftpm` (queued) |

**אין checks שנכשלו ב־HEADs הנוכחיים.** כשל Android המקורי ב־#851 היה בזמן הורדת תלויות Kotlin, לפני הידור האפליקציה; Android עבר בריצה על ה־HEAD הנוכחי. ב־#854 תוקנו שני כשלי בדיקה עקב פרמטר שלישי שנדרש בטעות ב־mock; לאחר התיקון כל 15 בדיקות הדפדפן עברו. Checks שעדיין ממתינים אינם מוצגים כהצלחה. ה־PRs פתוחים לסקירה ולמיזוג.

### מה נותר ב־issue

**20 מתוך 43 משימות הושלמו; 23 נותרו פתוחות:**

| קבוצה | מספר | משימות שנותרו |
|---|---:|---|
| מדידה ושדרוג | 2 | **M01** baseline ומדידות השוואתיות; **M02** השלמת #5018 ושדרוג/מיגרציה באוצריא. |
| משאבים ותקינות | 6 | **R01** cleanup בכשל פתיחת WASM במסלול הישן; **R03** סיום Futures בכשל Worker; **R05** ownership באינדוקס אחרי timeout; **R08** תוצאות מאוחרות/null ב־PdfPageView; **R09** assemble/encode חוזר; **R10** דיווח כשל native save. |
| מנוע ויעילות | 8 | **E01** ביטול ותעדוף worker; **E03** extraction/geometry קומפקטיים; **E07** תיאום prefetch באוצריא; **E08** מסלול פיקסלים; **E09** export זורם; **E10** ranges ומטמון דיסק; **E11** partial regions/hit testing; **E12** CoreGraphics. |
| CI ו־QA | 2 | **Q01** כיסוי CI ומסלול baseline/canary; **Q02** בדיקות אוצריא, פלטפורמות וחבילות הפצה. |
| הסבב השני | 5 | **S11** עדכון תוצאות לפי עמוד; **S12** הדגשות לפי דרישה; **S14** איחוד ranges חופפים; **S15** אינדקס בלוקים; **S16** מדידת עמודים להדפסה ותצוגה מקדימה. |

מתוך ה־23, **R03, R08, R09 ו־E11 (hit testing בלבד)** כבר מסומנות **בעבודה בסבב נפרד**, לפי [התיאום החדש](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7019493860). נשמרו סימוני העבודה החדשים; 19 המשימות האחרות אינן מסומנות בעבודה ברשימה. אין לשכפל את המימושים הפעילים.

**R01 נבדק במפורש ונשאר פתוח:** S03 מתקן את מסלול הקלט הרשום החדש של `openData/openAsset`, אך `loadDocumentFromData` הישן עדיין משמש fallback של פתיחה מ־URL. ב־WASM האמיתי, חמישה ניסיונות סיסמה שגויה בקובץ 1,328 bytes השאירו 1/2/3/4/5 הקצאות, עד 6,640 bytes. אין לסמן את הסעיף כמושלם רק בגלל החפיפה עם S03.

אימוץ גרסת pdfrx באוצריא, בחירת תקרת חיפוש והצגת completeness, ומדידות משתמש/פלטפורמה ממשיכים במסגרת M02/Q02 ומשימות המדידה.

<details>
<summary>התיאום המקורי שפורסם לפני תחילת המימוש</summary>

## תיאום עבודה — ארבע משימות נוספות, לפני תחילת המימוש

אני ושלושה סוכנים מתחילים סבב חדש של **ארבעה PRים נפרדים** ל־`espresso3389/pdfrx:master`. נקראו גוף ה־issue, פירוט S01–S17 וכל עדכוני התיאום; אומת שה־PRים #832–#843 מוזגו וש־#846–#849 עדיין פתוחים. המשימות להלן טרם סומנו כבעבודה ואינן כפילות של אותם PRים. **נא לא להתחיל עבורן מימוש מקביל.**

| משימה | אחראי | היקף המימוש והאימות המתוכנן |
|---|---|---|
| **S03** | סוכן קלט PDF | העברת קלט ל־Web worker פעם אחת לאורך ניסיונות סיסמה, ownership ו־subviews בטוחים, צמצום העתקות native; בדיקות כשל/ביטול וספירת העברות |
| **E06** | סוכן חיפוש | מדיניות אופציונלית להגבלת תוצאות שנשמרות, עם מצב completeness מפורש, ניווט וביטול תקינים; בדיקות שאילתות צפופות ומדידת retention |
| **R02** | סוכן Web lifecycle | הגנת בעלות על מסמך ומשאבי range בזמן await/close, ומניעת שימוש ב־handles שנסגרו; בדיקות render/text/links/metadata ורשת מושהית |
| **S09** | הסוכן הראשי | התראות תקציב תמונות ממוקדות לבעלי מטמון ולמציגים שממתינים לקיבולת; בדיקות כמה מציגים, wake-up ללא starvation וספירת rebuilds |

בסיס משותף: `e8f427e960180f8e62f4380f1a23970ac51999d9`. לכל PR יהיו מימוש ממוקד, בדיקות רגרסיה, תיעוד והוכחות לפני/אחרי בהתאם למסלול. קישורי PR ותוצאות יעודכנו כאן בסיום. המשימות אינן מסומנות כהושלמו לפני המימוש, ואימוץ באוצריא ובדיקות M02/Q02 נשארים נפרדים.

</details>

**yom-chadash** 2026-11-19T19:14:
## הושלם — ארבעה PRים חדשים, וכל 60 עבודות ה־CI עברו

הסוכן הראשי ושלושה סוכנים השלימו משימה נפרדת כל אחד על בסיס upstream `acf9d86d0bf52221fa449c975a2b84ee7c042146`. כל הארבעה פורסמו כ־PRים רגילים לסקירה ב־`espresso3389/pdfrx`. התיאום המקורי, שנכתב לפני המימוש, נשמר בהמשך תגובה זו.

| משימה | אחראי | PR | שיפור והוכחה |
|---|---|---|---|
| **R03 — כשל Web Worker** | סוכן Worker | [pdfrx#857](https://github.com/espresso3389/pdfrx/pull/857) | בקשות ממתינות מסתיימות בשגיאה ומפות callback מתפנות בעת כשל. שחזור: **256 pending + 128 callbacks → 256 דחיות, אפס רשומות**. נוספו טיפול בכשל אתחול/postMessage/הודעות מאוחרות ו־timeout לאתחול. |
| **R08 — PdfPageView** | סוכן widgets | [pdfrx#856](https://github.com/espresso3389/pdfrx/pull/856) | generation מונע הצגת תוצאה ישנה אחרי render/decode, מאפשר התאוששות מ־null/כשל ומשחרר תמונות שבוטלו. חזרה למידה שכבר מוצגת משתמשת בתמונה הקיימת: **שתי בקשות רינדור במקום שלוש** בתרחיש הבדיקה. |
| **R09 — הרכבה ושמירה ב־Web** | סוכן WASM | [pdfrx#855](https://github.com/espresso3389/pdfrx/pull/855) | לאחר assembly העמודים מקבלים זהות תקינה במסמך היעד. שמירה חוזרת שומרת סדר, סיבובים ותוכן מיובא; נבדקים גם עמודים משוכפלים, מחיקה ושמירות מקבילות. |
| **E11 — hit testing בלבד** | הסוכן הראשי | [pdfrx#858](https://github.com/espresso3389/pdfrx/pull/858) | אינדקס גיאומטרי לפי דרישה, מוגבל לארבעה עמודים ול־256 KiB משוערים. ב־400 שאילתות על 10,000 תווים: **2,986,200 → 7,160** בדיקות מרחק, **99.76% פחות**. |

### בדיקות ותוצאות

- **R03:** 71 בדיקות Node עברו, ובהן 17 חדשות ובדיקות WASM אמיתי. בדיקת כשל Worker אמיתי ב־Chrome עברה ב־CI.
- **R08:** 114 בדיקות Flutter רלוונטיות עברו; נוספו 24 רגרסיות widget/helper ובדיקת ביטול בעת המרת ImageBitmap. עשר ציפיות נכשלות בבסיס המקורי. בדיקות הדפדפן ובניות Web ו־WASM עברו ב־CI.
- **R09:** 66 בדיקות Node עברו, ובהן 12 חדשות; על הבסיס המקורי תשע מהחדשות נכשלות. נוספו 12 בדיקות דפדפן, כולל פתיחה מחדש והשוואת טקסט, גיאומטריה ופיקסלים. כשל CI ראשוני זוהה כתנאי בדיקה שגוי: תמונה מסובבת הושוותה לרסטר במידות אחרות. התיקון מקבע מידות זהות, מאמת אותן ומשאיר השוואה מדויקת של כל הפיקסלים; הורחב הכיסוי לכל ארבעת הסיבובים. כל 12 הבדיקות עברו בריצה המתוקנת, וגם בניות Web ו־WASM עברו.
- **E11:** 76 בדיקות Flutter עברו, ובהן 19 חדשות. שלוש בדיקות מפעילות מחוות ב־PdfViewer אמיתי ומשוות את בחירת התווים לסריקה עצמאית; אותן בדיקות נכשלות בבסיס הישן בספירות עבודה של 7,275 / 5,455 / 20,198. במיקרו־בנצ'מרק AOT של 10,000 תווים, חציון 400 שאילתות ירד מ־39.021 ל־0.272 מילישניות; p95 ירד מ־56.976 ל־0.363. **אלה זמני שאילתות על fixture, לא קצב פריימים או האצה כוללת של אוצריא.**
- **בדיקת שילוב:** ארבעת השינויים נבדקו יחד וגם עם PRים [#851](https://github.com/espresso3389/pdfrx/pull/851), [#852](https://github.com/espresso3389/pdfrx/pull/852), [#853](https://github.com/espresso3389/pdfrx/pull/853), [#854](https://github.com/espresso3389/pdfrx/pull/854): **397 בדיקות שונות עברו — 116 Node ו־281 Flutter**. כל 25 קובצי Dart שהשתנו עברו analyze ופורמט; YAML, תחביר JavaScript ו־diff נקיים. ב־checkout משולב מקומי נשמרו גם הגנות lifetime של R02 וגם מיפוי העמודים של R09, ונבדקו כל ה־suites ב־workflow. לא נפתח PR חמישי ולא שונו ענפי הסבב הקודם.

בדיקת 397 הבדיקות רצה על כל קוד הייצור הסופי; התיקון האחרון שאחריה שינה רק את fixture הרסטר בדפדפן של R09. בדיקות Chrome מאומתות ב־CI, משום שהסביבה המקומית אינה מאפשרת הפעלת Chromium. כל PR כולל הוראות שחזור והיקף אימות.

### CI — הסתיים בהצלחה על הקומיטים האחרונים

**בכל ארבעת ה־PRים עברו כל 15 העבודות: 10 עבודות Build ו־5 עבודות Pana, ובסך הכול 60/60.** אומתו ה־HEADים הסופיים והריצות המקושרות להלן.

מטריצת Build כוללת Android, Linux ו־Windows ב־x64 וב־ARM64, Web עם JavaScript ו־WASM, ושתי תצורות CocoaPods/SwiftPM לכל אחת מ־macOS ו־iOS. בדיקות הדפדפן החדשות הורצו והצליחו ב־Chrome של ה־CI.

| PR | HEAD שנבדק | CI מלא |
|---|---|---|
| [#855](https://github.com/espresso3389/pdfrx/pull/855) | `99f1ed1819c42569933d48b8223d9acdbcba7031` | **15/15 עברו** — [Build](https://github.com/espresso3389/pdfrx/actions/runs/44599169193), [Pana](https://github.com/espresso3389/pdfrx/actions/runs/44599169252) |
| [#856](https://github.com/espresso3389/pdfrx/pull/856) | `e9a1f62fa26654c792d19f397d77f85e02fe9988` | **15/15 עברו** — [Build](https://github.com/espresso3389/pdfrx/actions/runs/44598226866), [Pana](https://github.com/espresso3389/pdfrx/actions/runs/44598226872) |
| [#857](https://github.com/espresso3389/pdfrx/pull/857) | `785a4f51b0084a2ae06e34c3c612be03fe2bd63a` | **15/15 עברו** — [Build](https://github.com/espresso3389/pdfrx/actions/runs/44598592716), [Pana](https://github.com/espresso3389/pdfrx/actions/runs/44598592768) |
| [#858](https://github.com/espresso3389/pdfrx/pull/858) | `500187480a365d93d9012b24348f9928c8c7ecbb` | **15/15 עברו** — [Build](https://github.com/espresso3389/pdfrx/actions/runs/44599213831), [Pana](https://github.com/espresso3389/pdfrx/actions/runs/44599214104) |

### מה הושלם ומה עדיין פתוח

**R03/R08/R09 סומנו [x]**: המימוש והבדיקות הושלמו, וה־PRים ממתינים לסקירה ולמיזוג. **E11 נשאר [ ] עם סטטוס חלקי**: hit testing הושלם; partial regions/tiles עדיין פתוח ופנוי. בסך הכול בגוף ה־issue: **23 מתוך 43 משימות מסומנות כהושלמו; 20 נותרו פתוחות או חלקיות**.

המספור [x] מציין השלמת מימוש ולא מיזוג או פרסום גרסה. אימוץ באוצריא ומטריצת מכשירים/מסמכים מלאה נשארים במעקב M02/Q02. אין לשכפל מימוש של ארבעת החלקים שהוגשו כאן.

<details>
<summary>התיאום המקורי — פורסם לפני תחילת המימוש</summary>

## תיאום עבודה — R03, R08, R09 ו־E11 (איתור תווים), לפני תחילת המימוש

אני ושלושה סוכנים מתחילים ארבעה PRים חדשים ונפרדים אל `espresso3389/pdfrx:master`, על בסיס `acf9d86d0bf52221fa449c975a2b84ee7c042146`. גוף ה־issue והעדכונים נבדקו מול העבודה הקיימת: PRים #851–#854 מטפלים ב־S09/S03/E06/R02 ואינם חלק מסבב זה. **נא לא להתחיל מימוש מקביל של המשימות המסומנות כאן.**

| משימה | אחראי | היקף ובדיקות |
|---|---|---|
| **R03 — כשל Web Worker** | סוכן Worker | סיום כל הבקשות הממתינות בעת כשל, cleanup של callbacks ושל כשל `postMessage`, כשל אתחול והודעות מאוחרות; בדיקות רגרסיה והוכחת לפני/אחרי |
| **R08 — PdfPageView** | סוכן widgets | generation לבקשות רינדור ופענוח, התאוששות מתוצאת null/כשל באותו גודל, מניעת תמונה ישנה ושחרור משאבים; בדיקות החלפת עמוד/מסמך/גודל וסדר השלמה הפוך |
| **R09 — שמירה והרכבה ב־Web** | סוכן WASM | עדכון זהות/מיפוי העמודים אחרי assemble, שמירות חוזרות יציבות ושמירה על rotation/imports/cache; בדיקות WASM ודפדפן עם פתיחת הפלט מחדש |
| **E11 — איתור תווים בזמן בחירה** | הסוכן הראשי | אינדקס מוגבל לחיפוש תווים בעמודי OCR צפופים, תוך שמירה על סדר הבחירה/עברית/סיבובים; השוואת מספר מועמדים וזמן בחירה מול סריקה מלאה |

ב־**E11** נתפסת רק תת־משימת hit testing, בהתאם להפרדה לשני PRים שנדרשה בסעיף. תת־משימת partial regions/tiles **נשארת פנויה** ואינה נכללת במימוש זה. לכל PR יהיו תיקון ממוקד, בדיקות ותיעוד מגבלות; לא ישונו גרסאות או CHANGELOG. קישורי PR, בדיקות ומצב ה־CI יעודכנו כאן עם השלמת העבודה.

</details>

**yom-chadash** 2026-11-20T09:36:
## הושלם — ארבעה PRים חדשים, 20 בנובמבר 2026

הסוכן הראשי ושלושה סוכנים השלימו את ארבע המשימות שסומנו כאן לפני תחילת העבודה. כל PR פתוח לסקירה ב־upstream; הסימון `[x]` מציין שהמימוש והבדיקות הושלמו, בהתאם להגדרת ה־issue, גם לפני מיזוג.

| משימה | אחראי | PR | התוצאה שנמדדה |
|---|---|---|---|
| **S14 — Range חופף** | הסוכן הראשי | [pdfrx#860](https://github.com/espresso3389/pdfrx/pull/860) | 100 קריאות לאותו בלוק: 100→1 בקשות; 6,553,600→65,536 בתים מועברים ונשמרים. בחפיפה חלקית: 262,144→196,608 בתים. |
| **E01 — תזמון וביטול Web** | סוכן תזמון Web | [pdfrx#861](https://github.com/espresso3389/pdfrx/pull/861) | 32 רינדורים שבוטלו ועמוד נראה אחד: 33→1 רינדורים, 7,920,000→240,000 פיקסלים; העמוד הנראה מסיים במקום הראשון במקום ה־33. |
| **E08 — מסלול פיקסלים** | סוכן pixels/native/Web | [pdfrx#862](https://github.com/espresso3389/pdfrx/pull/862) | ב־Web display אטום בגודל 3840×2160: 33,177,600→0 בתים של raw output מיותר; ההמרה האופציונלית של alpha ב־native עברה ל־worker. |
| **E11 — partial regions** | סוכן viewer | [pdfrx#863](https://github.com/espresso3389/pdfrx/pull/863) | 20 הזזות קטנות: 21→1 רינדורים, 840,000→62,500 פיקסלים, 0/20→20/20 פריימים חדים בציור הבא; זהה בתקציב מקומי ומשותף. |

### אימות ותנאי המדידה

- בסיס משותף: upstream `acf9d86d0bf52221fa449c975a2b84ee7c042146`. Flutter 3.50.1, Dart 3.14.0; native PDFium chromium/8125. בכל PR יש fixtures והוראות שחזור.
- S14: **79 בדיקות Node** עברו, כולל 25 חדשות. ביקורת בין הסוכנים מצאה ותיקנה גם מירוצי metadata בין תגובות מקבילות ו־HEAD מאוחר, וספירת backing buffer משותף.
- E01: **65 בדיקות Node** עברו; שבע בדיקות Chrome חדשות נוספו ל־CI.
- E08: **66 בדיקות Node ו־48 בדיקות native** עברו. נבדקו raw/display, alpha, fallback, חיתוך וסיבובים, ובדיקת גבול ה־worker נכשלת בבסיס ועוברת לאחר התיקון.
- E11: **208 בדיקות Flutter** עברו, ובדיקת גבול עמוד חלקי מחוזקת עברה גם היא. תרחיש ההזזות נכשל על הבסיס ומצליח לאחר התיקון.
- **שילוב ארבעת ה־PRים: 236 בדיקות עברו — 102 Node, 48 מנוע/native ו־86 Flutter.** ניתוח סטטי של כל 18 קובצי Dart שהשתנו נקי, formatting ו־diff check נקיים. המספרים הפרטניים חופפים זה לזה ואינם סכום של בדיקות ייחודיות.
- [ענף שילוב לסקירה](https://github.com/yom-chadash/pdfrx/tree/integration/pdfrx-four-prs-20261120), [commit מדויק](https://github.com/yom-chadash/pdfrx/commit/6b6457b9462f11bd5f3fc5f2094be464920afc91): העץ זהה לעץ שנבדק. הוא כולל פתרון נקודתי לחפיפה בין E01/E08 בעיבוד תוצאת render ב־Dart. [ראש ענף השילוב הסופי](https://github.com/yom-chadash/pdfrx/commit/bed5f0f06a4d9a5a535fc63c8b4766da1191fb7c) כולל גם את תיקוני בדיקות Chrome והתיעוד; קוד הייצור ואותן 236 בדיקות לא השתנו, וניתוח הקובץ המעודכן נקי. ארבעת ה־PRים עצמם נפרדים מול master.
- **CI סופי: כל 60 העבודות עברו — 15/15 בכל PR, על ראש הענף הסופי.** גם בדיקות Chrome של Range, תור רינדור ו־pixel parity/fallback עברו, לצד בניות Web/WASM, native והפלטפורמות. שני כשלים ב־fixtures של בדיקות הפיקסלים נפתרו: capture עצל של `sendCommand` וציפייה למידות native שה־decoder הקיים של Flutter Web אינו מפיק. בדיקות הסף משוות כעת מידות וכל פיקסל למסלול raw הקיים, ובודקות בנפרד flags/transfer. קוד הייצור לא השתנה בשני תיקוני הבדיקות. Chromium המקומי חסום בשל הגבלת IPC, ולכן אימות הדפדפן נעשה ב־CI.

| PR | HEAD שנבדק | Build Test | Pana | סיכום |
|---|---|---|---|---|
| [#860](https://github.com/espresso3389/pdfrx/pull/860) | `ac76623` | [עבר](https://github.com/espresso3389/pdfrx/actions/runs/44715399911) | [עבר](https://github.com/espresso3389/pdfrx/actions/runs/44715399893) | **15/15** |
| [#861](https://github.com/espresso3389/pdfrx/pull/861) | `fb045e7` | [עבר](https://github.com/espresso3389/pdfrx/actions/runs/44715351057) | [עבר](https://github.com/espresso3389/pdfrx/actions/runs/44715351043) | **15/15** |
| [#862](https://github.com/espresso3389/pdfrx/pull/862) | `d9c90ee` | [עבר](https://github.com/espresso3389/pdfrx/actions/runs/44717406963) | [עבר](https://github.com/espresso3389/pdfrx/actions/runs/44717406711) | **15/15** |
| [#863](https://github.com/espresso3389/pdfrx/pull/863) | `d5745ef` | [עבר](https://github.com/espresso3389/pdfrx/actions/runs/44715623410) | [עבר](https://github.com/espresso3389/pdfrx/actions/runs/44715623533) | **15/15** |

### מגבלות ופשרות שתועדו

- אלה מדידות של עבודה, העברות ומוכנות לציור בתרחישים מוגדרים; הן אינן מדידת FPS/RSS של אפליקציית אוצריא.
- E01 מבטל לפני ציור ובזמן המתנה לנתונים. קריאת PDFium סינכרונית שכבר רצה עדיין אינה ניתנת לעצירה באמצע.
- E08 משאיר את חוצץ RGBA הדרוש ליצירת bitmap. Flutter Web 3.50.1 מתעלם כיום מפרמטרי resize של תמונה גולמית; המימוש שומר את ההתנהגות הקיימת, עם הפניה למקור Flutter בתיעוד. במדידת Linux AOT של 4K, חציון הפער המרבי בפעימות ה־isolate הקורא ירד מ־26.254 ל־1.678 ms, בעוד חציון זמן הרינדור הכולל עלה מ־28.250 ל־32.682 ms. זו פשרה מתועדת של תגובתיות מול throughput, לא טענת האצה כוללת.
- E11 משתמש בתמונה ראשונה גדולה יותר (250×250 במקום 200×200 בתרחיש), עם חיוב מלא לתקציב והתכנסות לחיתוך המדויק כשאין headroom. חלק hit-testing של [#858](https://github.com/espresso3389/pdfrx/pull/858) לא שוכפל; כעת שני חלקי E11 הושלמו.
- אימוץ באוצריא, שדרוג SDK ובדיקת גרסאות האפליקציה ממשיכים ב־M02/Q02. גרסאות חבילה ו־changelogs לא שונו.

### מה נשאר — 16 משימות

**27 מתוך 43 משימות מסומנות כעת כהושלמו; 16 עדיין פתוחות.**

| מזהה | העבודה שנותרה |
|---|---|
| **M01** | baseline של אוצריא ושל החבילה |
| **M02** | להשלים את #5018, כולל migration שמסיר עבודה מיותרת |
| **R01** | פינוי זיכרון בכשל פתיחה ב־WASM |
| **R05** | באוצריא: לא לאבד מסמך שנפתח אחרי timeout |
| **R10** | native export: לבדוק כשל שמירה |
| **E03** | חיפוש וטקסט: לא לעבד ולהעביר geometry מלאה בכל שאילתה |
| **E07** | תיאום prefetch באוצריא עם התקציב והעבודה הנראית |
| **E09** | export גדול בלי עותקים מלאים מיותרים |
| **E10** | ranges ומטמון דיסק: לשפר לפי דפוס הגישה |
| **E12** | CoreGraphics: backend ניסיוני עם תקציב ולייפסייקל משלו |
| **Q01** | CI שמריץ את הבדיקות, ולא רק בונה דוגמאות |
| **Q02** | בטיחות תזמון, אריזה ובדיקת אוצריא בפלטפורמות היעד |
| **S11** | עדכון תוצאות וקטעי הקשר לפי עמוד במקום בנייה מחדש בחיפוש מעגלי. |
| **S12** | הדגשות לפי דרישה אחרי חיפוש מתקדם, בלי סריקת PDF מלאה נוספת. |
| **S15** | אינדקס לבלוקים במקום chunks.find מתחילת הרשימה בכל read. |
| **S16** | מדידת עמודים לפי הצורך בהדפסת טווח ובתצוגה מקדימה. |

<details>
<summary>תיעוד התיאום לפני תחילת העבודה — ארבע המשימות הללו הושלמו כעת</summary>

## בעבודה — סבב ארבעה PRים, 20 בנובמבר 2026

הסוכן הראשי ושלושה סוכנים לוקחים ארבע משימות פנויות, משימה אחת ו־PR עצמאי לכל אחד, על בסיס `espresso3389/pdfrx:master` הנוכחי (`acf9d86d0bf52221fa449c975a2b84ee7c042146`). נבדקו גוף ה־issue, כל התגובות וה־PRים האחרונים כדי למנוע כפילות.

| משימה | אחראי | היקף המימוש והאימות |
|---|---|---|
| **S14 — Range חופף ב־Web** | הסוכן הראשי | איחוד בקשות חופפות, שמירת payload ייחודי וספירה נכונה; בדיקות כשל/ניסיון חוזר/טווחים חלקיים ומדידת בקשות ובתים. |
| **E01 — תעדוף וביטול רינדור ב־Web** | סוכן תזמון Web | להעביר priority ומזהה ביטול עד ל־worker, לדלג על עבודה שבוטלה לפני התחלה, ולהעדיף עמוד נראה; לתעד את גבול הביטול בזמן קריאה סינכרונית ל־PDFium ולבדוק cleanup. |
| **E08 — מסלול פיקסלים** | סוכן pixels/native/Web | לצמצם העברת raw pixels במסלול display-only ב־Web ולהוציא conversion מתאים ממסלול ה־UI ב־native, עם שמירת raw API, צבע/alpha ו־fallback; מדידות הקצאות/העברות ובדיקות parity. |
| **E11 — partial regions בלבד** | סוכן viewer | להשלים את החלק הפתוח: reuse של partial images בתנועות קטנות תחת תקציב הזיכרון, מדידת rendered pixels ורגרסיות חדות/סיבוב/פינוי. חלק hit-testing שכבר הושלם ב־#858 אינו נכלל במימוש חדש. |

**המשימות הללו בעבודה — נא לא להתחיל להן מימוש מקביל.** יתר המשימות הפנויות אינן נתפסות בסבב זה. בסיום יתווספו קישורים לארבעת ה־PRים ותוצאות הבדיקות והמדידות, והמשימות שהושלמו יסומנו `[x]` גם אם המיזוג עדיין ממתין, בהתאם להגדרת ה־issue. שינויי גרסה ופרסום חבילות אינם חלק מהסבב.

</details>

**yom-chadash** 2026-11-22T16:24:
## הושלם — ארבעה PRים בצד אוצריא, 22 בנובמבר 2026

הסוכן הראשי ושלושה סוכנים השלימו ארבע משימות נפרדות על dev `318e37355`, בלי לשדרג SDK, pdfrx או lockfile. **כל ארבע המשימות מסומנות [x] כי המימוש והבדיקות הושלמו. עדכון 23 בנובמבר: #5785/#5786/#5788 כבר מוזגו; #5783 ירוק ומוכן ל־review על HEAD `350d40618fb36413de3244c81acf528cbf9ed35c`.** [ה־CI העדכני של #5783](https://github.com/Otzaria/otzaria/actions/runs/45075671769).

| משימה | PR | שינוי וראיה |
|---|---|---|
| **S11** | [#5783](https://github.com/Otzaria/otzaria/pull/5783) | מיפוי תוצאות וקטעי הקשר לפי דרישה, גם בהוספת batches לפני תוצאות קיימות בחיפוש מעגלי. בתרחיש 1,000 עמודים × 10 התאמות ו־100 התראות: 382,500 יצירות תוצאה/קטע ירדו ל־10,000 בעת מעבר על הכול, או ל־18 עבור 20 שורות נראות. |
| **R05** | [#5785](https://github.com/Otzaria/otzaria/pull/5785) | מסמך שנפתח אחרי timeout/cancel נסגר פעם אחת; ניסיון חוזר מצטרף לחילוץ שטרם הסתיים במקום להפעיל עבודה native כפולה. 50 השלמות פתיחה מאוחרות נסגרו כולן, ו־100 עמודים שנתקעו הובילו ל־100 קריאות חילוץ בלבד. |
| **S16** | [#5786](https://github.com/Otzaria/otzaria/pull/5786) | תצוגה מקדימה מודדת רק את העמודים הנדרשים, והדפסת טווח אינה מודדת קודם את כל הספר. ב־fixture native בן 10,000 עמודים: metadata לתצוגה ראשונה 10,000→2; פתיחת מקור לטווח של חמישה עמודים בחציון 114.56→5.31 ms. |
| **S12** | [#5788](https://github.com/Otzaria/otzaria/pull/5788) | הדגשות מתקדמות לפי העמוד הנדרש, עם מטמון מוגבל, ביטול, ניווט ועוגן בחירה לשחזור הטאב. פתיחת הדגשה בספר מדומה בן 10,000 עמודים: 10,000→1 בקשות טקסט/גיאומטריה. |

**תחום המדידות:** מוני עבודה ו־Flutter test microbenchmarks; זו אינה טענה להאצה כוללת של release, FPS או RSS. S16 כולל PDF native, אך זמן פרסום ui.Image אינו זמן הצגת GPU. [קוד שחזור מלא ל־S16](https://github.com/Otzaria/otzaria/pull/5786#issuecomment-7082548597). בכל PR מתועדים התרחישים והמגבלות.

### אימות

- S11: **31 בדיקות**; שלוש רגרסיות widget נכשלו בבסיס ועברו בתיקון.
- R05: **256 בדיקות** לרבות 15 חדשות; שלוש רגרסיות timeout נכשלו בבסיס ועברו בתיקון.
- S16: **50 בדיקות**, לרבות 12 חדשות. שתי בדיקות 10,000 עמודים נכשלו בבסיס עם Actual 10,000 / Expected 2. נבדקו גם PDF native, טווחים, RTL, N-up, טקסט/vector וגדלים מעורבים.
- S12: **28 בדיקות חדשות**; 349 בדיקות בסוויטה מורחבת, ובהמשך 53 ממוקדות ובדיקת remount native לאחר הרחבת שימור הבחירה. אחרי תיקון lifecycle אחרון עברו שוב 18 בדיקות. המספרים חופפים. בדיקת widget משולבת נכשלת עם קוד הבסיס ועוברת בתיקון.
- כל הארבעה עברו analyze, format ו־pre-commit hook. נבדקו חפיפות עם PRים פתוחים; אין התנגשויות חדשות לעומת dev. ארבעתם שולבו יחד ללא קונפליקטים, וניתוח הקוד של השילוב עבר. **104 בדיקות השילוב עברו**, כולל מסלולי שני תיקוני החיפוש יחד, lifecycle של אינדוקס והדפסה native.

### ראיות CI בסיום הסבב המקורי

| PR | HEAD | מצב CI מלא |
|---|---|---|
| #5783 | `26208b49` | **ירוק** — [45045903975](https://github.com/Otzaria/otzaria/actions/runs/45045903975) |
| #5785 | `c322ab9f` | **ירוק** — [45046164846](https://github.com/Otzaria/otzaria/actions/runs/45046164846) |
| #5786 | `338322d4` | **ירוק** — [45046642655](https://github.com/Otzaria/otzaria/actions/runs/45046642655) |
| #5788 | `00f7cae2` | **ירוק** — [Flutter Tests](https://github.com/Otzaria/otzaria/actions/runs/45048933532) וגם [Windows WebView2 Smoke](https://github.com/Otzaria/otzaria/actions/runs/45048933463) |

בכל אחת מארבע ריצות Flutter Tests הירוקות: 13 עבודות עברו, ושתי עבודות native שלא נוגעות לשינוי דולגו לפי מסנני הנתיבים. ה־Analyze, חמשת test shards, בדיקות Windows, goldens ובניות Windows/Linux עברו.

**מצב ה־issue בסיום הסבב המקורי היה 31/43 שהושלמו. המצב המעודכן הוא 32/43, עם 11 סעיפים פתוחים או חלקיים; [כל 28 ה־PRים ומצבם](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7094792207).** ארבעת מימושי הסבב הבא — E07 והחלק האפליקטיבי של M01/M02/Q02 — הושלמו גם הם. [תיאום הסבב השני](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7082740798).

<details>
<summary>התיאום המקורי — פורסם לפני המימוש</summary>

## בעבודה — ארבעה PRים בצד אוצריא, 22 בנובמבר 2026

`yom-chadash` — הסוכן הראשי ושלושה סוכנים לוקחים כעת ארבע משימות נפרדות. **נא לא להתחיל מימוש מקביל של הסעיפים האלה; נעדכן כאן קישורים ל־PRים ולבדיקות.**

| משימה | אחראי | היקף |
|---|---|---|
| R05 | הסוכן הראשי | בעלות על פתיחת מסמכי PDF באינדוקס: פינוי השלמה מאוחרת אחרי timeout ומניעת עבודות חילוץ יתומות/חופפות |
| S11 | סוכן 1 | עדכון תוצאות וקטעי הקשר לפי עמוד, כולל חיפוש מעגלי, בלי בנייה מחדש של תוצאות קיימות |
| S12 | סוכן 2 | הדגשות חיפוש מתקדם לפי צורך/עמודים רלוונטיים, בלי סריקה מלאה נוספת של הספר |
| S16 | סוכן 3 | מדידת metadata לפי הצורך בהדפסת טווח ובתצוגה מקדימה |

**מגבלה מחייבת לסבב הזה:** שומרים על גרסאות Flutter ו־pdfrx והתלויות הנעולות הקיימות באוצריא. אין תלות בשדרוג ל־pdfrx 3.x או ב־Flutter החדש. נבדוק רגרסיות, היקף העבודה לפני/אחרי, חפיפה עם PRים פתוחים ושילוב ארבעת השינויים. כל PR יהיה ממוקד במשימה אחת. אחרי השלמת המימוש והבדיקות נסמן את המשימות כבוצעו גם אם ה־PRים עדיין פתוחים, בהתאם למדיניות המעקב שכבר מופיעה בראש ה־issue.

</details>

**yom-chadash** 2026-11-22T17:18:
## הסבב השני בצד אוצריא — ארבע המשימות הושלמו

מצב נוכחי שאומת מחדש ב־23 בנובמבר:

- [x] **M02 / פריסת ספר — [#5800](https://github.com/Otzaria/otzaria/pull/5800):** כל ארבעת ה־workflows ירוקים על `9a1c6c691db4b13d487cc0532f58ae9f6c7505de`; מוכן ל־review. [Flutter CI](https://github.com/Otzaria/otzaria/actions/runs/45089924311). [תוצאות ההשוואה הזוגית המאוחרות והמגבלות](https://github.com/Otzaria/otzaria/pull/5800#issuecomment-7097029835) מציגות גם שיפורים וגם החמרות; אין הבטחת האצה כוללת.
- [x] **M01 / מדידת הקורא — [#5802](https://github.com/Otzaria/otzaria/pull/5802):** כל תשעת ה־workflows ירוקים על `a9312c6847287f30cd4cee7d9a02cd6bd1b12ad7`, כולל מסלול profile; מוכן ל־review. [Flutter CI](https://github.com/Otzaria/otzaria/actions/runs/45061423830).
- [x] **Q02 / חבילות Linux ו־Windows — [#5803](https://github.com/Otzaria/otzaria/pull/5803):** כל שמונת ה־workflows ירוקים על `1336b17fc623aed7f2b22c6f6edeaf18dccd0872`; PDF נבדק בחבילות בפועל, וה־PR מוכן ל־review. [ראיות native](https://github.com/Otzaria/otzaria/pull/5803#issuecomment-7086098131).
- [x] **E07 / תקציב וביטול רינדור מקדים — [#5806](https://github.com/Otzaria/otzaria/pull/5806):** המימוש והבדיקות הושלמו, וה־PR כבר מוזג.

הרחבות ההמשך הושלמו גם הן: #5805 כבר מוזג; #5808, #5809 ו־#5812 ירוקים ומוכנים ל־review. אין שדרוג SDK או תלות. סעיפי M01/M02/Q02 הרחבים נשארים חלקיים בהתאם לעבודת החבילה, למדידות ול־QA הפיזי שעדיין חסרים.

<details>
<summary>התיאום המקורי וראיות המימוש הראשונות — מצב ה־CI העדכני מופיע למעלה</summary>

## הסבב השני בצד אוצריא — מימושים ותיאום

**הושלמו המימוש והבדיקות המקומיות:** פריסת ספר M02 ב־[#5800](https://github.com/Otzaria/otzaria/pull/5800) — 33 בדיקות ו־CI ירוק; כלי מדידת הקורא M01 ב־[#5802](https://github.com/Otzaria/otzaria/pull/5802) — 70 בדיקות, analyze ובדיקות native נוספות לאחר rebase; תרחיש חבילות Linux/Windows של Q02 ב־[#5803](https://github.com/Otzaria/otzaria/pull/5803) — 87 בדיקות Dart, עשר בדיקות Python ו־293 assertions של PowerShell. PRים #5802/#5803 פורסמו ל־review עם `run-ci`; הרצות החבילה בפועל ממתינות ל־CI ואינן מדווחות כאן כהצלחה.

**E07 הושלם ופורסם ב־[#5806](https://github.com/Otzaria/otzaria/pull/5806):** 101 בדיקות ירוקות, שמונה רגרסיות נכשלו מול dev, full analyze ו־hook ירוקים. נוסף probe native לבקשות רינדור ולבעלות על תמונות; 26 תמונות שהושלמו עם 26 מפתחות גולמיים שונים, 11 ניסיונות שבוטלו, וכל 38 ידיות ui.Image שנצפו שוחררו. אין טענה על CPU/release או על שקילות של מפתחות עם defaults שונים. CI בהרצה. גם [אימוץ S07 הושלם ב־#5805](https://github.com/Otzaria/otzaria/pull/5805), עם 27 בדיקות; [אימוץ E02](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7083255641) עדיין באימות. [הרחבת Q02 ל־Android ול־macOS](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7083564511) נתפסה ומתבצעת בשני PRים תלויים נוספים.

לאחר השלמת המימוש והבדיקות של R05/S11/S12/S16, הסוכן הראשי ושלושה סוכנים ממשיכים לארבע משימות נפרדות. **החלקים הבאים מטופלים בידי @yom-chadash או כבר פורסמו; נא לא להתחיל להם מימוש מקביל.**

| משימה | אחראי | החלק הנתפס באוצריא |
|---|---|---|
| **E07** | הסוכן הראשי | הגנת תמונות נחוצות מפני רינדור מקדים, ביטול עבודה שהתיישנה, זהות תוכן/קנה מידה ובדיקות תקציב קטן ו־lifecycle |
| **M02 — פריסת ספר** | סוכן 1 | הסרת סריקת כל מידות העמודים ב־BookViewLayoutMemo כשמסמך ופריסה לא השתנו; invalidation לפי שינוי עמודים, תוך שימור RTL, כריכה וגדלים מעורבים |
| **Q02 — bundle בפועל ב־Linux וב־Windows** | סוכן 2 | הרחבת installed plugin probe וה־workflows הקיימים ב־Linux וב־Windows לתרחיש צפייה, חילוץ/אינדוקס, הדפסה וביטול עם ה־PDFium שבחבילה הבנויה; ראיות ל־loader paths ושימור הבידוד והסריאליזציה |
| **M01 — מדידת הקורא** | סוכן 3 | הרחבת כלי הביצועים הקיימים לקורא PDF אמיתי עם corpus דטרמיניסטי, מוכנות controller ותמונה סופית בנפרד, סיגנל preview ראשון שאינו זמין מסומן במפורש, וסיום בכשל או timeout |

**אין שדרוג SDK או תלויות:** Flutter 3.47.7, pdfrx 2.13.1 ו־pdfrx_engine 0.9.3 שכבר נעולים ב־dev. #5018 סגור ולא מוזג; מתייחסים למצב הנוכחי של dev ולא מניחים שה־fork ההיסטורי עדיין בשימוש.

**תיאום לפני הרחבה ל־Windows:** בסריקת הפערים נמצא שגם Windows כבר מריץ את אותו integration target ב־workflow קיים. אנו תופסים גם את הרחבתו לתרחיש PDF ולבדיקת נתיבי ה־DLL בפועל, באותו PR Q02; נא לא להתחיל עבורו מימוש מקביל.

**היקף הסימון:** M01/M02/Q02 הן משימות רחבות. השלמת החלק באוצריא תתועד במפורש, אבל לא תסגור אוטומטית את מלוא משימת המעקב: שינויים פנימיים במנוע, שדרוג SDK ומטריצת QA במכשירים שלא נבדקו יישארו פתוחים. לכל PR יהיו בדיקות, הוראות שחזור, מצב CI והבחנה בין מה שנמדד לבין מה שלא נמדד.

</details>

**yom-chadash** 2026-11-22T17:50:
### הושלם בצד אוצריא — S07: טעינת metadata בתמונות ממוזערות

**מומש, נבדק ופורסם ב־[#5805](https://github.com/Otzaria/otzaria/pull/5805), וכבר מוזג.** הסטטוס אומת מחדש ב־23 בנובמבר. 27 בדיקות עברו, כולל 7 חדשות; 5 מהן נכשלות מול dev לפני התיקון. נבדק PDF native בן 60 עמודים עם גדלים משתנים: קריאות ה־loader משתנות מ־`[null, 20]` ל־`[20]`. במסמכי 100/1,000/10,000 עמודים עם 20 התראות, החלונית מבצעת 0 קריאות טעינה נוספות במקום 21. אלו מוני API, לא מדידת CPU/RSS. full analyze ו־pre-commit hook ירוקים; אין שינוי SDK או תלויות. רכיב האימוץ הזה הושלם גם לפני merge, בהתאם להנחיית בעל ה־issue.

---

### תיאום המשך — אימוץ אפליקטיבי של S07 במסגרת M02 (22 בנובמבר 2026)

**התיאום המקורי — @yom-chadash, הסוכן search_incremental:** מעבר לשמונת ה־PRים של שני הסבבים, סריקת הקוד מצאה שחלונית התמונות הממוזערות משתמשת ב־`PdfDocumentViewBuilder`, שמתחיל טעינת מידות מתקדמת נוספת גם כאשר `PdfViewer` כבר מנהל אותה. אנו מטפלים בחיבור באוצריא: חלונית שמחוברת למציג תצרוך את המסמך ואירועיו בלי להתחיל סריקה נוספת, עם שמירת מסלול טעינה לשימוש עצמאי.

הבדיקות יכסו מסמך progressive, מספר התחלת טעינות בפועל, עדכוני מידות, ניווט, החלפת מסמך, הסתרה ו־dispose. אין שדרוג Flutter/pdfrx ואין מימוש חוזר של מנגנון single-flight הפנימי שכבר מוזג ב־pdfrx#833. S07 המקורי נשאר מסומן כהושלם ב־upstream; כאן מדובר ברכיב האימוץ האפליקטיבי של M02, שיקבל PR נפרד לאחר בדיקות.

E07, M01 ו־Q02 ממשיכים בהתאם ל[חלוקת הסבב השני](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7082740798); M02/פריסת הספר כבר מומש ב־[#5800](https://github.com/Otzaria/otzaria/pull/5800).

**yom-chadash** 2026-11-22T17:59:
### הושלם בצד אוצריא — E02: העתקה וחילוץ בחירה ארוכה

**מומש, נבדק ופורסם ב־[#5808](https://github.com/Otzaria/otzaria/pull/5808); כל ארבעת ה־workflows ירוקים וה־PR מוכן ל־review.** HEAD `fc940bb84a2c0d506aa7526b1846146375566977`; [Flutter CI](https://github.com/Otzaria/otzaria/actions/runs/45062372930). הסטטוס אומת מחדש ב־23 בנובמבר. 52 בדיקות ירוקות, כולל 15 חדשות, full analyze ו־pre-commit hook. ב־PDF native דטרמיניסטי בן 1,001 עמודים, Copy החדש משאיר את המטמון על **3 עמודים / 77,478 בתים**, בעוד קריאת הייחוס הישנה מגיעה ל־**1,001 עמודים / 26,182,976 בתים**. כל 273,744 תווי הפלט זהים. בדיקת הרגרסיה נכשלת על dev לפני התיקון, ובדיקת תאימות עברית/בחירה הפוכה/עמוד ריק עוברת בשניהם.

המדידה מתייחסת למטמון טקסט ב־Dart, לא ל־RSS או להקצאות native. אין שינוי ב־pins של צרכנים אחרים; מחרוזת הפלט עדיין גדלה עם כמות הטקסט, והחילוץ של המנוע עדיין כולל geometry. הקריאה הישירה עשויה לקרוא שוב עמוד אמצע שכבר היה במטמון, כדי לא לשמר geometry ולא להשתמש בתוכן שהתיישן לפני אירוע העדכון. רכיב האימוץ באוצריא הושלם לפני merge, לפי הנחיית בעל ה־issue.

---

### תיאום המשך — אימוץ אפליקטיבי של E02 במסגרת M02

**התיאום המקורי — @yom-chadash, הסוכן הראשי, בהמשך ל־E07:** בגרסאות הנעולות, שלושה צרכנים באוצריא קוראים ל־`getSelectedText()` שמחזיק את נתוני המיקום של כל עמודי הבחירה עד חיבור הטקסט: Copy, חיפוש כללי מהבחירה ופעולות תוספים. אנו מנתבים אותם לחילוץ עמוד־עמוד דרך ה־API הציבורי, עם שימוש בקצוות הבחירה וחילוץ ישיר של עמודי האמצע, בלי להכניס את הגאומטריה שלהם למטמון המשותף. קריאה ישירה גם מונעת שימוש בטקסט ישן לפני הפצת אירוע החלפת עמוד; היא מוותרת על reuse של טקסט אמצע שכבר נטען.

המימוש ישמר את סדר הטקסט, גבולות הבחירה, עברית ורווחים, בדיקות הרשאת העתקה, המתנה ללוח, ביטול והחלפת מסמך. לא נשנה pins או נפנה מטמון ששייך לצרכנים אחרים. בדיקת native תבחן בחירה של 1,000+ עמודים, פלט זהה והיקף מטמון לפני ואחרי; ייבדקו גם בחירה הפוכה, עמוד ריק, ביטול ונתוני עמוד שהתיישנו.

E02 המקורי ב־upstream נשאר מסומן כהושלם ב־pdfrx#834. ה־PR באוצריא יפתור retention אצל הצרכנים שלנו; bookkeeping הפנימי של pins וחילוץ הגאומטריה בתוך המנוע נשארים חלק מאימוץ M02. אין שדרוג SDK או תלויות. אימוץ S07 מתואם בנפרד ב[תגובה זו](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7083147499).

**yom-chadash** 2026-11-22T18:23:
### Q02 — הרחבות Android ו־macOS הושלמו ונבדקו בפועל

- [x] **Android — [#5809](https://github.com/Otzaria/otzaria/pull/5809).** HEAD `6f019629`: שמונת ה־workflows ירוקים וה־PR הוחזר ל־review. ששת שלבי ה־PDF עברו באפליקציה המותקנת באמולטור: קורא, אינדוקס, רסטר PdfRenderer, ייצוא RTL, ביטול והתאוששות, פתיחה מחדש וסגירה. אומתו זהות ה־APK וה־PDFium הטעון, ואפס משאבים בבעלות התרחיש; [ראיות](https://github.com/Otzaria/otzaria/pull/5809#issuecomment-7086078578).
- [x] **macOS — [#5812](https://github.com/Otzaria/otzaria/pull/5812).** HEAD `ddfb8f9b`: תשעת ה־workflows ירוקים וה־PR הוחזר ל־review לאחר ריצה חוזרת של כשל תשתית GitHub. ששת השלבים עברו בחבילת `.app` אמיתית ב־profile, עם dyld/symbol/hash provenance ו־CoreGraphics הנפרד של printing; [ראיות](https://github.com/Otzaria/otzaria/pull/5812#issuecomment-7086295849).

הבסיס המשותף [#5803](https://github.com/Otzaria/otzaria/pull/5803) הושלם גם הוא: HEAD `1336b17f`, שמונה workflows ירוקים, ו־PDF בפועל ב־Linux וב־Windows; [ראיות וגבולות פירוש היציאה של Windows](https://github.com/Otzaria/otzaria/pull/5803#issuecomment-7086098131). לא הוסרה ספרייה בגלל שם דומה, ונשמרו ה־loader והסריאליזציה הקיימים.

סדר התלויות: **#5803 → #5809 → #5812**. החיבורים המשותפים שולבו לפני הבדיקות; Flutter **3.47.7**, pdfrx **2.13.1** וה־lockfile נשארו ללא שינוי. בדיקות אלה אינן QA של מכשיר Android פיזי חלש/בינוני או של מדפסת.

גם ההמשך המתואם הושלם: [iOS #5813](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7084041185) עבר את כל תשעת ה־workflows, ו־[מטריצת Windows/Linux ARM64 ב־#5832](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7086411607) עברה את כל עשרת ה־workflows. שני ה־PRים מוכנים ל־review; המצב אומת מחדש ב־23 בנובמבר. מטריצת המכשירים הפיזיים נשארת נפרדת.

**yom-chadash** 2026-11-22T19:00:
## Q02 / iOS Simulator — הושלם, כל ה־CI ירוק וה־PR מוכן ל־review

פורסם **[#5813](https://github.com/Otzaria/otzaria/pull/5813)** על HEAD הנוכחי `3d3d8e154161fe5551b0b5647893745ff40455fc`. העבודה סומנה כאן לפני המימוש; אין להתחיל מימוש כפול.

- [x] יעד עצמאי שמפעיל את אוצריא האמיתית ומחייב צפייה, אינדוקס, רסטר, ייצוא RTL, ביטול/התאוששות ופתיחה מחדש/סגירה.
- [x] אימות host של Simulator בבעלות הריצה, UDID/runtime/ABI, יעד Mach-O של iOS Simulator (`platform=7`) ו־hash זהה של executable/PDFium בבנייה, בחבילה המותקנת ובתמונות שנצפו בתהליך.
- [x] הפרדה מתרחיש WKWebView הידני: תרחיש שלא הורץ מסומן `notRun`; אין טענה לבדיקת מכשיר או מדפסת פיזיים.
- [x] תיקון כשלים שנמצאו ב־CI: `--keep-app-running` רק במסלול iOS, כדי ש־Flutter לא יסיר את ההתקנה לפני בדיקת הקונטיינרים; משתני Simulator מתועדים כזמינים/חלקיים/חסרים לפי התצפית, וכל ערך קיים שסותר את ה־receipt מכשיל. קונטיינרי Bundle ו־Data של אותו UDID, בעלי הסמלים, ABI, Mach-O וה־hashes נשארים חובה.
- [x] בדיקות חוזה חיוביות ושליליות וניקוי ב־finally שמוחק רק את ה־Simulator שיצרה הריצה; התיקונים עברו סקירות root וסוכן נוסף.
- [x] כל תשעת ה־workflows עברו על HEAD `3d3d8e154161fe5551b0b5647893745ff40455fc`, כולל [iOS Simulator ו־Apple בפועל](https://github.com/Otzaria/otzaria/actions/runs/45076867086) ו־[Flutter Tests](https://github.com/Otzaria/otzaria/actions/runs/45076867123). ה־PR הוחזר ל־review והסטטוס אומת מחדש ב־23 בנובמבר.

במימוש הראשוני עברו 69 בדיקות Dart ו־53 בדיקות Python, full analyze, lockfile enforcement וה־hook. ניסיונות מהדר מקומיים שנקטלו לפני בדיקות אינם נספרים כהצלחות. בתיקון האחרון נוספו 8 בדיקות Python ו־3 בדיקות Dart; סביבת ההרצה המקומית אינה זמינה ולכן לא נטען שהן הורצו מקומית. [כל 63 חוזי Apple ב־Python עברו ב־CI](https://github.com/Otzaria/otzaria/actions/runs/45076867086/job/137376258941), כולל 34 של iOS; [full Analyze על ה־HEAD הנוכחי עבר](https://github.com/Otzaria/otzaria/actions/runs/45076867123/job/137376029303).

סדר התלות: **#5803 → #5809 → #5812 → #5813**. אין שדרוג Flutter/pdfrx. המימוש מסומן כהושלם גם לפני merge, אך Q02 הרחב נשאר חלקי עד השלמת מטריצת המכשירים והמדפסת הפיזיים.

**yom-chadash** 2026-11-22T19:22:
**תיקון המשך בתוך E02 / #5808 — הושלם המימוש ואומתו הרגרסיות ב־CI, @yom-chadash.**

בסקירת הראש `876df41` נמצא שמטמון הטקסט של בחירה יכול להישאר בבעלות הקורא אחרי החלפת מסמך או איפוס בחירה ש־pdfrx מבצעת בלי התראת בחירה. התיקון משחרר את ה־snapshot בנתיבי הלייפסייקל ובאירועי המסמך, ומנתק את המנוי הישן. עדכון metadata שאינו משנה את הבחירה והעתקה חוזרת ממשיכים להשתמש בטקסט השמור.

**אימות:** על הראש `fc940bb84a2c0d506aa7526b1846146375566977` עברו בפועל כל 41 הבדיקות ב־`pdf_text_selection_actions_test.dart`, כולל שש הרגרסיות החדשות: איפוס בחירה שקט, החלפת עמוד, החלפת מסמך, ניתוק המנוי הישן לפני קריאה חדשה, שימור reuse באירועי replay/metadata וסגירת stream המסמך. ראו [job הבדיקות שהסתיים בהצלחה](https://github.com/Otzaria/otzaria/actions/runs/45062372930/job/137331438092) בתוך [ריצת ה־CI](https://github.com/Otzaria/otzaria/actions/runs/45062372930).

ה־PR עדיין פתוח ולא מוזג. עדכון: ריצת Flutter Tests כולה הסתיימה בהצלחה, כולל עבודות הבדיקות והבנייה ב־Windows, וגם שלושת השומרים Goldens, UI Baseline ו־Lockfile עברו על אותו ראש. לא שודרגו Flutter או pdfrx.

**yom-chadash** 2026-11-22T19:23:
## סבב רביעי — כל ארבע המשימות הושלמו, CI ירוק ו־review

@‏yom-chadash, הסוכן הראשי ושלושת הסוכנים השלימו את ארבע המשימות שכאן. הסטטוס אומת מחדש ב־23 בנובמבר; אין להתחיל מימוש כפול.

- [x] **M01 / corpus גמיש — [#5816](https://github.com/Otzaria/otzaria/pull/5816), printing_on_demand.** מימוש, בדיקות ו־profile אמיתי הושלמו. HEAD `c7a06cc8`: כל תשעת ה־workflows ירוקים וה־PR הוחזר ל־review. נבדק PDF generated עם 600 עמודים מעורבי גודל, קפיצות 1→450→60 ו־zoom, עם hash וזהות קלט/פעולות; [ראיות הריצה](https://github.com/Otzaria/otzaria/pull/5816#issuecomment-7085835094). תומך גם ב־PDF חיצוני חתום ובגדלים אחרים, ללא שינוי ברירות המחדל.
- [x] **M01 / תקציב תמונות ומנוחה לאחר סגירה — [#5817](https://github.com/Otzaria/otzaria/pull/5817), search_highlights.** HEAD `7a55b936`: כל עשרת ה־workflows ירוקים, כולל profile אמיתי, וה־PR הוחזר ל־review. budget חוזר לאפס אחרי הסגירה, ונשמרים שלוש שניות תצפית ו־CPU/RSS עם כיסוי דגימות מפורש; [ראיות הריצה](https://github.com/Otzaria/otzaria/pull/5817#issuecomment-7085649445). דוח fullyLive מזוהה כמנגנון הבדיקה, ואינו מוצג כ־production idle או כמדידת GPU/native allocations.
- [x] **M01 / תצוגת ספר — [#5818](https://github.com/Otzaria/otzaria/pull/5818), הסוכן הראשי.** HEAD `e43f9d31`: כל עשרת ה־workflows ירוקים וה־PR הוחזר ל־review. קורא רגיל ותצוגת ספר עברו בנפרד ב־Windows profile. אומתו mode ספר אמיתי, הסרת שכבות המעבר, thumbnail מפוענח, קפיצות ושלושה זוגות היפוך כיוון; budget אפס אחרי הסגירה; [ראיות מלאות](https://github.com/Otzaria/otzaria/pull/5818#issuecomment-7086148088).
- [x] **Q02 / iOS Simulator — [#5813](https://github.com/Otzaria/otzaria/pull/5813), search_incremental.** התיקונים לשמירת התקנת האפליקציה ולאימות זהות ה־Simulator הושלמו. כל תשעת ה־workflows עברו על HEAD `3d3d8e154161fe5551b0b5647893745ff40455fc`, כולל [Apple/iOS native](https://github.com/Otzaria/otzaria/actions/runs/45076867086), וה־PR הוחזר ל־review. Mach-O, ABI, loaded-image/hash guards וניקוי ה־Simulator בבעלות הריצה נשמרו. [סימון השלמה מלא](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7084041185).

מנוע ההשוואה הקיים תומך baseline, cold/warm, חימום, חזרות ו־p50/p95/p99. אין שדרוג Flutter/pdfrx/dependencies. התוצאות כאן הן בדיקות פונקציונליות ומדידות של ריצה יחידה, ואינן הוכחת speedup או קבלת מטריצת מכשירים פיזיים. המשך מדידה עם binding רגיל פורסם ב־[#5831](https://github.com/Otzaria/otzaria/pull/5831); M01/Q02 הרחבות נשארות חלקיות.

**yom-chadash** 2026-11-22T20:10:
## הושלם M01 — runner משותף ל־Linux/macOS, #5825 ירוק ומוכן ל־review

סריקה נוספת לאחר מימושי הגל הרביעי מצאה פער ישים: התרחיש, ה־fixture, מדידות Flutter והדוח ניידים, אך runner המדידה עוצר במפורש מחוץ ל־Windows. תרחישי Q02 של החבילות בודקים פונקציונליות ואינם מחליפים את מסלול cold/warm, חימום, חזרות, corpus חתום והשוואת protocol 2.

**המשימה הושלמה בידי @yom-chadash, סוכן printing_on_demand; אין צורך במימוש כפול.** מומש runner POSIX משותף שמפעיל את אותם תרחישים ואותו comparator: איתור binary בנוי, הכנה בתהליך נפרד, זהות PID/זמן יצירה, completion/deadline/cleanup של תהליכים בבעלותנו, provenance לפני ואחרי build, metadata של החומרה/SDK/תצוגה ושמירת כשל חלקי. CPU/RSS יירשמו רק עם מקור וזהות תקינים; מדדים שאינם שקולים ל־Windows, כגון private commit/handles, יישארו unavailable.

ההרצה בפועל חוברה לתשתית Linux Xvfb/DBus/Openbox ול־desktop של macOS שכבר קיימות. נוספו חוזים ליציאה מוקדמת, timeout, PID reuse, cold/warm, עץ מקור לא נקי וכשלי build. אין שינוי SDK, comparator חלופי או ספי ביצועים מומצאים. גם שלושת מימושי M01 מהגל הרביעי הושלמו ועברו CI.

### סטטוס המימוש והאימות

- [x] מימוש runner משותף, דגימת CPU/RSS לפי זהות תהליך, הכנה מבודדת, cold/warm, provenance ותמיכה באותו comparator — [PR #5825](https://github.com/Otzaria/otzaria/pull/5825).
- [x] 32 חוזי Python עברו על בסיס השילוב המעודכן; בדיקות כשל מכסות גם זהות fixture אמיתית ומדדי CPU/RSS חסרים. שתי סקירות בלתי תלויות הושלמו, וכן בדיקת תחביר 25 קטעי shell ו־actionlint למעט label בסיס קיים.
- [x] תיקון cleanup של Darwin: `EPERM` מתקבל רק לאחר יציאת הילד בבעלות הכלי, עם leader waitable ו־PID/PPID/PGID צפויים, וכל חברי הקבוצה במצב Z. תהליך חי, חבר לא מזוהה, פלט ps חסר/פגום ושגיאות אחרות נשארים כשל. שש בדיקות רגרסיה נוספו; שתי סקירות קוד עברו.
- [x] נשמרה ראיית profile אמיתית ב־Linux על HEAD קודם `d3b791…`: [job 137363917796](https://github.com/Otzaria/otzaria/actions/runs/45072978352/job/137363917796) וה־validator שלו עברו, artifact `14774112935`. זו הרצת smoke אחת, בלי השוואת לפני/אחרי.
- [x] הרצת Linux על HEAD קודם `88465bb…` עברה בפועל: [job 137377338512](https://github.com/Otzaria/otzaria/actions/runs/45076915334/job/137377338512), artifact `14776341659`, SHA-256 `a88fb00a8ac46ec4be889a63235d2ba813efc8b0894909c687fdd4089412a42e`. ה־validator אימת עץ נקי, fixture v4 עם 600 עמודים, hash PDF ופעולות 1→450→60/zoom×2. בלוג נשמרו controller_ready ‏5059.676ms ו־final_image_ready ‏8372.764ms, עם 6 דגימות RSS ו־5 מרווחי CPU בחלון שלאחר הסגירה. זה smoke יחיד תחת fullyLive/Xvfb; אין טענת שיפור ביצועים או idle של אפליקציית ייצור. הבדיקה מסתמכת על validator ה־CI; ה־ZIP לא נפרס מקומית בזמן ניתוק הסביבה.
- [x] הרצת macOS על HEAD קודם `88465bb…` עברה בפועל: [job 137377598507](https://github.com/Otzaria/otzaria/actions/runs/45076915411/job/137377598507), artifact `14776237708`, SHA-256 `89d76af01d905a6acd4503c5fe5b37a8dcdb3e2dd3098a0e9c34cd698659223b`. כל שש רגרסיות Darwin עברו, ולאחריהן ה־validator אימת אותו corpus חתום, provenance נקי ופעולות הקורא. controller_ready ‏357.157ms, final_image_ready ‏494.329ms; בחלון שלאחר הסגירה נרשמו 6 דגימות ו־5 מרווחי CPU. זו הרצת smoke אחת עם binding ‏fullyLive, ללא השוואת ביצועים ל־Linux או לגרסה קודמת. האימות נשען על לוג ה־validator, בלי פריסה מקומית של ה־ZIP.
- [x] כל עשרת ה־workflows עברו על HEAD הסופי `335c815ff0256ff12c733d7b1437058b6aa63b35`, וה־PR הוחזר ל־review. [Flutter](https://github.com/Otzaria/otzaria/actions/runs/45125708369), [Linux](https://github.com/Otzaria/otzaria/actions/runs/45125708358), [Apple/iOS](https://github.com/Otzaria/otzaria/actions/runs/45125708087), [Windows](https://github.com/Otzaria/otzaria/actions/runs/45125708365). הסטטוס אומת מחדש ב־23 בנובמבר.

ה־PR מוכן ל־review. תוקן גם validator של iOS כדי לדרוש את corpus ה־v4 שבאפליקציה; התיקון עבר חוזים והרצת iOS בפועל. שש בדיקות Darwin עברו ב־CI של macOS, אך לא הורצו מקומית משום שסביבת הביצוע התנתקה; ה־hook הקודם הופעל ללא עקיפה ושרת הניתוח קרס לפני diagnostics. אין טענת analyze מקומי שעבר.

ה־PR כולל דלתה של 8 קבצים מעל בסיס המכיל את כל 16 ה־PRs הקודמים. הוא בודק גם את השילוב שלהם, ללא מיזוג ל־dev. אין שדרוג Flutter/pdfrx. מדידות השוואתיות ומכשירים פיזיים נשארים בנפרד בקריטריוני M01/Q02 הרחבים.

**yom-chadash** 2026-11-22T20:58:
### Q02 — מחזור חיי קורא PDF בחלון desktop — הושלם, CI ירוק ו־review

פורסם [#5830](https://github.com/Otzaria/otzaria/pull/5830), HEAD הנוכחי `d46675fc9358d382045acc9eb6e584f92a956dda`, על הבסיס המשולב #5825. המימוש סומן כאן לפני העבודה; אין להתחיל מימוש כפול.

- [x] חלון PDF אמיתי: hide/show, minimize/restore ו־resize; שחזור bounds, נראות, maximize ו־fullscreen ב־finally עם תצפיות native.
- [x] 1/5/10 טאבי PDF בקבצים נפרדים; אותו מסמך, עמוד ותמונה מוכנה אחרי החלפה/מעבר, ללא ניווט מתקן.
- [x] הודעת `memoryPressure` סינתטית דרך `flutter/system` וה־handler המקורי, עם ACK; 50 מחזורי open/render/native-close עם deadline שנבדק גם אחרי הסגירה האחרונה.
- [x] בעלות וניקוי נפרדים לכל viewer, עבודה native מוגשת במקביל למעברים, חוזי Dart/Python ו־host validations בשלוש פלטפורמות desktop; PR נפרד פורסם.
- [x] שולבו תיקוני CI שנמצאו בהרצות בפועל: שימור התקנת iOS עד לאימות המקור של הבינאריים, זיהוי Simulator ללא תלות במשתני סביבה חסרים, וניקוי Darwin שמבחין בין zombies לבין חברים חיים או לא ידועים.
- [x] כל עשרת ה־workflows עברו על ה־HEAD הנוכחי, כולל [50 מחזורים ב־Linux](https://github.com/Otzaria/otzaria/actions/runs/45126774215), [Windows native](https://github.com/Otzaria/otzaria/actions/runs/45126774171), [Apple/iOS](https://github.com/Otzaria/otzaria/actions/runs/45126774263), Android ו־[Flutter Tests](https://github.com/Otzaria/otzaria/actions/runs/45126774092). ה־PR הוחזר ל־review; הסטטוס אומת מחדש ב־23 בנובמבר. כל 50 המחזורים וה־assertions נשמרו; ה־watchdog הכולל הותאם לעלות software rendering ב־CI, עם deadline של 45 שניות לכל שלב.

אימות מקומי של המימוש המקורי: 83 בדיקות Dart טהורות, בדיקת Flutter ממוקדת של הודעת המערכת, 76 Python ו־303 assertions ב־PowerShell. סקירות root ושני הסוכנים הושלמו. [full Analyze על HEAD קודם עבר ב־CI](https://github.com/Otzaria/otzaria/actions/runs/45076904743/job/137376131178).

על HEAD הקודם `03f03195` עברו full Flutter והחבילות בפועל ב־Linux, ב־Windows וב־Android. [ה־validator ב־Windows](https://github.com/Otzaria/otzaria/actions/runs/45073424289/job/137367238332) אישר גם את מעברי מחזור החיים ואת כל 50 המחזורים. אלו ראיות לגרסה הקודמת; הן אינן מחליפות אימות על ה־HEAD החדש. הסביבה המקומית אינה זמינה לתיקונים האחרונים, ולכן לא נטען שהבדיקות החדשות הורצו בה. Flutter/pdfrx/pdfrx_engine לא השתנו.

ההתראה יזומה ואינה לחץ פיזי של מערכת ההפעלה. OS sleep, מדפסת ומטריצת מכשירים אינם מוכחים בתרחיש הזה; רב־חלונות native מטופל בנפרד ב־[המשך Q02](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7086211192).

**yom-chadash** 2026-11-22T21:32:
### M01 — יעד המדידה עם תזמון Flutter רגיל: הושלם ב־#5831 ✅

[PR #5831](https://github.com/Otzaria/otzaria/pull/5831) עבר ל־**review** אחרי שכל בדיקות ה־CI וריצות ה־native של המועמד הנוכחי עברו. ה־PR עדיין לא מוזג.

היעד מפעיל את אותו `app.main`, את אותם fixtures ואת אותם תרחישי קורא רגיל/תצוגת ספר באמצעות `WidgetsFlutterBinding` הרגיל ו־`LiveWidgetController` הציבורי. בזמן התצפית לאחר סגירה התרחיש אינו מבקש פריימים. SDK, scheduler וקובצי התלויות נשמרו.

- [x] יעד עם binding רגיל ו־dispatcher native.
- [x] זהות binding/dispatcher/מדיניות תזמון/יעד בנייה בדוח, והפרדת דוחות שאינם בני־השוואה.
- [x] אותם תנאי תמונה סופית, ניווט, תקציב תמונות, סגירה ותצפית משאבים.
- [x] completion אטומי אחרי סגירת journal וראיית פריים מאוחר אמיתי בכל הפעלה.
- [x] Windows reader/book-view בשני bindings, ו־Linux/macOS reader בשני bindings.
- [x] full Analyze, כל בדיקות Flutter, חוזי הדוגם וריצות profile בפועל על ה־HEAD הנוכחי.
- [x] בדיקת artifacts והחזרת PR מ־draft ל־review.

**HEAD:** `0b67f88be9aa484751954f21478d2b91af68d220`. מקור המדידה בפועל: PR merge `c40b0ba66e3b11a8432c0a0a2fe4f58e9e4a2c59` עם dev `e1118b15`.

[Flutter Tests](https://github.com/Otzaria/otzaria/actions/runs/45126907284), [כל ארבע ריצות Windows PDF וחוזי הדוגם](https://github.com/Otzaria/otzaria/actions/runs/45126907228), [Linux native ו־profile](https://github.com/Otzaria/otzaria/actions/runs/45126907318), [macOS ו־iOS](https://github.com/Otzaria/otzaria/actions/runs/45126907296) וכן שאר שומרי ה־CI עברו. בעיית startup תוקנה ואומתה גם בהרצות native, ותיקוני iOS/מחזורי החיים שולבו מ־#5830.

ה־artifacts של [reader/framework](https://github.com/Otzaria/otzaria/actions/runs/45126907228/artifacts/14797472118) ושל [book-view/framework](https://github.com/Otzaria/otzaria/actions/runs/45126907228/artifacts/14796996724) נפרסו ונבדקו, לרבות hashes, מקור נקי, completion, scheduler native ותוצאות הפעולות. הראיות מתייחסות למקור המדוד שלעיל.

**היקף ההשלמה:** יעד המדידה והתזמון הרגיל הושלמו. M01 הרחב ממשיך בהשוואה זוגית של שני מקורות על אותו מחשב; ריצת smoke יחידה אינה טענה לשיפור ביצועי production. העבודה הזו נעשתה עם Flutter 3.47.7 ו־pdfrx 2.13.1 הנעולים.

**yom-chadash** 2026-11-22T21:39:
### Q02 — שני חלונות PDF native הושלמו ונבדקו: #5837

המימוש וכל בדיקות ה־CI הושלמו, גם לפני מיזוג ה־PR. המעקב והתיקונים בוצעו על ידי @yom-chadash וצוות הסוכנים, תוך שמירת Flutter/pdfrx הנעולים וה־process-wide gate.

- [x] לפתוח חלון PDF שני דרך `WindowOpener` של אוצריא, עם `MultiViewHost`, `ViewWindowScope` ו־`App` האמיתיים.
- [x] לאמת native handle ו־Flutter view נפרדים, ניווט עצמאי ותמונה מוכנה בשני חלונות; לשמור על המסמך והמיקום בחלון הראשי כשפועלים בשני.
- [x] לבדוק minimize/restore, סגירה ופתיחה מחדש של החלון הנוסף, תוך `IndexingRepository` והדפסה/ייצוא (`PrintPdfSource`/`composePdfSheets`/`Printing.raster`) במסלולים הקיימים, עם קלט דטרמיניסטי, אימות פלט וחפיפת פעולות מוגשות מתועדת. לא להציג hide ב־macOS כהוכחה: פעולת hide של החלון הנוסף היא no-op במימוש הקיים.
- [x] לנקות רק חלונות שנוצרו בתרחיש ולהמתין גם לסגירת מסמך וגם להסרת ה־view מ־PlatformDispatcher, כולל בלינוקס שבו destruction עשוי להידחות.
- [x] להוסיף חוזי קבלה שמכשילים ראיה חסרה או owner/handshake לא זמין ולפרסם PR. נכתבו 33 בדיקות Dart חדשות, וכן חוזי Python/PowerShell; שלוש סקירות קוד הושלמו.
- [x] לחבר Windows release לפעולת תיקון המנוע הקיימת, עם אימות hash של `flutter_windows.dll` מתוך ה־bundle לפני כל launch ותיעוד הזהות בדוח.
- [x] full CI והרצות native עברו: Windows profile + release, Linux x64 profile ו־macOS profile. כל עשרת ה־workflows ירוקים וה־PR הוחזר ל־review.

**HEAD שנבדק:** `f635b8c16f37fc9ef97f082cc3e0824ad5e24d99`, כולל dev `940e0e749`; עץ `5e2072f340ee258762371aa442e360c2cc992335`. [Windows profile/release](https://github.com/Otzaria/otzaria/actions/runs/45133068351), [Linux](https://github.com/Otzaria/otzaria/actions/runs/45133068509), [Apple](https://github.com/Otzaria/otzaria/actions/runs/45133068235) ו־[Flutter](https://github.com/Otzaria/otzaria/actions/runs/45133068180) עברו. גם מטריצת ARM64, Android ו־iOS עברו.

ב־artifacts של Windows release/Linux/macOS אומתו תוצאה יחידה לעמודים 2 ו־4, זהויות חלון ומסמך נפרדות, output וקטורי ו־raster בעל דיו נראה, minimize/restore/close/reopen, ואפס משאבים שנשארו בבעלות התרחיש. תוקנו compositing של alpha, fixture JSON ואימות האינדקס דרך נתיב החיפוש של הממשק. 517 assertions מקומיות של חוזי raster עברו; Flutter/native אומתו ב־CI.

שינה פיזית, מדפסת ומטריצת מכשירים פיזיים עדיין דורשות QA נפרד בתוך Q02 הרחב.

**yom-chadash** 2026-11-22T21:55:
### Q02 — מטריצת Windows/Linux ARM64 הושלמה, CI ירוק ו־review ב־[#5832](https://github.com/Otzaria/otzaria/pull/5832)

@‏yom-chadash והסוכן הראשי השלימו את ההרחבה; נא לא להתחיל עבודה כפולה. נעשה שימוש במתכוני ההפצה הקיימים וב־**Flutter 3.47.7 הנעול**, ללא שדרוג SDK או PDFRX.

- [x] מטריצות x64/ARM64 בשני workflows של החבילות המותקנות, bootstrap של SDK native, נתיבי build ו־JDK תואמים ו־WPE runtime עם hashes נעולים.
- [x] בדיקת ארכיטקטורה אמיתית של executable ושל שלושת מודולי PDF שנצפו בתהליך, עם path/hash/commit/בעלות תואמים. x64 באמולציה או ARM64EC אינם מתקבלים כ־ARM64.
- [x] נשמרו בידוד שתי ספריות PDFium ב־Linux, תנאי cleanup ושערי היציאה של Windows; diagnostics ב־Windows שומרים binaries/PDBs של הארכיטקטורה הנכונה.
- [x] נכתבו 16 בדיקות Python שליליות/חיוביות וארבע assertions ל־diagnostics ARM64; בוצעו שתי סקירות מקור. דוחות ו־artifacts נפרדים לכל ארכיטקטורה מחוברים ל־CI.
- [x] הבדיקות והתרחיש המלא עברו על HEAD `8e4ed46c4341177fdf81ccc0249112114e80a161`: כל 10 ה־workflows ירוקים. ה־PR הוחזר ל־review.

ראיות הביצוע הן ה־CI של העץ שפורסם: [Windows x64/ARM64](https://github.com/Otzaria/otzaria/actions/runs/45126974962), [Linux x64/ARM64](https://github.com/Otzaria/otzaria/actions/runs/45126974982), [Apple](https://github.com/Otzaria/otzaria/actions/runs/45126974906) ו־[Flutter](https://github.com/Otzaria/otzaria/actions/runs/45126974941) עברו. המימוש הושלם גם לפני מיזוג. מטריצת ARM64 כאן היא QA ב־profile של החבילה; מדידות reader בשני ה־bindings נשמרות ב־x64. בדיקות מכשירים ומדפסת פיזיים עדיין נדרשות בקריטריוני Q02 הרחבים.

**yom-chadash** 2026-11-22T22:29:
עדכון ל־[claim בדיקת החלונות האמיתיים](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7086211192): **המימוש והאימות הושלמו ב־#5837; כל ה־CI ירוק וה־PR הוחזר ל־review.**

ה־HEAD הנוכחי הוא `f635b8c16f37fc9ef97f082cc3e0824ad5e24d99`. כל עשרת ה־workflows עברו והסטטוס אומת מחדש ב־23 בנובמבר: [Windows profile/release](https://github.com/Otzaria/otzaria/actions/runs/45133068325), [Linux](https://github.com/Otzaria/otzaria/actions/runs/45133068509), [Apple](https://github.com/Otzaria/otzaria/actions/runs/45133068235) ו־[Flutter](https://github.com/Otzaria/otzaria/actions/runs/45133068180).

התרחיש מפעיל שני חלונות native עם מסמכי PDF עצמאיים, ניווט במקביל לאינדוקס וליצירת פלט RTL, minimize/restore, סגירה/פתיחה מחדש, await של native dispose והיעלמות ה־view. תוקן probe האינדוקס להשתמש בנתיב החיפוש של הממשק; תוצאות האינדקס, התוכן והרסטר אומתו מתוך artifacts של Windows release, Linux ו־macOS. ב־Windows נשמר גם אימות hash של מנוע ה־release המתוקן מתוך ה־bundle.

ה־HEAD המקורי `e26e0d4f…` עודכן במסגרת תיקוני ה־CI. אין שדרוג SDK/תלויות; המיזוג נשאר בידי המתחזקים. זו בדיקת תקינות בחבילה בפועל, ללא טענה לשיפור ביצועים, שינה פיזית או מדפסת פיזית.

**yom-chadash** 2026-11-22T22:36:
### M01 — ההשוואה הזוגית ב־Windows הושלמה: #5871

- [x] כלי זוגי ו־workflow ל־cold/warm על אותו מארח לכל זוג, עם שני SHAs מלאים ו־harness/תלויות/SDK/מנוע זהים.
- [x] 20 בדיקות Python ושתי סקירות עצמאיות; בדיקת provenance, מספר מדידות, launch/iteration/warmup ומניעת השוואה חסרה או skipped.
- [x] כל ששת ה־workflows של HEAD `a48c1f940729ed781307029c050eb194d6d582bd` עברו, כולל [Flutter](https://github.com/Otzaria/otzaria/actions/runs/45129869123) ו־[שני זוגות המדידה native](https://github.com/Otzaria/otzaria/actions/runs/45129869313).
- [x] תוצאות מלאות של מדדי ההשוואה, זמני החזרות, זהויות מקור/מנוע/מארח ו־hashes של artifacts נשמרו בתגובות קבועות: [warm](https://github.com/Otzaria/otzaria/pull/5871#issuecomment-7095029273), [cold](https://github.com/Otzaria/otzaria/pull/5871#issuecomment-7095198668).
- [x] ה־PR הוחזר ל־review. המימוש הושלם גם לפני מיזוג.

הניסוי הוא על 1,000 עמודים, שלוש הפעלות × חמש חזרות לכל פעולת PDF אחרי חימום; לשני מדדי startup שלוש מדידות כל אחד. קבוצת הביקורת היא אותו מקור ללא הדלתא המדויקת של #5800, ולא release היסטורי. התוצאות מעורבות; לא נקבע סף מהירות ולא נטענת האצה אחידה. cold/warm הם jobs נפרדים ואינם מחוברים למדגם אחד.

M01 הרחב נשאר חלקי: ההמשך מתואם ב־#5872 עבור Linux/macOS וב־[משימת corpus חיצוני](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7094716170). מדידת רעש ומטריצת חומרה/מסמכים רחבה נשארות דרושות. Flutter 3.47.7 והתלויות הנעולות נשמרו.

**yom-chadash** 2026-11-23T06:29:
## הושלם סבב ההמשך — 23 בנובמבר 2026, @yom-chadash

הסבב יצא מה־21 PRים שהיו קיימים בעת לקיחת העבודה; אין לפתוח מימושים כפולים. נשמרים Flutter 3.47.7, pdfrx 2.13.1 ו־pdfrx_engine 0.9.3.

חלוקת ארבע המשימות נרשמה לפני שינוי קוד. כולן הושלמו, וכל HEAD נוכחי ו־CI אומתו מחדש ב־23 בנובמבר:

- [x] **הסוכן הראשי — M01/Q02:** השלמת מעקב ה־CI והשילוב של העבודה הקיימת, ובפרט #5837; המשך משימת השוואת before/after באותו runner שכבר נתבעה ב־[תגובה הקודמת](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7086942223).
- [x] **apple_runtime — Q02/iOS, #5813:** אבחון ותיקון ה־CI והרצת ה־PDF בחבילת Simulator בפועל; תיאום תיקונים משותפים לענפים התלויים.
- [x] **framework_probe — M01, #5831:** השלמת הרצות profile עם binding רגיל, בדיקת startup/תזמון/סגירה ותיקון ה־CI.
- [x] **arm64_runtime — Q02/ARM64, #5832:** השלמת ה־CI והאימות הנייטיבי של חבילות Windows/Linux ARM64.


ראיות ההשלמה: [#5837 — כל עשרת ה־workflows](https://github.com/Otzaria/otzaria/actions/runs/45133068180), [#5871 — ההשוואות הזוגיות](https://github.com/Otzaria/otzaria/actions/runs/45129869313), [#5813 — Apple/iOS](https://github.com/Otzaria/otzaria/actions/runs/45076867086), [#5831 — תזמון framework](https://github.com/Otzaria/otzaria/actions/runs/45126907284), [#5832 — Windows ARM64](https://github.com/Otzaria/otzaria/actions/runs/45126974962) ו־[Linux ARM64](https://github.com/Otzaria/otzaria/actions/runs/45126974982). כל ששת ה־PRים פתוחים ומוכנים ל־review.

משימות ההמשך הנוספות נלקחו בנפרד לפני המימוש. [רשימת כל 28 ה־PRים ומצב העבודה המעודכן](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7094792207). סעיפי M01/Q02 הרחבים נשארים חלקיים לפי המדידות וה־QA שעדיין חסרים; השלמת הסבב אינה טענה לבדיקת חומרה פיזית.

**yom-chadash** 2026-11-23T06:33:
## הושלם — S02 / M02: שיתוף גופנים ועברית בפתיחות PDF מקבילות

המשימה של `arm64_runtime` פורסמה ב־[PR #5865](https://github.com/Otzaria/otzaria/pull/5865), וכל הבדיקות על ה־HEAD הסופי עברו. ה־PR הועבר לסקירה (`draft=false`) ב־23 בנובמבר 2026, **לפני מיזוג**, כנדרש. אין תווית automerge.

**HEAD:** `46578f727dfdcc9ef20ee58b5dd7b728d689abbf`  
**Tree:** `57413aa0cf7b0860ac79f22acc2523ac1ca2df2c`

### המשימות שהושלמו

- [x] איחוד בקשות גופן בתהליך לפי כל חמשת מאפייני השאילתה, בלי מטמון תוצאות נוסף; כשל משתחרר לניסיון חוזר.
- [x] תיאום גילוי גופנים בין פתיחות חופפות ופתיחה מחדש לכל מסמך שנפתח לפני הרענון, בעקבות רשימת missing-fonts גלובלית במנוע הנעול.
- [x] שילוב קובצי הדפסה וארבעת מסלולי תוכן העניינים בפתיחה המנוהלת; שמירת bytes/openCustom/ownership למסמך הדפסה בזיכרון.
- [x] טיפול באירועי גופן שמגיעים למסמך חי בזמן render, כדי שלא יאבדו הגופנים של ספר חדש.
- [x] שחרור ההמתנה לאחרים בזמן הזנת סיסמה, כולל אישור וביטול אמיתיים מול PDF מוצפן.
- [x] בחירת משפחת מערכת תואמת ואחריה Tinos ל־ANSI/default/Hebrew, כדי שתחליף monospace גנרי לא יעלים עברית; מסלול platform נשמר לשאר charsets.
- [x] שמירת הצלחה חלקית ורישום שממתין לרענון; retry גם בגילוי ריק, בלי להמתין לעבודה מאוחרת שמחוץ לצילום.
- [x] תור שמחזיק רק עבודה ממתינה ומשתחרר לפני מסירת התוצאה, עם רגרסיות לסביבות FakeAsync נפרדות.
- [x] תיקוני lifecycle בבדיקות ההדפסה/הקורא, אימות CI מלא על ה־HEAD האחרון והחזרה מ־Draft לסקירה.

### ראיות לתועלת ולתקינות

**מוני עבודה:** מול `PdfFontManager` הנעול האמיתי ו־resolver/נתונים/backend סינתטיים, 10 ו־100 בקשות זהות ירדו ל־resolve/load/register/reload יחיד. זו ספירת פעולות ובתים שנמסרו, לא מדידת RSS או זמן פתיחה כולל.

**PDFium אמיתי ב־CI:** עשרה קבצים ללא גופן עברי מוטמע נפתחים במקביל; מתקבלות 20 פתיחות הכוללות reopen לכל אחד, רישום אחד ורענון אחד. כל עשרת המסמכים מחזירים `שלום` ו־618 פיקסלי דיו. שוחזר בפועל גם אירוע של הקבצים שנמסר למסמך ההדפסה בזיכרון, וגם אירוע שנמסר למסמך חי שמרונדר; כל המסמכים תקינים בשני המצבים. אישור וביטול סיסמה אינם חוסמים ספר אחר.

ה־SO הטעון בפועל ב־CI זוהה כ־PDFium 8125: SHA256 `1c251efce460d67437a4c76d4be9033ae2f17bf5603f5bff1af10209b94ca723`. Tinos נקרא מ־`rootBundle`: ‏454,852 בתים, SHA256 `054f3f97a338070c3558a9ce7e302565be85c7436b10bb0a01cf6a41f0782e61`.

**41 בדיקות יחידה + 7 בדיקות native + בדיקת עזר עברו**, יחד עם כל 23 בדיקות ההחלקה, שלוש בדיקות הנתיב ובדיקת המטמון. [בדיקות native/policy והנתיב](https://github.com/Otzaria/otzaria/actions/runs/45151098521/job/137612444006), [coordinator/trackpad](https://github.com/Otzaria/otzaria/actions/runs/45151098521/job/137612444312), [מטמון](https://github.com/Otzaria/otzaria/actions/runs/45151098521/job/137612444101), [artifact תוצאות](https://github.com/Otzaria/otzaria/actions/runs/45151098521/artifacts/14807291967).

[כל ריצת Flutter](https://github.com/Otzaria/otzaria/actions/runs/45151098521) ירוקה, וגם Windows I/O ושלושת ה־guards. בבדיקה ישירה של ה־HEAD: ‏20 check-runs הצליחו ושלושה דולגו בהתאם לנתיבים/טריגרים, ללא בדיקה פעילה או כושלת. [האבחון העצמאי לפני/אחרי](https://github.com/Otzaria/otzaria/pull/5865#issuecomment-7095759960) והראיות המפורטות בגוף ה־PR נשמרו.

### היקף שנותר

במשימה האפליקטיבית הזאת לא נשארה עבודת מימוש או CI פתוחה; ה־PR ממתין לסקירה ולמיזוג. Flutter ‏3.47.7, ‏pdfrx ‏2.13.1, ‏pdfrx_engine ‏0.9.3 ו־pubspec/lockfile נשארו ללא שינוי. נסרקו 93 PRים; החפיפות תואמו, ו־merge-tree מול #5866 נמצא נקי.

גבולות המנוע מתועדים: אין התחייבות לשחזור query שהמנוע ניקז ואז השליך אחרי dispose, לפונט מאוחר בתוך מסמך שכבר נמסר, או לכיסוי כל Unicode. בחירת Tinos לשם לא מוכר עשויה לשנות את מראה התחליף ואינה מבטיחה monospace. יתר המשימות של #5538 מנוהלות ברשימה הראשית של ה־issue.

**yom-chadash** 2026-11-23T06:37:
### M02 / E09 — איחוד יצירת PDF בין תצוגה מקדימה, הדפסה וייצוא: הושלם ב־PR #5866 (טרם מוזג)

@‏yom-chadash והסוכן `apple_runtime` בודקים ומממשים רכיב אפליקטיבי נוסף, ללא שינוי בתלויות.

ב־`PrintingScreen._createBasePdf` המטמון שומר רק תוצאה שהושלמה. בזמן שהתצוגה המקדימה יוצרת PDF ארוך, בקשת הדפסה או ייצוא לאותו מפתח הגדרות יכולה להתחיל שוב את עיבוד הבלוקים, הפונטים והפקת ה־PDF. המשימה: לשתף Future ממתין לאותו מפתח בלבד, לשמור התנהגות תקינה בשינוי הגדרות/מסמך ובכשל, ולשחרר בעלות אחרי השלמה או dispose.

תנאי הקבלה: שתי בקשות חופפות לאותו קלט מפעילות builder פעם אחת ומקבלות פלט זהה; קלטים שונים אינם מתאחדים; כשל מאפשר retry ותוצאה ישנה אינה מחליפה את המטמון של ההגדרות הנוכחיות. זהו צמצום עבודה ועותקים חופפים בצד האפליקציה. API save-to-sink של pdfrx והצורך להחזיק Uint8List למסלול file picker נשארים נושאים נפרדים, ואינם מסומנים כהושלמו במסגרת זו.

- [x] שיתוף הפקת PDF ממתינה, הפרדת קלטים ופורמטים, טיפול בכשל ובניסיון חוזר, הגנה על מקור שהוחלף וסגירה בזמן עבודה.

[PR #5866](https://github.com/Otzaria/otzaria/pull/5866) הועבר ל־review לאחר [CI מלא ירוק](https://github.com/Otzaria/otzaria/actions/runs/45126669134) על HEAD ‏`8268373681d34abe297400747fdd009e77e4bb0f`: ‏Analyze, חמש חבילות בדיקות, בדיקות Windows, בניות Windows/Linux ובדיקות האינטגרציה שלהן, Goldens ו־CI result. [חמש הרגרסיות החדשות וכל בדיקות קובץ פלט ההדפסה](https://github.com/Otzaria/otzaria/actions/runs/45126669134/job/137532643422) עברו בהרצה הראשונה. ה־PR עדיין לא מוזג; ההשלמה כאן היא של תת־המשימה האפליקטיבית בלבד.

**yom-chadash** 2026-11-23T06:45:
### E06 / M02 — עצירת חיפוש PDF בלי להפעיל סריקה חלופית: הושלם ב־PR #5870 ✅

@yom-chadash והסוכן `framework_probe` השלימו את התיקון האפליקטיבי בהמשך ל־S11 / #5783. [#5870](https://github.com/Otzaria/otzaria/pull/5870) נמצא כעת ב־**review**, אחרי CI ירוק; הוא עדיין לא מוזג.

- [x] fallback רק אחרי סריקה מלאה ומוצלחת של השאילתה הנוכחית.
- [x] עצירה, השהיית טאב וכשל אינם מתחילים בדיקת שכבת טקסט או חיפוש חלופי.
- [x] generation/session/זהות searcher ושאילתה נבדקים לפני ואחרי כל טעינת עמוד; עבודה שהתיישנה נעצרת לפני העמוד הבא.
- [x] דגימה שנקטעה בהשהיה מתחדשת פעם אחת בחזרה לטאב, בשני סדרי ההשלמה האפשריים.
- [x] תוצאות חלקיות נשמרות לניווט ומוצגות עם ״עד כה״; עצירה ריקה מוצגת כחיפוש שלא הושלם.
- [x] שמונה רגרסיות widget, סקירה עצמאית מול pdfrx הנעול ואימות CI מלא.

HEAD: `cd4615f830648f48aaf448e4f5d7725def3f372c`. מקור ה־CI: PR merge `43a54c2e4d20973336124876ff39c74160946c95` עם dev `e1118b15`.

[Flutter CI](https://github.com/Otzaria/otzaria/actions/runs/45128007303) עבר: full analyze, כל חמשת shards, בדיקות Windows, בניות Windows/Linux, Goldens ו־CI result. [Lockfile](https://github.com/Otzaria/otzaria/actions/runs/45128029913), [UI Baseline](https://github.com/Otzaria/otzaria/actions/runs/45128030047) ו־[Goldens Guard](https://github.com/Otzaria/otzaria/actions/runs/45128029969) ירוקים. הרגרסיות החדשות עברו בפועל ב־[shard 0](https://github.com/Otzaria/otzaria/actions/runs/45128007303/job/137537751590).

**מה נשאר ב־E06:** תקרת backend קשיחה ו־completeness של החבילה החדשה עדיין אינם זמינים ב־API הנעול. אין כאן סימון שלהם כהושלמו, וחיתוך רשימת UI אינו פותר את מגבלת הזיכרון של המנוע. Flutter 3.47.7, pdfrx 2.13.1 ו־pdfrx_engine 0.9.3 נשמרו. לא בוצעה מדידת CPU כמותית.

**yom-chadash** 2026-11-23T07:22:
### M01 — הרחבת ההשוואה הזוגית ל־Linux ול־macOS

- [x] **המימוש והאימות הושלמו:** [PR #5872](https://github.com/Otzaria/otzaria/pull/5872) הועבר ל־review על HEAD `57c691738356349a6b07ec80857ac215decac94f`. הוא טרם מוזג.
- **כל 11 ה־workflows ירוקים.** נבדקו גם כל 48 ה־check-runs של אותו SHA: ‏45 success ושלושה skipped צפויים, ללא failure או pending. עברו Analyze, סוויטות Flutter, בניות ותרחישי Windows/Linux/Android/Apple, כולל iOS Simulator.
- [ריצת ההשוואה 45140387845](https://github.com/Otzaria/otzaria/actions/runs/45140387845) השלימה את כל ששת הזוגות: cold/warm ב־Windows, Linux ו־macOS. Linux warm הושלם בתוך חלון ה־CI; ההפעלות, החזרות וחוזי האימות נשמרו במלואם.
- המימוש מוכיח בכל תהליך שה־engine מתוך חבילת האפליקציה נטען בפועל, עם SHA לפני/אחרי וראיית מיפוי לאחר completion. ב־Linux נבדקים גם device ו־inode. קובץ זר, נתיב/בינארי שהוחלף או ראיה חסרה מכשילים את ההרצה; מדדים שאינם זמינים נשארים חסרים.
- **ארבע מדידות POSIX של ה־HEAD הסופי נשמרו בתגובות קבועות:** [Linux cold](https://github.com/Otzaria/otzaria/pull/5872#issuecomment-7097250443), [Linux warm](https://github.com/Otzaria/otzaria/pull/5872#issuecomment-7098242103), [macOS cold](https://github.com/Otzaria/otzaria/pull/5872#issuecomment-7097286872), [macOS warm](https://github.com/Otzaria/otzaria/pull/5872#issuecomment-7097252074). נשמרו כל המדדים, ההחמרות, הדגימות וזהויות המקור/עץ/harness/מנוע/SDK/חומרה ו־hashes של הראיות. כל ארבעת הארכיונים אומתו שוב לאחר ההורדה ואינם מכילים PDF; אין איגום בין hosts או מצבי מטמון.
- 72 בדיקות Python עברו, כולל סקירה עצמאית; 52 בדיקות נוספות עברו מתוך snapshot הניסוי. תיקון נתיב העלאת התוצרים מתוך Linux container הוכח בארכיונים המלאים של שני זוגות Linux. קוד המדידה, ה־snapshots וחוזי האימות נשארו ללא שינוי באותו תיקון.
- מקורות הניסוי קבועים: candidate `264c41a6ab0eafe33addf8e05fb0bfbbe7764694`, control `03d00ac4e87bd9cdcb9adffcef7c54a409e81180`. ההפרש הוא בדיוק #5800; תשתית המדידה זהה. התוצאות מעורבות ואינן טענה להאצה כוללת או למדידת כל ה־PRים יחד.
- תלוי ב־#5825 וב־#5871. [דלתא נפרדת לסקירה](https://github.com/yom-chadash/otzaria/compare/5afbc465b472d98f229c57f3965fedd85f172979...57c691738356349a6b07ec80857ac215decac94f). Flutter 3.47.7, pdfrx 2.13.1 ו־pdfrx_engine 0.9.3 וקובצי התלויות נשמרו.

**M01 כולו נשאר פתוח.** חיבור corpus חיצוני מטופל ב־#5873; נותרו corpus מייצג של OCR/סריקות, מכשירים פיזיים, מדידת שונות וספים. סביבת Linux CI וחלון post-close קצר אינם תחליף למדידת GPU פיזי או מנוחה ממושכת.

**yom-chadash** 2026-11-23T07:39:
- [x] תיקון אימות האינדקס ב־#5837 הושלם: התרחיש משתמש ב־`SearchRepository.searchTexts`, נתיב החיפוש של הממשק, עם אותה כותרת מקורית ועם אימות תוצאה אחת בדיוק, נתיב הספר, isPdf ומספר העמוד. אין שינוי ב־fixture או הקלה בתנאים.
- [x] ה־CI של HEAD `f635b8c16f37fc9ef97f082cc3e0824ad5e24d99` עבר בכל עשרת ה־workflows. דוחות Windows profile/release, Linux ו־macOS מאשרים את החיפוש, הצפייה, היצוא הווקטורי, הרסטר וניקוי המשאבים. #5837 הוחזר ל־review.

[הראיות וה־artifacts מפורטים ב־PR](https://github.com/Otzaria/otzaria/pull/5837). Flutter/pdfrx וה־lockfile נשמרו.

**yom-chadash** 2026-11-23T07:48:
### הושלם — M01: חיבור corpus חיצוני להשוואה זוגית מחמירה

PR: #5873 — HEAD `c406de0bcbf481f690d4035bbb5cd9574be3cb6f`, הועבר לסקירה לאחר CI ירוק.

- [x] העברת `--pdf-case` הקיים דרך ההשוואה באותו מחשב, על בסיס #5872 ו־#5871.
- [x] אותו PDF פרטי ואותו manifest קנוני לשני הצדדים, עם SHA-256, מספר עמודים וניווט זהים לקלט המבוקש.
- [x] בדיקות שינוי בקלט ובעותקים לפני/במהלך/אחרי העבודה; הקלט המקורי נשאר לקריאה בלבד. תיקיית פלט `0700` ב־POSIX, ללא שינוי הרשאות או בעלות המקור.
- [x] בדיקות חוזים לשינוי בתים/manifest/hash, לשגיאות בדוחות, ולהעברת הקלט ל־Windows/Linux/macOS. כל 92 בדיקות Python עברו; בוצעה גם סקירה עצמאית.
- [x] Analyze ובדיקות Flutter עברו ב־HEAD הנוכחי; כל 11 workflows ירוקים, כולל Windows/Linux/Android ו־Apple native smoke.
- [x] כל ששת זוגות Windows/Linux/macOS (cold+warm) עברו ב־HEAD הנוכחי; ה־artifacts נבדקו וכל 37 סוגי המדדים ו־1,800 משכי השלבים הגולמיים נשמרו בתגובות ב־PR.
- [x] בדיקת כל תוצרי Linux: מקור הקלט והדוחות, snapshots ו־SDK נקיים, מנוע טעון בתהליכים, comparator ותוצאות מלאות. כל 11 workflows עברו; ה־PR הועבר לסקירה.

הקלט ב־CI נוצר ב־generator הדטרמיניסטי הקיים ונמדד במסלול external כדי לבדוק את החיבור. הוא אינו מחליף את corpus הסריקות/OCR האמיתי או את מטריצת מכשירי הקצה של M01. PDF פרטי אינו מועלה ל־artifacts; ניתן להריץ corpus מקומי באמצעות ה־CLI.

אין שינוי ב־Flutter `3.47.7`, ב־pdfrx `2.13.1`, ב־pdfrx_engine `0.9.3` או ב־lockfile. תיקון ctime של Windows אומת בפועל בשני זוגות native, בנוסף לארבע רגרסיות ולסקירה עצמאית.

ריצת CI: https://github.com/Otzaria/otzaria/actions/runs/45139999229 . ראיות Linux: [cold](https://github.com/Otzaria/otzaria/pull/5873#issuecomment-7097673522), [warm](https://github.com/Otzaria/otzaria/pull/5873#issuecomment-7098189497). זו השלמת חיבור הקלט החיצוני; מטריצת corpus אמיתי וחומרה של M01 נשארת פתוחה.

**yom-chadash** 2026-11-23T07:52:
## צד אוצריא — מצב 40 ה־PRים, 23 בנובמבר 2026

הסוכן הראשי ושלושה סוכנים עובדים בסבבים, עם סימון בעלות מראש ובדיקות חפיפות. פורסמו **40 PRים: 21 שיפורי קוד אפליקציה, 18 PRים של מדידה ובדיקות native ותיקון אוטומציית CI אחד**. בסריקה האחרונה: **6 מוזגו ו־34 פתוחים**. לפי ההנחיה המעודכנת לא נפתחים PRים נוספים. #5880/#5894/#5896/#5897/#5901 השלימו CI והוחזרו ל־review. תיקון iOS ואינטגרציות #5892/#5895/#5898 ממשיכים באימות; תיקון cleanup של macOS נמצא בשילוב ב־#5872/#5873, וריצות Apple נוספות עוד פעילות. מצב review לבדו אינו הוכחה שכל בדיקות הראש החדש הסתיימו. המיזוגים נשארים בידי המתחזקים.

Flutter **3.47.7**, Dart **3.13.5**, pdfrx **2.13.1** ו־pdfrx_engine **0.9.3** נשמרו. אין שדרוג תלות בסבבים שלנו.

### סבב E09 — ארבעה PRים לשמירה ישירה לקובץ

| PR | תפקיד בסבב | מצב נוכחי |
|---|---|---|
| [#5875](https://github.com/Otzaria/otzaria/pull/5875) | בחירת יעד desktop, פרסום ללא דריסה לא מאושרת, שימור הרשאות וניקוי staging. | הושלם על `ae69a188`, ready. בדיקות המוצר וה־CI result עברו. קיים check אדום נפרד של Automerge ללא steps או לוג; לא הופעל מחדש משום שהוא עלול למזג. [אבחון](https://github.com/Otzaria/otzaria/pull/5875#issuecomment-7110626711). |
| [#5877](https://github.com/Otzaria/otzaria/pull/5877) | כותב PdfStream לקובץ ומטמון בסיס משותף עם leases. | המימוש הושלם; HEAD `ae8a3c47` עבר Analyze, חמשת shards, בניות ובדיקות Windows/Linux ו־CI result; ready. |
| [#5878](https://github.com/Otzaria/otzaria/pull/5878) | composer PDFium כותב לקובץ, עם טווח/RTL/N-up וביטול מתוך callback. | הושלם; HEAD `5786d90e`, כל 29 checks הסתיימו בהצלחה או בדילוג צפוי, ready. |
| [#5880](https://github.com/Otzaria/otzaria/pull/5880) | חיבור למסך ההדפסה, שיתוף preview, ביטול/החלפת מקור ו־11 בדיקות UI. | הושלם על `87c92203`; כל בדיקות הראש הנוכחי עברו וה־PR הוחזר ל־review. [ראיות](https://github.com/Otzaria/otzaria/pull/5880#issuecomment-7109973930). |

[בעלות ותנאי קבלה](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7098255974). [הריצה הממוקדת על b4acb021](https://github.com/Otzaria/otzaria/actions/runs/45181438405) עברה: **118 בדיקות ו־4 דילוגים צפויים ב־macOS; 110 בדיקות ו־12 דילוגים צפויים ב־Windows**. כל 11 בדיקות ה־UI ושלוש בדיקות הסיסמה עברו בשתיהן, וגם ארבע בדיקות Windows של הרשאות/נעילה. נשמרו JSONL וזהות SDK/source. זו ראיה ל־HEAD הקודם. ה־HEAD ההיסטורי `5e19709a` שמר את הגנת הקישור הסמלי ואת תלויות הכתיבה העצמאיות; הראש הנוכחי הוא `87c92203` ומשלב גם dev. בדיקת הסיסמה שייכת ל־#5865 ואינה עוד תלות של PR הייצוא. אין להסיק מהריצה הקודמת שה־CI החדש כבר הסתיים.

### סבב E09 בנייד — ארבעה PRים פורסמו ונבדקים

[הבעלות סומנה לפני תחילת המימוש](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7102370294). ארבעת ה־PRים כלולים בספירת 40. השירות #5893 ומימוש Android #5894 הושלמו והוחזרו ל־review; iOS #5892 והאינטגרציה #5895 עדיין ב־draft עד השלמת אימות המערכת.

| PR | אחריות | HEAD ומצב |
|---|---|---|
| [#5893](https://github.com/Otzaria/otzaria/pull/5893) | שירות Dart עם staging פרטי, תוצאה סופית נפרדת מ־ACK ביטול, והגנת בעלות בניקוי. | `12cdc1f4`; הושלם והוחזר ל־review:38 בדיקות model/core/Flutter adapter ו־CI result עברו. שלושה guards הופעלו שוב באותו SHA. |
| [#5894](https://github.com/Otzaria/otzaria/pull/5894) | Android: בחירת תיקייה, מסמך חדש, כתיבה בנתחים, ביטול ושארית יעד. | `a45afdb4`; כל שמונת ה־workflows עברו, כולל 21/21 מקרי native באמולטור, 15 JVM ו־CI result. הושלם והוחזר ל־review. [ראיות](https://github.com/Otzaria/otzaria/pull/5894#issuecomment-7110008471). |
| [#5892](https://github.com/Otzaria/otzaria/pull/5892) | iOS: UIDocumentPicker/asCopy, בעלות עד סיום UIKit ו־Files UI. | `2d20f843`, draft. UIKit/Files חשפו סיום מוקדם כשה־picker עוד פתוח. פורסמו תיקוני harness ואבחון (15 חוזים ו־Analyze ירוקים); תיקון lifecycle ואימות מערכת עדיין בעבודה. [אבחון](https://github.com/Otzaria/otzaria/pull/5892#issuecomment-7110309596). |
| [#5895](https://github.com/Otzaria/otzaria/pull/5895) | חיבור למסך ההדפסה: טווח/N-up/עברית, ביטול/החלפת מקור, Save כפול והודעות אמת. | `b139e1f8`, draft. מימוש המסך ושני מסלולי native משולבים; השלמת iOS ואימות האינטגרציה עדיין נדרשים. ראיית 17/17 בדיקות המסך ו־24 צילומי UI שייכת לראש40d ההיסטורי: [פירוט](https://github.com/Otzaria/otzaria/pull/5895#issuecomment-7107057493). |

לאחר תיקון שלוש הערות initializing formals בשירות, כל ששת קובצי השירות והבדיקות עברו ניתוח Dart עם כללי הפרויקט וה־SDK הנעולים. לאחר מכן עברו בפועל ב־CI כל 38 בדיקות ה־model, ה־core וה־Flutter adapter. מאז שולבו גם תיקוני המתחזקים: iOS/Android אינם נחסמים בפתיחת מקור שהוחלף ב־FIFO, Android מאמת יעד וסוגר את FD המקור, ובדיקות המסך ממתינות לסיום המסך ומנקות התראות. ההיסטוריה והקוד שלהם נשמרו. בדיקת 87 ה־PRים ו־2,573 רשומות הקבצים מתועדת על הראש הקודם; כל פרסום נוסף מלווה ברענון חפיפות. כל PR יוחזר ל־review ומשימתו תסומן כהושלמה לאחר האימות הנדרש על ראשו הנוכחי.

### אימות חוזר לאחר עדכוני המתחזקים

כל תוצאה מיוחסת ל־SHA שנבדק. לאחר האימותים הקודמים המתחזק עדכן מחדש את שרשרת המדידה ב־#5809/#5812/#5813/#5816/#5817/#5818/#5825/#5830/#5831/#5832/#5837/#5872/#5873, וכן את #5870/#5880/#5896/#5898. חלק מהריצות החדשות עדיין בתור; אין לייחס לראשים החדשים את הירוק ההיסטורי. #5783/#5800/#5802/#5803/#5808/#5865/#5866/#5871/#5875/#5877/#5878 עברו את כל ה־workflows על ראשיהם הנוכחיים בסריקה האחרונה. שירות #5893 הושלם והוחזר ל־review, ולאחר שינוי הסטטוס נוצרו guards חוזרים באותו SHA. ב־#5813 retry ממוקד פתר timeout על הראש הקודם2d48, שעבר את כל תשעת ה־workflows; ראש4b45 נבדק כעת מחדש. ב־#5832 ניסיון iOS קודם נדרש אחרי שה־Simulator שנוצר נעלם; ה־PR התקדם ל־62f4 ומנוטר על ראשו החדש. ב־#5880 כשל watchdog של WebView מתועד ב[אבחון](https://github.com/Otzaria/otzaria/pull/5880#issuecomment-7106346612), והניסיון החוזר על5e19 בוטל לפני התחלה אחרי שינוי הראש. תיקון null ב־#5802 נותר ירוק על12b:38 בדיקות דוח ותשעה workflows; [ראיות](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7102070612).

סקירת שינויי המתחזקים הושלמה: תלויות המדידה סודרו מחדש, וחוזי הזהות של bundle/קורפוס/תזמון וניקוי העותק הפרטי נשמרו או הוחמרו. כמה אופטימיזציות מוצר שטרם מוזגו הוצאו מהסטאק של הבדיקות; קוד מוצר שכבר ב־dev לא נמחק. אין להניח שהעץ החדש זהה למיזוג טכני של הישן — בדיקות runtime חדשות עדיין נדרשות.

הקישורים בטבלאות הבאות מתעדים את ההרצות שהשלימו את הסבבים המקוריים. כאשר HEAD עודכן, הם **ראיות היסטוריות**, ויש לבדוק גם את ה־CI החדש לפני הכרזה על ירוק.

### 12 שיפורי קוד האפליקציה מהסבבים שהושלמו

| PR | השינוי | מצב | ראיות CI מהסבב המקורי |
|---|---|---|---|
| [#5783](https://github.com/Otzaria/otzaria/pull/5783) | תוצאות וקטעי הקשר בחיפוש נוצרים לפי דרישה; נשמרת זהות התוצאות בחיפוש שחוזר לתחילת הספר. | ירוק, ready for review | [4 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45075671769) |
| [#5785](https://github.com/Otzaria/otzaria/pull/5785) | בעלות ופינוי תקינים של פתיחת PDF באינדוקס, גם כשהפתיחה מסתיימת אחרי timeout או ביטול. | מוזג | — |
| [#5786](https://github.com/Otzaria/otzaria/pull/5786) | מדידת metadata רק לעמודים שנדרשים להדפסת טווח ולתצוגה המקדימה. | מוזג | — |
| [#5788](https://github.com/Otzaria/otzaria/pull/5788) | הדגשות מחיפוש מתקדם נטענות לפי העמוד הנראה, עם מטמון מוגבל וביטול session ישן. | מוזג | — |
| [#5800](https://github.com/Otzaria/otzaria/pull/5800) | פריסת הספר באוצריא נמנעת מסריקה חוזרת של כל מידות העמודים כשלא השתנו. | ירוק, ready for review | [4 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45089924311) |
| [#5805](https://github.com/Otzaria/otzaria/pull/5805) | התמונות הממוזערות משתמשות בטעינה ההדרגתית שכבר בבעלות המציג. | מוזג | — |
| [#5806](https://github.com/Otzaria/otzaria/pull/5806) | תצוגות מקדימות מתואמות עם התקציב: הגנה על תמונות נדרשות, ביטול עבודה ישנה ובדיקת זהות תוכן ו־scale. | מוזג | — |
| [#5808](https://github.com/Otzaria/otzaria/pull/5808) | העתקת בחירה ארוכה מחלצת עמוד אחר עמוד ושומרת מטמון geometry קטן. | ירוק, ready for review | [4 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45062372930) |
| [#5865](https://github.com/Otzaria/otzaria/pull/5865) | איחוד טעינה ורישום של גופנים בין פתיחות מקבילות, fallback עברי תקין וטיפול באירועים ממסמך חי. | ירוק, ready for review | [5 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45151098521) |
| [#5866](https://github.com/Otzaria/otzaria/pull/5866) | preview ופלט ההדפסה משתפים הפקת PDF בסיס ממתינה; שינוי הקלט פוסל תוצאה ישנה. | ירוק, ready for review | [4 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45126669134) |
| [#5870](https://github.com/Otzaria/otzaria/pull/5870) | עצירה, השהיה או שגיאה בחיפוש אינן מפעילות סריקת fallback ישנה; נשמרת חזרה מהשהיה. | Review; עדכון אחרון באימות CI | [4 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45128007303) |
| [#5874](https://github.com/Otzaria/otzaria/pull/5874) | משך אנימציית הדפדוף נקבע לפי התור העדכני מיד לפני תחילתה, אחרי הכנת התמונה. | מוזג | [4 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45146053523) |

בריצת ההשלמה המקורית של #5865 נבדק `46578f727dfdcc9ef20ee58b5dd7b728d689abbf` (כיום הראש הוא `35b1079d`, שגם האימות שלו עבר): כל חמשת ה־workflows עברו, ו־23 check-runs הסתיימו (20 success ושלושה skipped צפויים). עברו 41 חוזי תיאום/מדיניות גופנים, שמונה מבחני fallback (שבעה עם PDFium), 23 מבחני trackpad, וכל יתר הסוויטה והבניות. ב־#5874 ה־HEAD שנבדק לפני המיזוג הוא `cebe58c3390203bb9dddeaf83065060a069c5ec6`; כל ארבעת ה־workflows עברו. שניהם הוחזרו אז ל־review; #5874 מוזג מאז.

### 16 PRים של מדידה, חבילות ופלטפורמות

| PR | השינוי | מצב | ראיות CI מהסבב המקורי |
|---|---|---|---|
| [#5802](https://github.com/Otzaria/otzaria/pull/5802) | מדידת הקורא האמיתי ב־profile: מוכנות הבקר ומוכנות התמונה, פעולות, frames ומשאבים. | ירוק על `12b5780d`, ready | [9 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45061423830) |
| [#5803](https://github.com/Otzaria/otzaria/pull/5803) | בדיקות צפייה, אינדוקס, רסטר, ייצוא וקטורי ופינוי בחבילות Windows/Linux מותקנות. | ירוק על הראש הנוכחי, ready | [8 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45068052549) |
| [#5809](https://github.com/Otzaria/otzaria/pull/5809) | בדיקות PDF בתוך APK מותקן ובדיקות מעבר לרקע וחזרה באמולטור Android. | Review; עדכון אחרון באימות CI | [8 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45068056895) |
| [#5812](https://github.com/Otzaria/otzaria/pull/5812) | בדיקות PDF בתוך אפליקציית macOS אמיתית ואימות הספריות שנטענו. | Review; הראש החדש באימות CI | [9 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45068060043) |
| [#5813](https://github.com/Otzaria/otzaria/pull/5813) | בדיקות PDF באפליקציית iOS Simulator עם אימות runtime, ארכיטקטורה ובינארי טעון. | Review; עדכון אחרון באימות CI | [9 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45076867123) |
| [#5816](https://github.com/Otzaria/otzaria/pull/5816) | corpus מוגדר ב־manifest, hashes ויעדי ניווט/זום; תמיכה בקבצים מקומיים וב־fixtures בגודל נשלט. | Review; הראש החדש באימות CI | [9 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45067534426) |
| [#5817](https://github.com/Otzaria/otzaria/pull/5817) | תצפיות בתקציב התמונות ובמשאבים בזמן הפעילות ובחלון קצר אחרי סגירה. | הושלם על `a0da944a`, כל עשרת ה־workflows עברו, ready. [ראיות](https://github.com/Otzaria/otzaria/pull/5817#issuecomment-7110336486). | [10 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45070174278) |
| [#5818](https://github.com/Otzaria/otzaria/pull/5818) | מדידות תצוגת ספר: תמונה ממוזערת מפוענחת, מוכנות overlay ודפדוף עם שינויי כיוון. | HEAD `d18505b3`, ready; בדיקות Apple על הראש המעודכן עדיין פעילות/בתור. | [10 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45070287255) |
| [#5825](https://github.com/Otzaria/otzaria/pull/5825) | runner למדידות ב־Linux/macOS, עם CPU/RSS, cold/warm וחוזה ההשוואה המשותף. | Review; עדכון אחרון באימות CI | [10 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45125708369) |
| [#5830](https://github.com/Otzaria/otzaria/pull/5830) | בדיקות hide/show, minimize/restore, resize, עומס 1/5/10 טאבים ו־50 מחזורי פתיחה וסגירה. | הושלם על `7f8c4dbd`, כל עשרת ה־workflows וה־jobs בפועל עברו, ready. | [10 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45126774092) |
| [#5831](https://github.com/Otzaria/otzaria/pull/5831) | יעד מדידה עם WidgetsFlutterBinding הרגיל, נוסף ליעד integration, כדי לזהות השפעת מסגרת הבדיקה. | HEAD `9747b326`, ready; iOS על הראש המעודכן עדיין פעיל. | [10 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45126907284) |
| [#5832](https://github.com/Otzaria/otzaria/pull/5832) | בדיקות חבילות Windows/Linux על x64 ו־ARM64, עם הוכחת ארכיטקטורת הבינארי שנטען. | הושלם על `62f4de67`, כל עשרת ה־workflows עברו, ready. [ראיות](https://github.com/Otzaria/otzaria/pull/5832#issuecomment-7110553758). | [10 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45126974941) |
| [#5837](https://github.com/Otzaria/otzaria/pull/5837) | תרחיש רב־חלונות שמשלב קריאה, אינדוקס והדפסה; כולל Windows release והוכחת פינוי משאבים. | HEAD `3cd6baed`; macOS פעיל. iOS נכשל בזיהוי build settings לפני הבנייה; job בלבד יורץ שוב לאחר סיום Mac. | [10 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45133068180) |
| [#5871](https://github.com/Otzaria/otzaria/pull/5871) | השוואת שתי גרסאות מקור קבועות באותו Windows job, עם אותו harness ותלויות. | ירוק על הראש הנוכחי, ready | [6 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45129869123) |
| [#5872](https://github.com/Otzaria/otzaria/pull/5872) | הרחבת ההשוואה הזוגית ל־Linux/macOS ואימות Flutter engine הטעון לכל תהליך. | לאחר הצלחת הסבב ההיסטורי, אומת מרוץ cleanup של Darwin בראש החדש. תיקון מוגבל עם הוכחת PID/PPID/PGID/all-Z נמצא בשילוב ונדרש CI חדש. | [11 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45140387857) |
| [#5873](https://github.com/Otzaria/otzaria/pull/5873) | חיבור PDF חיצוני מאומת לאותה השוואה זוגית, עם בדיקת זהות הקלט לפני ואחרי וללא העלאת ה־PDF לתוצרי CI. | תיקון cleanup זהה ל־#5872 ישולב גם בשני snapshots כדי לשמור על השוואה תקפה; נדרש אימות הראש המעודכן. | [11 workflows ירוקים](https://github.com/Otzaria/otzaria/actions/runs/45139999862) |

**ראיות היסטוריות להשלמת שני PRי ההשוואה הזוגית:** #5872 על `57c691738356349a6b07ec80857ac215decac94f` ו־#5873 על `c406de0bcbf481f690d4035bbb5cd9574be3cb6f`. בכל אחד עברו כל 11 ה־workflows וכל ששת זוגות המדידה. נבדקו גם 48 check-runs בכל HEAD: 45 success ושלושה skipped צפויים, ללא בדיקה פעילה או כושלת. התוצרים אומתו ותביעות העבודה סומנו כהושלמו.

### תוצאות קבועות לקריאה

- #5871: [Windows warm](https://github.com/Otzaria/otzaria/pull/5871#issuecomment-7095029273) · [Windows cold](https://github.com/Otzaria/otzaria/pull/5871#issuecomment-7095198668).
- #5872, HEAD `57c6917`: [Linux cold](https://github.com/Otzaria/otzaria/pull/5872#issuecomment-7097250443) · [macOS warm](https://github.com/Otzaria/otzaria/pull/5872#issuecomment-7097252074) · [macOS cold](https://github.com/Otzaria/otzaria/pull/5872#issuecomment-7097286872) · [Linux warm](https://github.com/Otzaria/otzaria/pull/5872#issuecomment-7098242103).
- #5873, HEAD `c406de0`: [Windows cold](https://github.com/Otzaria/otzaria/pull/5873#issuecomment-7096423557) · [Windows warm](https://github.com/Otzaria/otzaria/pull/5873#issuecomment-7096534411) · [macOS cold](https://github.com/Otzaria/otzaria/pull/5873#issuecomment-7096534893) · [macOS warm](https://github.com/Otzaria/otzaria/pull/5873#issuecomment-7096605176) · [Linux cold](https://github.com/Otzaria/otzaria/pull/5873#issuecomment-7097673522) · [Linux warm](https://github.com/Otzaria/otzaria/pull/5873#issuecomment-7098189497).

הנתונים נשמרים בתגובות לצד artifacts, כולל מדדים שהחמירו, דגימות גולמיות, hashes, מקורות הניסוי וזהויות הסביבה. תמיכת PDF חיצוני אומתה ב־CI באמצעות fixture סינתטי דטרמיניסטי בן 1,000 עמודים; corpus אמיתי של OCR/סריקות ומטריצת מכשירים פיזיים טרם נמדדו.

### מה נבדק ומה התוצאות מוכיחות

- **חיפוש (#5783):** בתרחיש 1,000 עמודים × 10 התאמות × 100 עדכונים ירד מספר אובייקטי התוצאות שנוצרו מ־382,500 ל־10,000 כאשר כולן נדרשות; בתרחיש חלונית של 20 תוצאות נוצרו 18. זהו חיסכון בעבודה ובבנייה של תוצאות, ולא מדידת זמן תגובה של האפליקציה כולה.
- **הדפסת טווח (#5786):** ב־PDF בן 10,000 עמודים, ה־metadata הראשוני ירד מ־10,000 עמודים לשניים. במדידת הרכיב לטווח של חמישה עמודים, חציון הפתיחה ירד מ־114.6 ל־5.3ms.
- **העתקה ארוכה (#5808):** בתרחיש native של 1,001 עמודים נשמרו במטמון שלושה עמודים / 77,478 בתים, לעומת 1,001 עמודים / 26,182,976 בתים, עם אותו פלט בן 273,744 תווים. הנתון מתאר את מטמון ה־geometry, לא RSS כולל.
- **גופנים (#5865):** בדיקות PDFium ממשיות הוכיחו עשרה מסמכים שנפתחים במקביל — 20 קריאות פתיחה בסך הכול, משום שכל אחד נפתח מחדש פעם אחת אחרי רישום הגופן. נמדדו רישום אחד ו־reload אחד; כל העשרה החזירו `שלום` ו־618 פיקסלי דיו. נבדקו גם מסמך זיכרון, סיסמה ואירוע של ספר חדש שמתקבל במסמך שכבר מרנדר. משפחת מערכת תואמת ואחריה Tinos מועדפים עבור ANSI/default/Hebrew; שאר ה־charsets נשארו במסלול platform. אין התחייבות לתיקון גופן מאוחר בתוך מסמך שכבר נמסר, לכיסוי כל Unicode, לשימור monospace או לשחזור query שהמנוע ניקז והשליך אחרי dispose. [תוצאות סופיות על ה־HEAD האחרון](https://github.com/Otzaria/otzaria/pull/5865#issuecomment-7097642499) · [אבחון שורש ומגבלות](https://github.com/Otzaria/otzaria/pull/5865#issuecomment-7095759960).
- **תזמון הדפדוף (#5874):** שתי בדיקות UI על המסך האמיתי נכשלו על הקוד הישן בדיוק בהשוואת 250/500ms, גם ב־retry, ועברו ללא שינוי בבדיקות אחרי התיקון. [הוכחת לפני/אחרי](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7095923542).
- **רב־חלונות (#5837):** נבדקו תוצרי Windows release, Linux ו־macOS: שני קוראים, אינדוקס שמחזיר את התוצאה והנתיב הנכונים, PDF וקטורי עם טקסט עברי, רסטר עם דיו גלוי, וסיום בלי חלונות/מסמכים/בקשות שבבעלות התרחיש.

**תוצאות ההשוואה הזוגית מעורבות.** ה־snapshots ב־#5871–#5873 מבודדים את ששת קובצי #5800; הם אינם release היסטורי ואינם מודדים את כל 40 ה־PRים יחד. למשל ב־Windows warm, p95 של build/raster ו־CPU שנדגם ירדו, אך חציון החלפות הכיוון עלה מ־3023.646 ל־3213.503ms ו־p95 מ־3070.953 ל־3477.923ms. ב־macOS cold הנוכחי חציון הפתיחה ירד מ־201.644 ל־137.006ms, אך חציון החלפות הכיוון עלה מ־3005.176 ל־3114.214ms. ההחמרות נשמרו והובלטו גם [ב־PR המוצר #5800](https://github.com/Otzaria/otzaria/pull/5800#issuecomment-7097029835); אין טענה להאצה כוללת.

כל זוג נמדד באותו job עם אותו harness, תלויות וקלט, בשלוש הפעלות ובחמש חזרות אחרי חימום. אין איגום בין מארחים, cold ו־warm אינם הוכחה להפרש הנגרם ממטמון מערכת ההפעלה, ו־p95/p99 של 15 דגימות אינם אומדן זנב יציב. ספי רגרסיה עדיין דורשים מדידת רעש. Linux CI כולל תצוגה וירטואלית ורינדור איטי במיוחד; חלון של שלוש שניות אחרי סגירה אינו הוכחה למנוחה ממושכת. #5874 אינו כלול ב־snapshots שנמדדו.

### סדר סקירה ושילוב

ה־PRים של תשתית הבדיקה מצטברים, ובגופים שלהם יש קישורי דלתא נפרדת לסקירה. שרשרת המדידה מתחילה ב־#5802, ממשיכה ב־#5816/#5817 ואז #5818; תשתיות הפלטפורמות משתלבות ב־#5825, ולאחריו #5830 → #5831 → #5832 → #5837. ההשוואה הזוגית מתחילה ב־#5871, ואחריה #5872 → #5873. סדר התלויות מפורט בכל PR; המיזוגים נשארים בידי המתחזקים.

ב־#5874 יש חפיפה נקודתית חדשה עם #5740 סביב משך הדפדוף. בעת שילוב יש לשמור גם את AppMotion/reduced-motion של #5740 וגם את קביעת המשך המאוחרת של #5874. [הנחיית שילוב מדויקת](https://github.com/Otzaria/otzaria/pull/5874#issuecomment-7096265474).


### יתרה מדויקת ב־issue: 11 סעיפים פתוחים או חלקיים

במפה הראשית יש **32 מסומנים מתוך 43**, ו־**11 פתוחים או חלקיים**. 32 הוא המצב הכולל של ה־issue, וכולל גם עבודות upstream קודמות; אין פירושו ש־32 משימות חדשות נעשו בסבב הזה. תתי־המשימות שמומשו באוצריא מסומנות כהושלמו גם לפני מיזוג. חמשת הסעיפים M01/M02/E03/E09/Q02 נשארים חלקיים; ששת האחרים דורשים עבודה בחבילה/ב־backend או אינם מסלול פעיל באוצריא.

| סעיף | מצב | מה נשאר ולמה |
|---|---|---|
| **M01** | חלקי | כלי המדידה והזוגות מומשו. נותר corpus מייצג של OCR/סריקות/ספרים כבדים, מטריצת מכשירים, מדידת רעש וספי רגרסיה; חלק ממוני התור/allocations/GPU דורשים hooks בחבילה. |
| **M02** | חלקי | מומשו התיקונים שבבעלות אוצריא. אינדקס הפריסה הפנימי, העתקת batches בחיפוש וחשבונאות תקציב התמונות עדיין דורשים backport תואם או אימוץ גרסת חבילה. |
| **R01** | בחבילה | פינוי input allocation בכשל פתיחת WASM נעשה בתוך worker של pdfrx; אוצריא אינה הבעלים של ההקצאה. |
| **R10** | בחבילה / ללא caller פעיל | טיפול בכשל SaveAsCopy במסלול encodePdf. אוצריא אינה קוראת למסלול הזה; composePdfSheets הפעיל כבר בודק כשל ומשחרר את ה־callback. |
| **E03** | חלקי; profiling ו־AOT הושלמו | #5896/#5901 עברו CI. ה־API הנעול אינו מפריד native/transfer ואינו מאפשר להשמיט geometry מחילוץ raw. אינדקס חיפוש קומפקטי באפליקציה לא מומש ולא הוכח כמשתלם; אין לייחס את כל היתרה לחסימת SDK. |
| **E09** | חלקי; אימות והשלמת תוספים | שיתוף ההפקה הושלם; ארבעת PRי desktop וארבעת PRי המובייל פורסמו ונבדקים על הראשים הנוכחיים. השלמה נוספת מגינה על יעד קיים ב־ui.exportPdf של תוספים. API encode/sink כללי בחבילה נשאר פתוח. |
| **E10** | בחבילה / ללא caller פעיל | coalescing ו־quota של מטמון HTTP/ranges. הקורא הפעיל באוצריא משתמש בקבצים מקומיים, ואין בו מסלול URI פעיל להצמיד אליו את השינוי. |
| **E12** | backend ניסיוני | scheduler, תקציב ו־lifecycle של backend CoreGraphics הניסיוני ב־pdfrx. הוא אינו backend הקריאה של אוצריא; CoreGraphics של printing הוא מסלול אחר. |
| **Q01** | בחבילה | השלמת מטריצת ה־CI הפנימית של pdfrx, כולל JS/WASM ודפדפן. ה־CI שנוסף לאוצריא אינו מחליף אותה. |
| **Q02** | חלקי | בדיקות חבילות, ARM64, מחזורי חיים ורב־חלונות מומשו. נותרו Android חלש/בינוני ו־iOS פיזיים, מדפסת, sleep/resume ולחץ זיכרון אמיתיים. |
| **S15** | בחבילה | החלפת chunks.find באינדקס נמצאת בתוך worker של Web; הרשימה אינה בבעלות אוצריא. |

### הסבב העשירי — ארבעת ה־PRים פורסמו

[בעלות ותנאי קבלה שסומנו לפני הקוד](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7104669368).

| PR | אחריות | מצב האימות |
|---|---|---|
| [#5896](https://github.com/Otzaria/otzaria/pull/5896) | Framework: פרופיל שלבי טקסט ציבוריים וחוזה דוח. | HEAD `702febf0`; כל תשעת ה־workflows והבדיקות בפועל עברו; הושלם והוחזר ל־review. |
| [#5901](https://github.com/Otzaria/otzaria/pull/5901) | Android/ARM: corpus32עמודים, CLI והרצת Dart AOT מול PDFium. | HEAD `d9522812`; כל עשרת ה־workflows עברו, כולל 47 בדיקות Dart, ‏26 Python והרצת AOT בפועל עם artifact/source מאומתים. הושלם והוחזר ל־review. |
| [#5898](https://github.com/Otzaria/otzaria/pull/5898) | Apple: פרסום בטוח ב־ui.exportPdf — atomic ב־desktop ושירות קובץ ב־iOS. | HEAD `a7cf9f26`, draft. תיקון fixture Windows אומת:147 בדיקות עברו ו־14 דילוגי פלטפורמה, ללא 11 הכשלים הקודמים. iOS והאימות הכללי עדיין נדרשים. |
| [#5897](https://github.com/Otzaria/otzaria/pull/5897) | root: עצירת worker ישן של run-ci לפני ביטול/הרצת SHA שהתיישן. | HEAD `a861c2be`; כל 82 בדיקות האוטומציה ו־Flutter עברו. הושלם והוחזר ל־review. |

ארבעתם כלולים בספירת40. מצב draft יוסר לאחר האימות הנדרש על הראש העדכני; המיזוגים נשארים בידי המתחזקים. [סבב desktop](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7098255974) ו[סבב מובייל](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7102370294) ממשיכים באימות לצד הסבב הזה.

**yom-chadash** 2026-11-23T08:51:
### הושלם — M02, קצב דפדוף לפי התור בזמן תחילת האנימציה — #5874

אני (@yom-chadash, הסוכן הראשי) מטפל בהמשך ממוקד בצד אוצריא. [PR #5874](https://github.com/Otzaria/otzaria/pull/5874) **עבר את כל ה־CI והוחזר ל־review**; התיקון פורסם ב־`cebe58c3390203bb9dddeaf83065060a069c5ec6`.

- [x] לעדכן את משך אנימציית הדפדוף לפי התור **אחרי** הכנת תמונת היעד ולפני תחילת האנימציה, בשני מסלולי ההכנה.
- [x] רגרסיות UI לקלט שנכנס בזמן ההכנה ולתור שמתבטל לפני תחילת האנימציה: שתי הטעויות המדויקות שוחזרו על קוד הייצור הישן, בריצה הראשונה וגם ב־retry. לחיצה: 500ms במקום 250ms; שחרור מקש: 250ms במקום 500ms. [הוכחת CI](https://github.com/Otzaria/otzaria/actions/runs/45143439998/job/137586827983).
- [x] בדיקת חפיפות סופית מול כל 93 ה־PRים הפתוחים: 13 חפיפות נקיות; #3036 עם קונפליקט קיים; ב־#5740 קונפליקט ממוקד חדש שתועד עם הוראות שילוב ב־PR.
- [x] CI ירוק על ה־HEAD המתוקן והחזרה ל־review: כל ארבעת ה־workflows עברו, כולל Analyze, חמשת ה־shards, בדיקות Windows, goldens ובניות Windows/Linux. [הריצה הירוקה](https://github.com/Otzaria/otzaria/actions/runs/45146053523); [שתי רגרסיות ה־UI עברו בריצה הראשונה, ללא שינוי המבחנים](https://github.com/Otzaria/otzaria/actions/runs/45146053523/job/137595553664).

המשך מחושב כעת מיד לפני `forward`, לאחר השלמת ההכנה, בלי לשנות את משכי הבסיס ואת סדר הניווט. אין עדיין ראיה שהתיקון מסביר את שינויי ה־latency שנמדדו. snapshots ההשוואה ב־#5871/#5872/#5873 לא שונו. Flutter, pdfrx והנעילה נשארים כפי שהם.

**yom-chadash** 2026-11-23T10:38:
## הושלם — E09: ארבעה PRים לייצוא PDF גדול בשולחן העבודה

לאחר הסקירה המשלימה נמצא מסלול אפליקטיבי ישים בגרסאות הנעולות: ה־composer של אוצריא מקבל בלוקי פלט מ־PDFium, חבילת `pdf` הנעולה חושפת `Document.write(PdfStream)`, וב־plugin bridge כבר קיימת זרימת תיקייה + שם + אישור החלפה ופרסום מקובץ ביניים. לכן ממשיכים מעבר ל־28 ה־PRים שכבר פורסמו. אין לשכפל את ארבע המשימות הבאות:

- [x] **root — חיבור מסך ההדפסה לשמירה לקובץ בשולחן העבודה, PR #5880, HEAD `87c92203` — הושלם, כל בדיקות הראש הנוכחי עברו וה־PR הוחזר ל־review.** בעלות בלעדית על `lib/printing/view/printing_screen.dart`: חיבור מקורות קובץ, בחירת יעד, snapshot של ההגדרות, ביטול/סגירה, העתקת מקור ללא שינוי ומדידת החיסכון בפלט. חוזי bytes של הדפסה ומובייל נשמרים.
- [x] **arm64_runtime — composer PDFium עם פלט לקובץ, PR #5878 — הושלם, CI ירוק ו־ready for review.** אותו טווח/סדר/RTL/N-up, בלי צבירת פלט מלא ב־BytesBuilder; שמירת דגלי השמירה, בדיקות כשל, ביטול ובעלות על callbacks/מסמכים.
- [x] **apple_runtime — יצירת PDF מטקסט לקובץ ומקור משותף בבעלות מפורשת, PR #5877 — המימוש הושלם; גם עדכון המתחזק `ae8a3c47` עבר CI וה־PR מוכן ל־review.** כותב `PdfStream` עם random-access patches, בסיס קובץ משותף ל־preview/Save ושחרור לאחר סיום משתמשיו; שימור איחוד ההפקות מ־#5866.
- [x] **framework_probe — יעד desktop ופרסום מקובץ ביניים, PR #5875 — הושלם גם על ראש המתחזק `ae69a188`: בדיקות המוצר ירוקות, ready. כשל Automerge נפרד מתועד להלן.** שימוש בדפוס הקיים של תיקייה/שם/אישור החלפה, staging באותה תיקייה, ניקוי בכשל/ביטול ושמירת קובץ היעד הקודם כאשר ההפקה נכשלת.

**בסיס משותף מפורסם:** `924bbf4be824c9687a4bd77a80c752ac7334e329` (tree `2e829b46a435062834267b20a48791fcb4905b55`), המשלב `dev@940e0e7` ואת #5865/#5866. כל 93 ה־PRים הפתוחים וכל שמות הקבצים שלהם נסרקו מחדש. הבסיס ממוזג ללא קונפליקט; דלתאות המימוש של כל PR חדש יופיעו בנפרד לסקירה.

**גבולות וקבלה:** Windows/Linux/macOS משתמשים בנתיב קובץ מקומי. Android/iOS ממשיכים במסלול Save הקיים עד שיש חוזה URI/security-scope מתאים; אין שימוש ב־saveFile עם קלט ריק כדי לבחור יעד. אין הבטחה לזיכרון קבוע: מסמך PDFium, פונטים, פריסה וקלט עשויים להישאר בזיכרון. נבדוק בנפרד את פלט ה־PDF והעותקים שלו, נשמר עברית וטווחים, ולא נקרא את הפלט שוב כ־Uint8List במסלול ה־Save החדש. כל PR יקבל בדיקות ו־CI על ראשו הסופי ויוחזר ל־review לאחר ירוק.

Flutter 3.47.7, pdfrx 2.13.1, pdfrx_engine 0.9.3 ו־pubspec.lock נשארים ללא שינוי. E09 נשאר חלקי במפה הראשית עד שהחלקים הרלוונטיים הושלמו; תתי־המשימות כאן יסומנו כהושלמו גם לפני מיזוג.

**השלמת #5878:** HEAD `186583c9b3ef64c6f8189483c37c868ae82dc89d`; כל 23 checks הסתיימו בהצלחה או בדילוג צפוי, וששת ה־workflows ירוקים. תשע בדיקות native וארבע בדיקות token עברו; ביטול אמיתי עצר כתיבה אחרי 2,523,136 מתוך 37,762,929 בתים. [ראיות וקישורי ריצות](https://github.com/Otzaria/otzaria/pull/5878#issuecomment-7100273571).

**השלמת #5877:** HEAD `bbf88f7af32c11c8afdf66c96c127caab1c18fd8`; 25 check-runs הסתיימו ב־20 הצלחות וחמישה דילוגים צפויים, ללא pending/failure. כל 40 בדיקות הרכיב עברו, כולל מקור דרך aliases/symlinks, הרשאות מטמון, עברית, פיקסלים וחיי מסמך. [ראיות וקישורי ריצות](https://github.com/Otzaria/otzaria/pull/5877#issuecomment-7100418477).

**השלמת #5875:** HEAD `434b92ba3c6bbe072ae50db504ff0673c9966142`; כל 32 check-runs הסתיימו: 29 הצלחות ושלושה דילוגים צפויים, ללא pending/failure. [Flutter CI, כולל CI result](https://github.com/Otzaria/otzaria/actions/runs/45180971869) ירוק וה־PR הוחזר ל־review. בדיקות הפרסום וההרשאות עברו גם באינטגרציה: [Windows/macOS](https://github.com/Otzaria/otzaria/actions/runs/45181438405), ‏110+12 / 118+4 בהתאמה (המספר השני הוא דילוגים צפויים); זהות הקוד וה־SDK מתועדת בגוף ה־PR.

**עדכון #5878:** המתחזק הפריד את ההיסטוריה, HEAD `5786d90e1698d22a25bde15d421a137e0d985cf0`; כל 29 checks הסתיימו בהצלחה או בדילוג צפוי וה־PR מוכן ל־review. [אימות הראש החדש](https://github.com/Otzaria/otzaria/pull/5878#issuecomment-7102466840).

הראיות ל־#5877 על `bbf88f7a` לעיל נשמרות כראיות היסטוריות. `ae8a3c47` מוסיף הגנה מקישור staging סמלי ובדיקת רגרסיה; גם האימות החדש הסתיים: 23 check-runs הצליחו ושישה דילוגים צפויים, כולל CI result `137793135821`, ללא pending/failure. #5880 עודכן בידי המתחזק ל־`5e19709a` וממשיך באימות עצמאי. [סבב המובייל הנפרד](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7102370294) מרחיב את הייצוא ל־Android/iOS לאחר חוזה ownership מתאים.

**אימות ראש #5875 החדש:** `ae69a188` עבר38 check-runs —32 הצלחות ושישה דילוגים מותנים, כולל CI result; כל שמונת סוגי ה־workflows ירוקים. ה־PR נשאר ready. ב־#5880 כל Flutter והייצוא הממוקד עברו על `5e19709a`, אבל תרחיש התוספים דיווח על WebView ראשון אחרי23.53שניות מעבר ל־watchdog20שניות. כל19 השלבים שבוצעו עברו; מקור העיכוב לא הוכח. ניסיון חוזר יחיד בוטל בעודו בתור כאשר המתחזק מיזג dev ל־`87c92203`; אין תוצאת retry ואין הרצה מחדש של הראש הישן. [אבחון וראיות](https://github.com/Otzaria/otzaria/pull/5880#issuecomment-7106346612). קובצי הייצוא זהים, ו־CI של הראש החדש ממשיך.

**אימות סיום על הראש הנוכחי של #5880:** `87c92203` עבר את כל הבדיקות, כולל הייצוא בפועל ב־Windows/macOS, וה־PR הוחזר ל־review. [ראיות](https://github.com/Otzaria/otzaria/pull/5880#issuecomment-7109973930). ארבע תתי־המשימות בסבב זה הושלמו. ב־#5875 בדיקות המוצר עברו, אך נוסף check אדום של Automerge שנכשל בלי steps/log; [הפרדה מפורשת בין התוצאות](https://github.com/Otzaria/otzaria/pull/5875#issuecomment-7110626711).

**yom-chadash** 2026-11-23T13:06:
## המשך ממוקד ל־#5802 — תקינות השוואת תרחישי מדידה

**הושלם — המימוש, הרגרסיות ו־CI ירוק; #5802 הוחזר ל־review — @yom-chadash, סוכן Apple.** הבעלות מסומנת לפני העריכה; אין לפתוח תיקון מקביל לאותה נקודה.

בסקירת עדכון המתחזק `2f2c5fcd141518f9dd0616db89788df361385da6` שוחזר כשל ב־`report.dart`: כאשר metadata של הרץ מכיל `scenarioSet: null` והיומן מכיל `scenarioSet: 'pdf-reader'`, `putIfAbsent` משאיר null; ברירת המחדל הופכת אותו ל־`all`, והדוח מאפשר השוואה שגויה מול תרחיש all. השחזור ב־Dart ישיר מחזיר `comparableWithAll: true`.

- [x] לתקן את השלמת ה־metadata רק כאשר הערך חסר/null, ולהוסיף רגרסיות לחסימת ההשוואה השגויה ולזיהוי יומנים סותרים.
- [x] להריץ את בדיקות הדוח ואת CI על ה־HEAD המעודכן, לשמור את commit המתחזק, ולעדכן את #5802 ל־review אם נדרש.

HEAD `12b5780d1f7fb08c4aa29b6723cb7f26acb26cfe` שומר את commit המתחזק. שתי הרגרסיות נכשלו לפני התיקון, וכל **38 בדיקות הדוח עברו** ב־Dart ישיר; [CI על הראש הזה](https://github.com/Otzaria/otzaria/actions/runs/45182051037) הסתיים בהצלחה, כולל CI result. כל תשעת ה־workflows הרלוונטיים לראש הזה ירוקים; אין בקשה למיזוג אוטומטי.

זהו תיקון בתוך PR מדידה קיים; מספר ה־PRים בסבב אינו משתנה. אין שינוי ב־Flutter, ב־PDFRX או ב־lockfile.

תיקון זה הושלם על HEAD12b. [השלמת E03 הנפרדת](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7104669368) תפורסם ב־PRים נפרדים על בסיסו ותיבדק ב־CI על הראשים שלהם.

**yom-chadash** 2026-11-23T13:19:
## סבב E09 לנייד — ארבע משימות, בעלות מסומנת לפני המימוש

**בעבודה — @yom-chadash והסוכן הראשי + שלושה סוכנים.** ארבעת PRי שולחן העבודה כבר פורסמו והמימוש שלהם הושלם; ריצות CI של עדכוני המתחזק עדיין בתור. ארבעת PRי הנייד פורסמו ונבדקים: #5892, #5893, #5894, #5895. **עדכון סדר הפרסום:** בעקבות תור ה־CI והרצות חוזרות שנדרשו אחרי עדכוני המתחזקים, ארבעת PRי הנייד נפתחו כ־draft כדי להתחיל גם את בדיקות האמולטור וה־Simulator. המעקב ותיקוני ה־CI של הסבב הקודם ממשיכים במקביל. כל PR יועבר ל־review ומשימתו תסומן כהושלמה רק לאחר האימות הנדרש על ה־HEAD שלו.

נסרקו **98 PRים פתוחים וכל רשימות הקבצים שלהם** על dev `734168930980ca705785badb9860e8729565b002`. אין מימוש קיים של ערוץ שמירת PDF מקובץ בנייד. #5740 נוגע גם ב־AppDelegate; שילובו ייבדק במפורש בלי לשנות את עבודת הגופנים שלו.

### חלוקת ארבעת ה־PRים

- [x] **סוכן Framework — שירות Dart לשמירה מקובץ בנייד, PR #5893, HEAD `12cdc1f4` — הושלם והוחזר ל־review.** `lib/utils/file/mobile_pdf_export*` ובדיקות השירות: operationId, staging פרטי לכל פעולה, API שמחזיר handle מיד, result מקורי שמסתיים רק לאחר סיום native, ביטול idempotent, וניקוי שאינו מקדים את צרכן הקובץ. הבסיס הוא dev העדכני, ללא תלות ב־composer או במטמון ההדפסה.
- [x] **סוכן Android — מימוש Android ושער CI נייטיבי, PR #5894, HEAD `a45afdb4` — הושלם והוחזר ל־review. כל שמונת ה־workflows עברו, כולל 21/21 מקרי Android runtime ו־15 בדיקות JVM. [ראיות](https://github.com/Otzaria/otzaria/pull/5894#issuecomment-7110008471).** ערוץ ייעודי ב־`android/app/src/main/kotlin/org/otzaria/otzaria/`, רישום ב־MainActivity, בדיקות JVM/מכשיר אמולטור ו־probe בשירות Dart האמיתי. בחירת תיקייה באמצעות ACTION_OPEN_DOCUMENT_TREE, יצירת מסמך חדש באמצעות DocumentsContract.createDocument והעתקה בנתחים. אין דריסה או מחיקה של URI שלא נוצר בבעלות הפעולה; כשל ניקוי מדווח כשארית ולא מוסתר בביטול.
- [ ] **סוכן Apple — מימוש iOS ושער CI של Simulator, PR #5892, HEAD `2d20f843` (draft; בדיקות UIKit חשפו סיום מוקדם בזמן שה־picker פתוח. פורסמו תיקוני harness ואבחון; תיקון lifecycle ואימות Files עדיין בעבודה).** קבצי Runner, רישום באותו Flutter engine, UIDocumentPicker עם forExporting/asCopy, בדיקות lifecycle ו־Files UI אמיתי. הקובץ נשאר חי עד סיום UIKit; ביטול/סגירת engine אינם מוחקים אותו בזמן שהמערכת משתמשת בו. השינויים ב־project/scheme וב־probe שייכים למשימה זו.
- [ ] **הסוכן הראשי — חיבור השירות ל־PrintingScreen, PR #5895, HEAD `b139e1f8` (draft; המימוש משולב, השלמת תיקון iOS ואימות native עדיין נדרשים).** שימוש במסלול הקובץ שכבר מומש לייצוא PDF בנייד, שמירת טווח/N-up/עברית, ביטול בסגירת מקור/מסך, חסימת Save כפול, הודעות על שם הקובץ בפועל ועל שארית יעד, ובדיקות widget ואינטגרציה. הבסיס הוא #5880, ושלושת ה־PRים החדשים שולבו כתלויות; קובציהם תואמים byte-for-byte לראשים שלעיל.

### חוזה משותף וגבולות האימות

הערוץ הוא `otzaria/pdf_file_export`, בגרסה 1. `exportFile` מקבל operationId/sourcePath/fileName ומסתיים רק בתוצאה saved/cancelled/failed. `cancelExport` מחזיר ACK בלבד; הוא אינו מסיים את Future הייצוא ואינו מתיר מחיקת staging. הצלחה שכבר נקבעה נשמרת גם אחרי ביטול מאוחר.

הנתיב הוא `<getTemporaryDirectory()>/otzaria-pdf-exports-v1/<32-hex-operationId>/<safeFileName.pdf>`: Context.cacheDir ב־Android ו־NSCachesDirectory ב־iOS. זהו קובץ ייעודי לפעולה, ולא קובץ המטמון המשותף של preview. Native מאמת בעלות ונתיב קנוני ומנקה רק את תיקיית הפעולה לאחר סיום הצרכן. שמות ו־URI של יעד או שארית מדווחים רק לפי מידע שנצפה בפועל.

ב־Android זו שמירת עותק חדש בתיקייה; ספק הקבצים רשאי לשנות את השם. אין הבטחה לאטומיות או לסיום סנכרון ענן של ספק חיצוני. ב־iOS משתמשים בחלון השמירה של המערכת. לא מוסיפים fallback של העברת כל ה־PDF כבתים אם הערוץ החדש נכשל. בדיקות אמולטור/Simulator יופרדו במפורש מבדיקות חומרה פיזית.

Flutter **3.47.7**, Dart **3.13.5**, pdfrx **2.13.1**, pdfrx_engine **0.9.3** נשארים נעולים; אין שדרוג חבילות במסגרת הסבב.

**בדיקה לפני פרסום האינטגרציה:** נסרקו מחדש כל 86 ה־PRים הפתוחים וכל 2,485 רשומות הקבצים שלהם, מול dev `ccab9301`. כל 17 החפיפות נבדקו ב־merge-tree; 14 נקיות, ובשלושה PRים תועדו קונפליקטים שכבר קיימים בבסיס. המיזוג מול dev נקי. פירוט הדלתה העצמאית וראיות הסקירה נמצאים ב־#5895.

**אימות מקומי שבוצע:** 33 בדיקות pure Dart; ‏15 JVM ו־20 חוזי Python של Android; ‏13 חוזי Python של iOS; קומפילציה ישירה של Kotlin מול ה־SDK/embedding הנעולים; formatter/UI lint/actionlint. בדיקות Flutter, ‏21 מקרי runtime של Android, ‏22 XCTest ושתי בדיקות Files אמיתיות, ו־17 בדיקות המסך עדיין נדרשות ב־CI. אין לסמן אותן כהושלמו על סמך בדיקות החוזים בלבד.

**עדכון lint ושילוב:** שלושת initializing formals תוקנו בשני קובצי השירות בלבד; 33 הבדיקות עברו מחדש ו־Dart analyzer עם כללי flutter_lints/lints ומקורות ה־SDK הנעולים עבר על כל ששת קובצי השירות והבדיקות. גם probe iOS עבר ניתוח ישיר. השירות שולב בשני ענפי native ובאינטגרציה; native/מסך/pins לא שונו. סריקת 87 PRים ו־2,573 רשומות קבצים אישרה שוב 17 חפיפות ללא קונפליקטים חדשים. הראשים בכותרות המשימות לעיל עודכנו; בדיקות המערכת עודן פעילות.

**עדכון ביקורת native:** probe Android עבר גם הוא Dart analyze ישיר לאחר תיקון שני לינטים. ב־iOS תוקנה קבלת מפריד שורה אחרי מזהה32hex, לאחר שחזור מול ICU אמיתי; נוספו רגרסיות בשתי בדיקות XCTest קיימות. 13 חוזי Python עברו, אך אין עדיין טענה ש־Swift/Files/Android runtime עברו. הראשים לעיל כוללים את התיקונים ומשולבים באינטגרציה.

**עדכוני המתחזקים ושני כשלים שהתגלו בהרצה ממשית:** האינטגרציה `b7e8eab0` שומרת את אימות יעד SAF וסגירת FD ב־Android, פתיחה עם O_NONBLOCK נגד מרוץ FIFO בשתי הפלטפורמות, ואת תיקון teardown/התראות `df336b87`. ב־Android נבנה test APK, אבל תהליך ה־DocumentsProvider העצמאי קרס כי Kotlin stdlib לא נכלל ב־classloader שלו; רכיבי הבדיקה העצמאיים מועברים ל־Java SDK/JDK תוך שמירת ההפרדה וההרשאות. ב־iOS Flutter configure כבר ביצע pod install בהצלחה, ואז runner הפעיל אותו שוב מתיקייה שגויה והכשיל את זיהוי SPM של Sentry; ההרצה הכפולה מוסרת. בדיקת הרגרסיה נכשלה לפני התיקון ו־14 בדיקות Python עברו אחריו. עדיין אין ראיה שכל בדיקות runtime/Swift/Files עברו, והמשימות אינן מסומנות גמורות.

**השלמת שירות Dart:** על `12cdc1f4` עברו בפועל ב־CI 7 בדיקות model, ‏26 core ו־5 Flutter adapter — 38 הצלחות. כל ארבעת ה־workflows וה־CI result עברו, וה־PR הוחזר ל־review. בעקבות שינוי הסטטוס נוצרו שלוש ריצות guards חוזרות על אותו SHA; אין שינוי קוד.

**אינטגרציה ואימות UI:** המתחזק שילב את iOS1ad ו־Androida45 ב־`40d50c2c`, tree `45fe786b`, הזהה לעץ שבדקנו. 14 חוזי iOS ו־23 חוזי Android עברו יחד מקומית. על ההורה `b7e8eab0` [הריצה הממוקדת](https://github.com/Otzaria/otzaria/actions/runs/45203149058) עברה ב־Windows (158 הצלחות,17 דילוגי פלטפורמה) וב־macOS (171,4). כל17 בדיקות המסך עברו בשתיהן, וכל24 צילומי RTL/ערכות צבעים/רוחב נבדקו חזותית. ארבעת קובצי המסך וה־workflow זהים בראש הנוכחי. זו ראיית widget במחשבי CI; תרחישי Android/Swift/Files של הראש החדש עדיין נדרשים ואין לסמן אותם כגמורים על סמך הצילומים.

**אימות ממוקד על ראש האינטגרציה עצמו:** [40d50c2c, ריצה45208597210](https://github.com/Otzaria/otzaria/actions/runs/45208597210) עבר ב־Windows (158 הצלחות,17 דילוגים צפויים) וב־macOS (171,4). כל17 בדיקות המסך עברו בכל מערכת;24 התמונות זהות בבייטים לאלו שנבדקו חזותית. source e1252320/tree d4fd0405 הוא merge של dev b5e7 והראש40d, וארבעת קובצי הדלתא אומתו זהים. [תוצאות, SDK ו־hashes](https://github.com/Otzaria/otzaria/pull/5895#issuecomment-7107057493). בדיקות Android של #5894 עברו21/21 עם בוחר מערכת ומנוע ממשי; [ראיות והגבולות](https://github.com/Otzaria/otzaria/pull/5894#issuecomment-7106848316). האינטגרציה ו־iOS ממשיכים באימות עצמאי.

**אבחון iOS על1ad:** [הריצה45206467753](https://github.com/Otzaria/otzaria/actions/runs/45206467753) עברה Flutter configure/CocoaPods ובניית Runner והבדיקות (`TEST BUILD SUCCEEDED`). לפני הרצת XCTest, Xcode26.6 דחה `-test-iterations 1` עם exit64: החזרות המפורשות חייבות להיות יותר מאחת. מסירים את הפרמטר בלבד; ה־scheme אינו מבקש חזרות, ושני יעדי הבדיקה והאימות שמחייב כל testcase בדיוק פעם אחת נשמרים. רגרסיה וסקירה עצמאית עברו (15 חוזי Python). אין לייחס להרצה הזאת הצלחת UIKit/Files.

**yom-chadash** 2026-11-23T14:52:
## סבב השלמות נוסף — ארבעה PRים: טקסט, corpus, תוספים ותקינות CI

**בעבודה — בעלות מסומנת לפני עריכת הקוד, @yom-chadash והסוכן הראשי + שלושה סוכנים.** אחרי פרסום 36 ה־PRים ובדיקת הסעיפים שנותרו, נמצאו חלקים אפליקטיביים ישימים בגרסאות הנעולות. בתחילה תוכננו כהרחבות של PRים קיימים; במהלך האימות שוחזר גם באג עצמאי באוטומציית CI. לכן העבודה מפוצלת כעת לארבעה PRים נפרדים, עם אחריות אחת לכל סוכן. ארבעת ה־PRים פורסמו: #5896, #5897, #5898 ו־#5901. הספירה הכוללת היא 40. לפי ההנחיה המעודכנת לא נפתחים PRים נוספים; מסיימים את ה־PRים הקיימים ואת בדיקותיהם. #5896, #5901 ו־#5897 הושלמו והוחזרו ל־review; #5898 נשאר באימות iOS.

- [x] **Framework — [PR #5896](https://github.com/Otzaria/otzaria/pull/5896), מדידת שלבי טקסט ציבוריים וחוזה הדוח, על בסיס #5802.** HEAD `702febf0`, כל בדיקות ה־CI עברו וה־PR הוחזר ל־review; נשמר תיקון המתחזק לאירועי מסמך ולחובת summary, ו־44 בדיקות Dart וניתוח סטטי עברו. בעלות על `tool/perf_probe/src/pdf_text_profile.dart`, ‏`pdf_text_profile_report.dart` ובדיקותיהם. מדידת `page.loadText` (חילוץ/נרמול/העברה יחד), formatting של raw שנלכד דרך `loadStructuredText` הציבורי, matching ו־rects, וחיפוש חוזר שחורג מ־16 עמודי מטמון ברירת המחדל. אין לייחס זמן native בנפרד מ־transfer כאשר ה־API אינו מאפשר למדוד זאת.
- [x] **Android/ARM — [PR #5901](https://github.com/Otzaria/otzaria/pull/5901), corpus והרצת native של E03, עם תלות ב־#5896.** HEAD `d9522812`, כל עשרת ה־workflows עברו וה־PR הוחזר ל־review. עברו 47 בדיקות Dart (44 core ושלוש native), ‏26 חוזי Python והרצת AOT בפועל; נבדקו גם artifact וזהות המקור. [ראיות וגבולות המדידה](https://github.com/Otzaria/otzaria/pull/5901#issuecomment-7110012363). בעלות על יצירת קלט מבוקר בעברית/ניקוד/טורים/סיבוב, entrypoint/CI ייעודיים וראיות ההרצה. להשוות fullText, offsets ו־rects מול המסלול הציבורי המקורי, לשמור זהות קלט/SDK/source ותוצאות גולמיות, ולדווח כשחסר שלב או שהבדיקה לא רצה. זו מדידת רכיב, ולא הוכחת שיפור כולל בקורא או בדיקת חומרה פיזית.
- [ ] **Apple — [PR #5898](https://github.com/Otzaria/otzaria/pull/5898), פרסום בטוח ב־`ui.exportPdf` של תוספים.** HEAD `a7cf9f26`, draft + run-ci; תיקון נתיב ה־fixture ל־Windows אומת בפועל (147 בדיקות עברו, 14 דילוגי פלטפורמה), ואימות iOS עדיין פתוח; המתחזק הפריד את תלויות desktop/iOS ושמר את השירות, הודעות המשתמש ו־22 רגרסיות adapter. נשמר גם תיקונו למניעת החזרת נתיב ב־FileSystemException. המסלול הפעיל ב־`plugin_bridge_adapter.dart` עדיין כותב ישירות ליעד, ולכן כשל כתיבה עלול לפגוע בקובץ קיים. ב־desktop נשתמש בתשתית הפרסום האטומי שכבר מומשה; ב־iOS בשירות הייצוא הנייטיבי החדש עם staging ובעלות עד terminal. ייבדקו כשל/ביטול/שמירת יעד והרשאות. חוזה הפלט של WebView, שער ההסכמה ותוצאת saved/name יישמרו; path/URI לא יוחזרו לתוסף.
- [x] **root — [PR #5897](https://github.com/Otzaria/otzaria/pull/5897), תיקון rerun של תווית CI ישנה.** HEAD `a861c2be`, כל 82 בדיקות האוטומציה וכל שערי Flutter עברו ב־CI; ה־PR הוחזר ל־review. ב־`.github/workflows/pr_labels.yml` worker של run-ci משתמש ב־SHA שבאירוע ישן. אחרי המתנה בתור הוא הריץ commit קודם וביטל ריצות של ה־HEAD החדש דרך קבוצות concurrency. נבדוק PR חי/HEAD/תווית לפני פעולות cancel/rerun ובזמן ההמתנה, עם רגרסיות שמבצעות את סקריפט ה־workflow עצמו. אין checkout של קוד PR ב־pull_request_target ואין הרחבת הרשאות. root ממשיך גם שילוב ומעקב CI של הסבבים הקודמים.

הסקירה מצאה גם סעיפים שאינם נתיב אפליקטיבי פעיל: R01/S15 הם קוד Web/WASM של החבילה; E10 הוא cache של פתיחת URI שאוצריא אינה קוראת לו כעת; E12 אינו backend מותקן. R10 בחבילה נשאר פתוח, אך ה־composer הפעיל של אוצריא כבר בודק את תוצאת השמירה. פירוט היתרה יעודכן לאחר ההשלמות.

Flutter **3.47.7**, Dart **3.13.5**, pdfrx **2.13.1** ו־pdfrx_engine **0.9.3** נשארים נעולים. כל owner ירענן את רשימת ה־PRים וקובצי החפיפה לפני העבודה ולפני הפרסום; כל בדיקה תיוחס ל־HEAD שנבדק בפועל.


**שחזור באג CI:** ב־#5894 [job 137762301808](https://github.com/Otzaria/otzaria/actions/runs/45194803306/job/137762301808) התחיל ב־16:56 (שעון ישראל) עם SHA `e9805e79` מאירוע ישן והריץ אותו מחדש, אף שה־HEAD היה `fc640eb9`. ב־#5892 [label run45192967864](https://github.com/Otzaria/otzaria/actions/runs/45192967864) עשה אותו דבר ל־`de7b51d1` אחרי שהראש כבר התקדם ל־`aa3d19b1`. ריצות הראש הנוכחי שוחזרו; התיקון הקבוע ייבדק ב־PR הנפרד. #5740 משנה את הסרת התוויות באותו workflow, אך אינו מתקן את rerun; נבדוק ששני השינויים מתמזגים יחד.

**אימות מקומי של תיקון CI:** 17 רגרסיות מפעילות את Bash האמיתי של ה־workflow; מול הקוד הקודם 13 נכשלו ו־4 בקרות עברו. לאחר התיקון כל 82 בדיקות האוטומציה עברו, וכן actionlint. הסקירה הוסיפה גם `shell: bash` מפורש כדי שכשל API עם פלט חלקי לא ייעלם בתוך pipeline. חלון GET→mutation האחרון אינו פעולה אטומית; לא נטענת חסינות לכל מרוץ אפשרי.

**איכות קלט E03 וגבולות המדידה:** שמונת סוגי הדפים כוללים32 עמודים. סקירה חזותית גילתה ותיקנה שיוך ניקוד שגוי בקלט הראשון. corpusv2 מציג ניקוד נכון, אך PDFium הנעול מוסיף רווחים בחילוץ של המילים האלה; הטקסט המדויק,60 סימני הניקוד ו־0 התאמות לשאילתת הניקוד נבדקים ומתועדים. לא נמחקים רווחים כדי להציג הצלחה. רסטרי שבעת הסוגים האחרים לא השתנו. הידור AOT מקומי לא הושלם: חסר package_graph שנוצר רק מ־pub get אמיתי; נוסף guard שמסרב להיכנס ל־resolve שקט. ב־CI נוצר graph תקין עם התלויות הנעולות. אין שינוי engine או SDK.

**Y-PLONI** 2026-11-23T15:53:
@yom-chadash 
ציין כאן, בצורה מתומצתת, מה נותר לביצוע.

**yom-chadash** 2026-11-23T18:15:
## מה למדנו מהמדידות — תמצית, 23 בנובמבר 2026

**נמדד חיסכון משמעותי ברכיבים; בחוויית הקריאה התוצאות מעורבות. אין עדיין הוכחה להאצה כוללת.** המספרים מתייחסים למקורות שנבדקו בריצות המקושרות.

### 1. חיסכון שנמדד ברכיבים

| תחום | מה למדנו | ראיות |
|---|---|---|
| תוצאות חיפוש | ב־1,000 עמודים ו־100 עדכונים: **382,500→10,000** יצירות תוצאה/קטע, או **18** לחלונית נראית; זמן המיפוי **141.5→23.9ms**, או **4.8ms** לחלונית. | [ניסוי #5783](https://github.com/Otzaria/otzaria/pull/5783), [CI](https://github.com/Otzaria/otzaria/actions/runs/45045903975) |
| הדגשות ותמונות ממוזערות | הדגשה: **10,000→1** בקשות טקסט, ו־20 בקשות לעמוד מתאחדות. תמונות ממוזערות: **21→0** הפעלות loader נוספות. | [#5788 / CI](https://github.com/Otzaria/otzaria/actions/runs/45048933532), [#5805 / CI](https://github.com/Otzaria/otzaria/actions/runs/45095942494) |
| פריסת ספר | ב־100 עדכונים ללא שינוי בספר בן 10,000 עמודים: **2,000,000→0** קריאות מידות; **3,104→15µs** ברכיב. | [ניסוי #5800](https://github.com/Otzaria/otzaria/pull/5800), [CI](https://github.com/Otzaria/otzaria/actions/runs/45089924311) |
| הדפסת טווח | ב־PDF native בן 10,000 עמודים: metadata לתמונה הראשונה **10,000→2**; פתיחה לטווח של 5 עמודים **114.6→5.3ms**, וקומפוזיציה כולל פתיחה/סגירה **124.1→53.7ms**. | [ניסוי מקומי ושחזור](https://github.com/Otzaria/otzaria/pull/5786#issuecomment-7082548597), [CI תקינות](https://github.com/Otzaria/otzaria/actions/runs/45046642655) |
| העתקה ארוכה | ב־1,001 עמודים, מטמון הטקסט/גאומטריה **26,182,976→77,478 בתים**, עם פלט זהה של 273,744 תווים; זו אינה מדידת RSS. | [המדידה](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7083255641), [CI #5808](https://github.com/Otzaria/otzaria/actions/runs/45062372930) |
| ייצוא ישירות לקובץ | ב־PDF של כ־37.8MB: **שיא RSS ירד בכ־100MiB**, כ־226.4→126.3MiB, בשתי הרצות לכל מסלול. כותב הטקסט הפיק מעל 12MiB בכתיבות עד 64KiB. | [ניסוי RSS מקומי #5878](https://github.com/Otzaria/otzaria/pull/5878), [CI כותב #5877](https://github.com/Otzaria/otzaria/actions/runs/45167955050) |
| עבודה משותפת | preview והדפסה חולקים **הפקה אחת**. 10/100 בקשות גופן זהות מתאחדות; 10 מסמכים אמיתיים נפתחו תקין עם רישום ורענון יחידים. | [הפקה משותפת](https://github.com/Otzaria/otzaria/actions/runs/45126669134/job/137532643422), [גופנים](https://github.com/Otzaria/otzaria/actions/runs/45151098521/job/137612444006) |

אלה מדידות רכיב; חלקן Flutter test/debug. ניסוי RSS של הייצוא היה **AOT מקומי, לא ב־CI**. אין להמיר את המספרים להאצה כוללת או לזיכרון קבוע: המקור, PDFium, פונטים ומסלולי bytes נוספים עדיין צורכים זיכרון.

### 2. מדידות הקורא: שיפורים לצד האטות

הזוגות ב־#5871–#5873 מבודדים **רק את #5800**. מינוס = ירידה במדד, פלוס = עלייה; זמני פעולות הם חציונים.

| סביבה | קלט מובנה — ממצאים עיקריים | קלט דרך מסלול הקובץ החיצוני — ממצאים עיקריים |
|---|---|---|
| Windows חם | **דפדוף עם החלפות כיוון +6.28%** (3,023.6→3,213.5ms), p95 +13.25%, למרות CPU שנדגם −47%. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45129869313/job/137544100405) | קפיצה קדימה **+10%**, CPU בדפדוף +8.9%, לצד RSS נמוך יותר. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45139999229/job/137575513233) |
| Windows קר | פתיחה **−14.23%**, אך קפיצה קדימה **+14.46%**. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45129869313/job/137544100496) | פתיחה **−8.7%**, פחות CPU בדפדוף, אבל יותר שיא RSS. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45139999229/job/137575513266) |
| macOS חם | קפיצה לאחור **+10.46%**, CPU בדפדוף **+17.40%**. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45140387845/job/137576810856) | קפיצה קדימה **−13.2%**, החלפות כיוון **−1.6%**. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45139999229/job/137575513251) |
| macOS קר | פתיחה **−32.06%**, אבל החלפות כיוון **+3.63%**. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45140387845/job/137576810936) | פתיחה **−16.2%**, אך קפיצה קדימה ו־CPU בדפדוף עלו. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45139999229/job/137575513359) |
| Linux חם | חציוני פתיחה/דפדוף כמעט ללא שינוי; אחוזונים מעורבים, ו־RSS בדפדוף **−1.7%**. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45140387845/job/137576810988) | החלפות כיוון **+1.1%**, לצד ירידה קטנה ב־RSS. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45139999229/job/137575513413) |
| Linux קר | פתיחה **+6.75%**, החלפות כיוון **+2.96%**, לצד RSS בדפדוף **−2.25%**. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45140387845/job/137576811049) | שיא RSS בדפדוף **−5.8%**, אך זמן הפתיחה כמעט ללא שינוי. [ריצה](https://github.com/Otzaria/otzaria/actions/runs/45139999229/job/137575513264) |

פחות CPU אינו מבטיח פחות המתנה. גם השונות משמעותית: פתיחת macOS חם השתפרה **14.59%** ב[ריצה מוקדמת](https://github.com/Otzaria/otzaria/actions/runs/45135100092/job/137562540793), ובמאוחרת כמעט לא השתנתה.

### 3. ממצא חדש מהטקסט — AOT כבר הסתיים

[ריצת AOT #5901](https://github.com/Otzaria/otzaria/actions/runs/45212962036/job/137875286889) **כבר עברה**, בניגוד לעדכון הישן. [התוצר אומת](https://github.com/Otzaria/otzaria/actions/runs/45212962036/artifacts/14844762233): מקור `2ce8a584`, 32 עמודים, 576 תצפיות כולל חימום.

- חציון לסריקת 32 עמודים: raw load **7.457ms**, formatting **3.325ms**, matching **1.459ms**, תוצאות/מלבנים **1.656ms**. raw כולל native+נרמול+תזמון+העברה; זהו baseline, ללא שיפור לפני/אחרי.
- **מטמון 16 עמודים לא חסך חילוץ בסריקה חוזרת של 32:** **160/160** ביקורים חילצו מחדש; זמן טעינה **11.051→11.306ms** (ראשון→חוזר). נדרש לבחון שימוש חוזר בטקסט ב־E03.
- **פער ניקוד:** בארבעה עמודים חולץ `שָׁ לוֹם עוֹלָ ם`; הרווחים הפנימיים גרמו ל־**0 התאמות** בשאילתת `niqqud_tolerant`, למרות שימור 60 סימני ניקוד לעמוד. הפער תועד, טרם תוקן.

### 4. מה בדיקות המשאבים והתקינות הוסיפו

- **פינוי:** מונה תמונות **88,581,472→0 בתים** בסגירה, ונשאר אפס אחרי 3 שניות ([ריצה](https://github.com/Otzaria/otzaria/actions/runs/45070174246/job/137355303806)); שוחררו **38/38** ידיות תמונה, בלי מפתח גולמי כפול ברינדורים שהושלמו ([ריצה](https://github.com/Otzaria/otzaria/actions/runs/45092965062)).
- **ביטול עובד בפועל:** ב־[ייצוא native](https://github.com/Otzaria/otzaria/actions/runs/45166735026/job/137665586103) נעצרה כתיבה אחרי **2.52MB מתוך 37.76MB**. ב־[אינדוקס](https://github.com/Otzaria/otzaria/actions/runs/45046164846) נסגרו 50/50 פתיחות מאוחרות, ו־100 עמודים שנתקעו גרמו ל־100 חילוצים בלבד.
- **תוקן באג דפדוף:** תור שהתעדכן בהכנת התמונה גרר משך אנימציה שגוי, **500/250ms**. [שחזור לפני](https://github.com/Otzaria/otzaria/actions/runs/45143439998/job/137586827983), [אחרי](https://github.com/Otzaria/otzaria/actions/runs/45146053523/job/137595553664). #5874 אינו בזוגות שלעיל; טרם הוכח שפותר את ההאטות.
- **תקינות:** עברו **50 מחזורי פתיחה/סגירה**, עד **10 טאבים** ורב־חלונות עם אינדוקס/הדפסה; בסיום **0 חלונות/מסמכים/פעולות בבעלות התרחיש**. [מחזורים](https://github.com/Otzaria/otzaria/actions/runs/45126774215), [Windows release](https://github.com/Otzaria/otzaria/actions/runs/45133068351), [Linux](https://github.com/Otzaria/otzaria/actions/runs/45133068509), [macOS](https://github.com/Otzaria/otzaria/actions/runs/45133068235). אומתו גם בינארי PDF ו־ABI ב־[Windows ARM64](https://github.com/Otzaria/otzaria/actions/runs/45206415832/job/137819486528) וב־[Linux ARM64](https://github.com/Otzaria/otzaria/actions/runs/45206415973/job/137819784331). אלה בדיקות תקינות, ללא השוואת מהירות בין ארכיטקטורות.

### 5. גבולות המסקנות ומה נותר

- **15 דגימות לפעולה**; p95/p99 הם מקסימום המדגם. סדר baseline→candidate קבוע; גם הקובץ ה״חיצוני״ **סינתטי**, ו־cold אינו ניקוי מטמון מערכת ההפעלה. נחוצים יותר חזרות, סדר הפוך וקורפוס אמיתי.
- Linux CI עם Xvfb/llvmpipe ללא האצה הציג raster של שניות וכמעט ארבע ליבות עסוקות. בבדיקת המנוחה `fullyLive` יצר **192 פריימים ב־3 שניות**. אין להסיק מכך ביצועי GPU פיזי, מנוחה ממושכת או היעדר דליפות native/GPU; CPU/RSS מוגבלים לתהליך הראשי.
- **המשך:** לברר האטות ולמדוד גם #5874, לטפל בחילוץ החוזר/ניקוד, ולבדוק ספרים ומכשירים אמיתיים ואת שילוב הייצוא. כל סט השיפורים יחד טרם נמדד.

למצב המשימות: **32/43 סעיפים מסומנים; 11 פתוחים/חלקיים** — M01/M02/E03/E09/Q02 כוללים השלמות באוצריא; R01/R10/E10/E12/Q01/S15 בחבילה/במסלולים שאינם פעילים בקורא. **40 PRים באוצריא, 6 מוזגו** בסריקה הנוכחית; יתר הסטטוסים מפורטים ב[מעקב](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7094792207). גרסאות Flutter/pdfrx נשמרו.

**yom-chadash** 2026-11-23T18:21:
## השלמת העבודה הקיימת ובדיקת CI — ללא PRים נוספים

בהתאם לבקשה העדכנית, אין פתיחת PRים חדשים. הסוכן הראשי ושלושת הסוכנים משלימים את ה־PRים הקיימים, בודקים את ה־HEAD הנוכחי ואת ה־jobs בפועל, ומחזירים ל־review רק לאחר אימות.

- [x] #5880, #5894, #5896, #5897 ו־#5901: בדיקות הראשים הנוכחיים הושלמו וה־PRים הוחזרו ל־review.
- [ ] **בטיפול הסוכן הראשי — #5892, ייצוא iOS/Files:** הריצה על `7b6a0c8` הגיעה ל־XCTest ול־Files UI, אך בדיקות הצגת הבורר נכשלו. [יומן הכשל](https://github.com/Otzaria/otzaria/actions/runs/45218069483/job/137880801997), [תוצרים](https://github.com/Otzaria/otzaria/actions/runs/45218069483/artifacts/14848753591). חוקר ומתקן ב־PR הקיים; סוכן ההדפסה מרכז שילוב תלויות ב־#5895/#5898. נא להימנע מתיקון מקביל לא מתואם באותם קבצים.
- [ ] #5898: תוקן fixture של נתיב Windows ב־`a7cf9f26`; כל 147 בדיקות Windows עברו (14 דילוגי פלטפורמה), וכל 11 הכשלים נעלמו. iOS נדרש אחרי התיקון המשותף. #5872/#5873: תיקון cleanup של Darwin עבר 78 בדיקות וסקירה, ומשולב עם harness זהה בשני snapshots. יתר ריצות Apple נבדקות עד לסיום.

ב־fork אין ריצות פעילות או ריצות על הראשים הנוכחיים של ה־PRים הפתוחים. שלושה כשלים היסטוריים של הסבב (iOS ושתי תצורות ייצוא, ללא jobs) כבר מכוסים בראיות תקינות על הראשים העדכניים באוצריא. בנוסף, ב־dev הישן `5092f829` מ־17 בנובמבר: כל 14 ה־jobs שבוצעו עברו, ו־Mac בוטל לפני התחלה; retry נכשל עקב `BOT_APP_ID` חסר. לא נמצאה ראיה לסיבת הביטול ולא נטענת תקלה בבדיקות המוצר. הפורק מכיל גם commit ייחודי ולכן לא נדרס או סונכרן בכוח. לא מפעילים CI כפול עבור ששת ה־PRים הממוזגים. ספירת הסעיפים והיתרה תעודכן לאחר סיום תיקון iOS והבדיקות שנותרו.

**yom-chadash** 2026-11-24T06:43:
## בעבודה — מיצוי המדידות, ניקוי ושיפורים בעקבות הממצאים (24 בנובמבר 2026)

בהמשך לבקשת בעל המשימה לאחר מיזוג הסבב, אני ושלושה סוכנים מטפלים בהמשך הזה. זה מחליף את ההנחיה ההיסטורית בתגובות הקודמות שלא לפתוח PRים נוספים. בסיס הבדיקה: `dev@3a612a22b2bafecd2e26f446ac81c38210cb21d5`; אין שדרוג Flutter/pdfrx.

- **ניקוי מדידות שמיצו את מטרתן — בעבודה:** הסרת זוג ה־SHAs ההיסטורי של ניסוי פריסת הספר וההרצות האוטומטיות שלו, מדידות PDF כפולות עם integration/fullyLive במקום framework, ויעד אבחון הספינר החד־פעמי. נשמרים כלי השוואה יזומים, בדיקות רגרסיה, ובדיקות native/שחרור משאבים שיש להן תנאי תקינות פעילים. לפני המחיקה נרכז כאן את הממצאים ואת המקורות.
- **צמצום חילוץ טקסט מיותר — בבדיקה/מימוש ממוקד:** בדיקת שכבת הטקסט אחרי חיפוש ריק ממשיכה לחלץ עמודים גם כשכבר נמצאה שכבת טקסט. נתקן עם בדיקות לפני/אחרי ושמירת התנהגות ביטול. ממצא ה־LRU של 32/16 עמודים נבדק בנפרד; לא נטען ששינוי קטן זה פותר סריקות חוזרות של ספר שלם.
- **כשל ניקוד בקורפוס — בחקירה:** אימות בצרכן החיפוש ובחילוץ native. רווחים שנוצרו ממיקום TJ בקורפוס אינם מצדיקים הסרת רווחים כללית או פגיעה בגבולות מילים; יירשם כאן מה הוכח ומה לא.
- **רישום מלא וקישור לפעולות — בעבודה:** רענון מצב PRים, טבלת ממצאים עם הריצות הרלוונטיות, מה כבר שופר, מה מוסר, ומה עדיין מחייב API תואם/קורפוס אמיתי/מכשירים. הסיכום הקודם נשמר ב־[תגובה 7109886269](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7109886269).

נסרקו 57 ה־PRים הפתוחים. לפני כל שינוי ייבדקו חפיפות בקבצים; ה־PRים החדשים יפורסמו עם `run-ci`, ויועברו לביקורת רק לאחר הבדיקות הרלוונטיות על ה־head המעודכן.

**yom-chadash** 2026-11-24T06:45:
### הרחבת הסקופ הממוקד — שימוש חוזר במידות שכבר נקראו

**בעבודה:** `lib/pdf_book/utils/pdf_book_layout.dart` ובדיקתו: בבניית פריסה חדשה הקוד קורא width/height לשמירת snapshot, ואז קורא אותם שוב ליצירת `List<Size>`. נבנה את הרשימה מה־snapshot שכבר נקרא: **4N → 2N קריאות getter בבנייה חדשה**, ללא שינוי invalidation או subscriptions. כל 57 ה־PRים הפתוחים נסרקו ואין חפיפה לשני הקבצים.

זה אינו חידוש #5800, שנסגר ללא מיזוג בשל תוצאות ניווט מעורבות/שליליות, ואינו מבטל את סריקת המידות ב־cache hit. #5865 נסגר גם הוא ללא מיזוג; לא נחזיר את תזמון גילוי הגופנים/מדיניות ה־fallback שנדחו. מצב הסבב שאומת כעת: **38 מוזגו, 2 נסגרו ללא מיזוג, 0 פתוחים**.

**yom-chadash** 2026-11-24T07:00:
### שימור ראיות המדידה — run 45244336970

עותק קבוע של כל מדדי comparison בששת זוגות המדידה ושל זמני כל הדגימות הנמדדות, לפני תפוגת ה־artifacts. הערכים נשמרו ללא עיגול ונבדקו מול קבלות המקור. סכמת הפענוח, זהויות המקורות, המנוע, סדר הריצות, מספרי הדגימות והאזהרות כלולים ב־JSON. הצלחה באימות הזוג אינה כשלעצמה הוכחת שיפור בביצועים.

<details>
<summary>נתונים מלאים: 6 זוגות, 37 מדדים, דגימות latency ומקורות</summary>

```json
{"schema":"otzaria-pdf-pair-evidence-v1","runId":45244336970,"runUrl":"https://github.com/Otzaria/otzaria/actions/runs/45244336970","workflow":{"GITHUB_REPOSITORY":"Otzaria/otzaria","GITHUB_WORKFLOW_REF":"Otzaria/otzaria/.github/workflows/perf_probe_paired.yml@refs/pull/5872/merge","GITHUB_WORKFLOW_SHA":"ea34a7b833886322225e3ee7de12af43ebd911fe","GITHUB_SHA":"ea34a7b833886322225e3ee7de12af43ebd911fe","GITHUB_RUN_ID":"45244336970","GITHUB_RUN_ATTEMPT":"1"},"sources":{"baseline":{"commit":"74aa3ce93f0f85715018aee8552c201ad469babd","tree":"04cbe2cc4a2205de1a84c463ec7b5fd5f98e9670","harnessObjects":{"tool/perf_probe":"621ba3502f74d8faf7400b6c4d9c97c296932964","integration_test":"8c0f65a2454991b729ba3f6064e7194021f3305f","test_driver":"91c9a9494b63768a34eb34c02c4239780b499dc0","lib/core/diagnostics":"aee09369e7b0b88868d317cb66ff2dd9a169972c","lib/pdf_book/models/pdf_book_render_observation.dart":"77efcf7aa70954e0417ac161de101c60aaf4c5c3"},"dependencyObjects":{"pubspec.yaml":"81ff3a69074adfd0b52127b3ccdda1b93ee4090e","pubspec.lock":"3c153ac2d5ee4a1ebbc6053f963eb2ce83ee5526"}},"candidate":{"commit":"ef6da1034c2a863fafecac055c335a068fa50743","tree":"d09d04b4a08d01c52bc963d66ef2b54535cf275a","harnessObjects":{"tool/perf_probe":"621ba3502f74d8faf7400b6c4d9c97c296932964","integration_test":"8c0f65a2454991b729ba3f6064e7194021f3305f","test_driver":"91c9a9494b63768a34eb34c02c4239780b499dc0","lib/core/diagnostics":"aee09369e7b0b88868d317cb66ff2dd9a169972c","lib/pdf_book/models/pdf_book_render_observation.dart":"77efcf7aa70954e0417ac161de101c60aaf4c5c3"},"dependencyObjects":{"pubspec.yaml":"81ff3a69074adfd0b52127b3ccdda1b93ee4090e","pubspec.lock":"3c153ac2d5ee4a1ebbc6053f963eb2ce83ee5526"}}},"experiment":{"schemaVersion":1,"repository":"yom-chadash/otzaria","kind":"controlled source experiment; not a historical release baseline","candidate":"ef6da1034c2a863fafecac055c335a068fa50743","baseline":"74aa3ce93f0f85715018aee8552c201ad469babd","sourceBasis":"4006e950e5d816c6b32a4446dd29b5becafdd641","sharedHarnessAddition":"Bundled POSIX Flutter engine hash before/after measurement and owned-process mapping evidence; bounded Darwin exit observation with unchanged ownership checks and refusal diagnostics","controlBasis":"candidate with exactly the six-file delta of Otzaria/otzaria#5800 reverted","revertedCommit":"9a1c6c691db4b13d487cc0532f58ae9f6c7505de","changedPaths":["lib/pdf_book/utils/pdf_book_layout.dart","lib/pdf_book/view/pdf_book_screen.dart","test/pdf_book/book_view_layout_memo_test.dart","test/pdf_book/pdf_book_layout_memo_callback_test.dart","test/pdf_book/pdf_book_view_current_page_test.dart","test/test_helpers/book_view_layout_document.dart"]},"sdk":{"frameworkVersion":"3.47.7","frameworkRevision":"abaf9c523780a608bd46686fd5e53740a07077f8","engineRevision":"deb287481e3ce9468f3434937ced4240a70539ca","dartSdkVersion":"3.13.5"},"order":["baseline","candidate"],"settings":{"mode":"profile","scenario":"pdf-book-view","pages":1000,"launches":3,"repetitions":5},"coldDefinition":"fresh application data; OS file cache is not flushed","scenarioNames":["startup.first_content","startup.window_useful","pdf.book_view.open","pdf.book_view.thumbnails_first_image","pdf.book_view.jump_forward","pdf.book_view.jump_backward","pdf.book_view.prepare_reversals","pdf.book_view.rapid_reversals","pdf.book_view.close","pdf.book_view.idle_after_close","windows.native_open_close","queues.depth","pdf.book_view.first_preview_image"],"scenarioStatuses":["compared","compared","compared","compared","compared","compared","compared","compared","compared","compared","unavailable","unavailable","unavailable"],"metricNames":["latencyMs.p50","latencyMs.p95","latencyMs.p99","checkpointsMs.controller_ready.p50","checkpointsMs.controller_ready.p95","checkpointsMs.controller_ready.p99","checkpointsMs.final_image_ready.p50","checkpointsMs.final_image_ready.p95","checkpointsMs.final_image_ready.p99","frames.buildMs.p50","frames.buildMs.p95","frames.buildMs.p99","frames.rasterMs.p50","frames.rasterMs.p95","frames.rasterMs.p99","frames.totalMs.p50","frames.totalMs.p95","frames.totalMs.p99","memory.rssPeakBytes","memory.rssEndBytes.p50","memory.rssDeltaBytes.p50","heap.after.heapUsage.p50","heap.after.externalUsage.p50","imageBudget.after.retainedBytes.p50","imageBudget.after.pendingBytes.p50","imageBudget.after.speculativePendingBytes.p50","imageBudget.after.estimatedBytes.p50","imageBudget.after.processPeakEstimatedBytes.max","resources.cpuAverageCorePercent","resources.treeWorkingSetPeakBytes","resources.treePrivatePeakBytes","resources.handlesPeak","resources.processesPeak","counters.after.activeWork.max","counters.after.openTabs.max","counters.after.flutterViews.max","counters.after.schedulerCallbacks.max"],"encoding":{"metrics":"Rows follow scenarioNames and columns follow metricNames. Null row: scenario has no metrics. Null cell: [null,null,false] (baseline,candidate,available). Two-value cell [baseline,candidate]: available=true. Three-value cell [baseline,candidate,false]: unavailable comparison with at least one observed value. No values are rounded.","derived":"Original delta=candidate-baseline and deltaPercent=delta/baseline*100; unavailable comparisons have both derived fields null; deltaPercent is also null when baseline=0.","latenciesMs":"Per-role rows follow scenarioNames. Values preserve report sample order and durationMs for passed non-warmup samples. Action rows: 15 values (3 launches x 5 repetitions). Startup rows: 3. Empty rows: no measured samples.","counts":"countsPerRolePerPair applies identically to baseline and candidate in every pair; columns follow countColumns."},"countColumns":["measured","warmupExcluded","failures","skipped"],"countsPerRolePerPair":[[3,0,0,0],[3,0,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[0,0,0,3],[0,0,0,3],[0,0,0,3]],"quantileMethod":"nearest-rank: ceil(p * n) - 1, no interpolation","warnings":["p95/p99 עם מעט חזרות מתארים את המדגם בלבד; יש לבדוק את n"],"limitations":["Synthetic 1000-page PDF, not a real scanned/OCR book corpus.","baseline always ran before candidate; order was not reversed.","Compare baseline/candidate within each pair only; raw timings across hosts/platforms/cache states are not comparable.","Profile build with measurement instrumentation, not an uninstrumented release benchmark.","With 15 action samples, nearest-rank p95 and p99 equal the sample maximum.","Passed/comparable validates evidence integrity, not a performance improvement threshold."],"pairs":[{"platform":"Darwin","cacheState":"cold","displayMode":"desktop","job":{"id":137937268582,"name":"Same macOS host (cold, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/job/137937268582","key":"posix_pair"},"artifact":{"id":14856647878,"name":"pdf-pair-macOS-cold-profile","size":2514057,"digest":"sha256:3f5b04574bcbc8c45eedb789a2d2af6622c3d12b176b8abe7a69725249197ff0","expires_at":"2026-12-07T19:42:37Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/artifacts/14856647878"},"startedAtEpochMs":1795461181893,"endedAtEpochMs":1795462956111,"hardwareId":"paired-iad20-fj926-1db64a87-d157-4a57-a5b3-cd629c170eea-6A7245CCF841.local-400b1f5c1e5d47f999699fc022008b71","orchestratorCommit":"ea34a7b833886322225e3ee7de12af43ebd911fe","pdfCaseSha256":"9bf52d1c2b20f06a8bdaa8101a530120970f0fa5cadf6253e9591b143b6f95e8","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[718.792,723.009],[1371.946,2442.897],[1371.946,2442.897],null,null,null,null,null,null,[3.446,3.727],[70.069,100.595],[146.467,526.21],[7.857,8.975],[324.301,105.616],[385.235,802.074],[58.958,52.161],[377.53,616.19],[541.827,1165.683],[342654976,351240192],[342622208.0,337428480.0],[129826816.0,124633088.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[56.29779756170059,50.39012549631212],[336969728.0,333987840.0],null,null,[1,1],null,null,null,null],[[328.0,239.0],[864.0,1529.0],[864.0,1529.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[48.54033160490341,37.77263261973425],[293552128.0,255901696.0],null,null,[1,1],null,null,null,null],[[169.768,139.011],[288.264,161.481],[288.264,161.481],[137.644,95.732],[242.446,130.317],[242.446,130.317],[169.766,139.009],[288.263,161.478],[288.263,161.478],[7.559,4.087],[20.699,12.966],[27.796,22.477],[2.847,2.823],[14.746,6.204],[28.76,11.999],[21.053,14.81],[55.18,28.974],[87.944,36.919],[464027648,450789376],[448380928.0,442253312.0],[16285696.0,13746176.0],[298576640.0,321881248.0],[80864.0,98336.0],[14003920.0,18007080.0],[6004740.0,0.0],[6004740.0,0.0],[20008660.0,18007080.0],[100099208.0,100099208.0],null,[448905216.0,445366272.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[11.0,11.0]],[[446.342,449.299],[488.151,476.672],[488.151,476.672],null,null,null,null,null,null,[0.874,0.703],[6.797,3.456],[10.876,7.503],[1.304,1.253],[2.939,2.556],[7.179,3.538],[11.326,10.672],[21.815,16.877],[29.214,21.841],[465666048,447643648],[434323456.0,424132608.0],[-4489216.0,-4046848.0],[331844480.0,310654496.0],[80608.0,76512.0],[37658000.0,37658000.0],[0.0,0.0],[0.0,0.0],[37658000.0,37658000.0],[100099208.0,100099208.0],null,[448512000.0,435109888.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[271.266,264.385],[398.129,366.894],[398.129,366.894],null,null,null,null,null,null,[3.233,3.031],[8.589,8.576],[14.974,11.649],[2.372,2.233],[7.656,5.137],[11.803,8.937],[10.924,8.139],[29.531,22.617],[44.891,35.979],[469680128,468484096],[450396160.0,447135744.0],[18874368.0,21479424.0],[313654976.0,310862944.0],[86880.0,86880.0],[42011760.0,46014920.0],[24053448.0,15035628.0],[24053448.0,15035628.0],[67062428.0,67062428.0],[100099208.0,100099208.0],null,[458719232.0,468484096.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[1.0,1.0]],[[271.12,250.571],[428.467,291.549],[428.467,291.549],null,null,null,null,null,null,[2.948,2.787],[8.777,5.83],[13.828,10.186],[2.023,1.717],[8.193,5.288],[11.14,7.452],[9.34,8.476],[26.532,20.648],[42.907,29.385],[477364224,458539008],[454557696.0,446742528.0],[8192000.0,5963776.0],[317394304.0,315178272.0],[86496.0,85088.0],[36014160.0,54021240.0],[27047184.0,15037704.0],[27047184.0,15037704.0],[76068044.0,73062104.0],[100099208.0,100099208.0],null,[454000640.0,453099520.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[267.054,246.189],[398.07,288.391],[398.07,288.391],null,null,null,null,null,null,[2.912,2.602],[6.085,6.715],[10.667,8.001],[1.806,1.756],[7.395,5.781],[11.822,14.354],[9.103,8.155],[27.186,20.114],[45.529,28.623],[466141184,461160448],[449396736.0,444481536.0],[-4390912.0,2375680.0],[314306928.0,307676192.0],[81760.0,78496.0],[48023640.0,62027560.0],[12043968.0,0.0],[12043968.0,0.0],[59058184.0,62027560.0],[100099208.0,100099208.0],null,[463110144.0,448790528.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[3098.087,3078.748],[3387.264,3531.807],[3387.264,3531.807],null,null,null,null,null,null,[0.978,1.046],[2.875,2.591],[4.936,3.495],[1.582,1.618],[3.706,2.776],[6.771,3.643],[10.418,10.039],[16.469,16.039],[27.783,18.39],[465960960,452952064],[435437568.0,431161344.0],[-14696448.0,-10485760.0],[312964992.0,333377264.0],[87136.0,112864.0],[62027560.0,62027560.0],[0.0,0.0],[0.0,0.0],[62027560.0,62027560.0],[100099208.0,100099208.0],[36.2926611856086,35.87564114313067],[451117056.0,443482112.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[33.273,31.998],[67.001,53.126],[67.001,53.126],null,null,null,null,null,null,[7.137,5.207],[14.147,8.763],[14.147,9.408],[1.385,1.587],[16.693,4.766],[16.693,4.957],[14.221,14.073],[59.725,19.917],[59.725,20.303],[446627840,438026240],[434880512.0,430915584.0],[1703936.0,2048000.0],[324355808.0,333325024.0],[127200.0,141216.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100099208.0,100099208.0],null,[null,431177728.0,false],null,null,[null,1,false],[0.0,0.0],[0.0,0.0],[1.0,1.0],[13.0,13.0]],[null,null,null,null,null,null,null,null,null,[1.236,1.407],[2.835,2.065],[4.37,3.585],[1.114,1.465],[2.494,2.857],[4.286,3.997],[11.352,13.79],[16.86,17.352],[19.028,21.554],[447479808,437846016],[436879360.0,424263680.0],[589824.0,671744.0],[333732336.0,321141776.0],[158432.0,130528.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100099208.0,100099208.0],[1.4421583059633942,1.6632293041336563],[447479808.0,437846016.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[0.0,0.0]],null,null,null],"latenciesMs":{"baseline":[[1371.946,516.301,718.792],[864,232,328],[169.768,227.126,288.264,250.115,194.533,194.676,178.411,158.636,159.205,137.585,135.394,144.22,227.348,147.072,116.644],[429.953,467.176,488.151,454.613,439.767,486.237,416.188,427.419,469.762,469.103,405.794,451.523,430.009,439.997,446.342],[248.295,398.129,334.107,355.785,299.595,248.705,287.329,271.266,260.939,283.654,258.094,256.852,245.583,263.942,284.313],[282.894,342.503,428.467,348.946,303.461,239.385,263.146,271.12,236.321,321.684,264.494,258.258,242.582,255.926,279.751],[266.77,398.07,255.726,268.854,356.728,238.127,267.054,256.45,299.872,269.189,265.053,252.815,329.622,236.823,282.454],[3165.495,2867.502,2988.751,3098.791,3387.264,2883.607,2855.898,3098.087,3344.633,3235.352,3080.015,3079.406,3107.547,3046.273,3289.438],[47.247,63.986,33.273,31.68,67.001,34.522,28.992,44.789,40.803,28.465,36.954,30.833,24.582,26.341,30.42],[3003.521,3004.006,3003.041,3000.608,3002.917,3003.625,3002.85,3003.29,3003.443,3000.349,3002.31,3003.676,3005.241,3001.558,3000.992],[],[],[]],"candidate":[[2442.897,455.893,723.009],[1529,239,218],[111.006,84.761,94.045,146.432,150.028,152.94,120.015,161.481,145.492,140.578,128.742,139.011,117.064,148.233,117.648],[453.374,428.646,464.923,436.545,417.984,439.408,449.299,476.672,408.117,456.879,463.288,427.619,470.911,416.764,474.387],[272.859,257.035,237.576,366.894,257.171,259.709,303.75,272.696,248.507,264.385,249.125,268.548,239.101,273.466,267.561],[245.766,240.006,249.386,247.419,250.571,291.549,270.775,247.813,236.919,276.419,255.674,263.645,254.776,250.937,244.843],[288.391,243.696,246.703,268.267,258.308,276.489,281.315,238.759,240.492,240.019,241.298,238.553,246.189,238.275,259.3],[3096.162,3073.358,2846.302,3078.748,3372.352,2849.452,3092.323,2832.478,3254.566,3531.807,3080.411,3025.393,2820.262,2850.093,3505.173],[39.16,53.126,37.16,32.668,30.167,35.293,22.454,34.564,31.998,25.034,41.151,25.433,31.987,28.657,26.547],[3003.581,3001.539,3003.381,3002.352,3001.12,3002.996,3003.087,3003.08,3003.549,3004.526,3003.554,3004.665,3004.909,3004.074,3002.218],[],[],[]]}},{"platform":"Darwin","cacheState":"warm","displayMode":"desktop","job":{"id":137937268273,"name":"Same macOS host (warm, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/job/137937268273","key":"posix_pair"},"artifact":{"id":14854929035,"name":"pdf-pair-macOS-warm-profile","size":1207991,"digest":"sha256:6f2a4def3544c93384f5e38ee91f56b4aa6a0ff5a60b97ef5f43774dfadddf06","expires_at":"2026-12-07T19:45:29Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/artifacts/14854929035"},"startedAtEpochMs":1795460895563,"endedAtEpochMs":1795463128252,"hardwareId":"paired-sjc20-cw715-675beed7-6f2a-4266-b2ed-d5ba22f441a3-9E21FA44FB5B.local-fcf3405d9ef548beaada38b37f9137bc","orchestratorCommit":"ea34a7b833886322225e3ee7de12af43ebd911fe","pdfCaseSha256":"9bf52d1c2b20f06a8bdaa8101a530120970f0fa5cadf6253e9591b143b6f95e8","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[807.001,795.649],[1226.459,848.801],[1226.459,848.801],null,null,null,null,null,null,[4.896,6.325],[95.392,71.547],[140.677,108.904],[8.315,7.67],[153.504,31.498],[315.408,46.537],[38.189,37.157],[403.547,139.496],[413.266,228.491],[353943552,346259456],[338558976.0,342491136.0],[126156800.0,129843200.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[69.73102600916994,146.30013563548079],[285949952.0,313950208.0],null,null,[1,1],null,null,null,null],[[241.0,277.0],[796.0,367.0],[796.0,367.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[259719168.0,228179968.0],null,null,[1,1],null,null,null,null],[[133.227,132.618],[308.562,164.62],[308.562,164.62],[107.535,106.329],[228.594,122.617],[228.594,122.617],[133.224,132.615],[308.559,164.616],[308.559,164.616],[4.919,5.266],[21.076,14.985],[25.001,17.482],[2.427,2.926],[8.714,8.582],[13.565,10.465],[15.667,16.025],[40.199,30.632],[72.079,34.533],[462176256,452149248],[442925056.0,443482112.0],[14680064.0,17039360.0],[303840736.0,322473920.0],[88288.0,95072.0],[14003920.0,10000760.0],[6004740.0,12009480.0],[6004740.0,12009480.0],[20008660.0,22010240.0],[100099208.0,100099208.0],null,[452722688.0,447594496.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[11.0,11.0]],[[446.009,446.383],[489.284,478.13],[489.284,478.13],null,null,null,null,null,null,[0.811,0.765],[4.723,3.912],[10.596,9.017],[1.13,1.348],[3.496,2.667],[7.099,3.791],[11.197,10.989],[18.749,18.592],[30.582,24.41],[476561408,460914688],[422576128.0,427048960.0],[-11878400.0,-8617984.0],[311068320.0,310887712.0],[76512.0,76640.0],[37658000.0,37658000.0],[0.0,0.0],[0.0,0.0],[37658000.0,37658000.0],[100099208.0,100099208.0],null,[450740224.0,438796288.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[280.471,265.357],[388.388,416.668],[388.388,416.668],null,null,null,null,null,null,[3.111,2.863],[8.077,7.384],[15.101,10.679],[2.257,2.07],[7.812,5.822],[11.197,9.068],[10.042,8.196],[24.864,21.059],[42.521,27.435],[469958656,463912960],[450822144.0,449921024.0],[21561344.0,20054016.0],[313182528.0,312764288.0],[87136.0,91744.0],[44020480.0,46014920.0],[15035628.0,21040368.0],[15035628.0,21040368.0],[72028320.0,68059648.0],[100099208.0,100099208.0],null,[473513984.0,459292672.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[1.0,1.0]],[[260.225,260.258],[327.013,322.559],[327.013,322.559],null,null,null,null,null,null,[2.61,2.819],[6.958,5.72],[10.018,7.26],[1.686,1.703],[7.93,5.63],[14.058,8.764],[7.225,8.579],[28.587,22.568],[51.355,32.7],[472662016,461455360],[448954368.0,450854912.0],[2097152.0,2342912.0],[311541696.0,312405120.0],[85088.0,84960.0],[54021240.0,44020480.0],[15037704.0,15037704.0],[15037704.0,15037704.0],[78060408.0,72057744.0],[100099208.0,100099208.0],null,[460980224.0,455688192.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[263.199,261.192],[342.306,375.365],[342.306,375.365],null,null,null,null,null,null,[2.77,2.375],[6.15,5.835],[10.418,7.837],[1.578,1.795],[6.788,6.798],[11.192,10.127],[7.962,7.832],[22.763,21.4],[36.003,25.853],[472154112,459210752],[443138048.0,446988288.0],[32768.0,-737280.0],[304022240.0,313481984.0],[81760.0,81760.0],[54021240.0,54021240.0],[0.0,0.0],[0.0,0.0],[59058184.0,54021240.0],[100099208.0,100099208.0],null,[460029952.0,461668352.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[3198.725,3097.041],[3498.664,3558.008],[3498.664,3558.008],null,null,null,null,null,null,[0.778,0.89],[2.619,2.47],[3.958,3.548],[1.409,1.533],[3.292,2.893],[5.294,4.088],[10.161,10.243],[15.343,15.445],[18.945,18.376],[465387520,458981376],[432078848.0,432357376.0],[-12468224.0,-17694720.0],[323827344.0,326599744.0],[98784.0,104032.0],[62027560.0,62027560.0],[0.0,0.0],[0.0,0.0],[62027560.0,62027560.0],[100099208.0,100099208.0],[33.61974581320755,36.061116452611074],[456097792.0,452722688.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[29.371,31.591],[60.527,42.334],[60.527,42.334],null,null,null,null,null,null,[5.444,6.826],[12.578,10.725],[19.389,11.671],[1.148,1.351],[3.036,4.184],[4.147,5.373],[13.975,14.669],[31.44,21.376],[39.342,21.41],[444071936,441729024],[434225152.0,431816704.0],[1720320.0,1703936.0],[328465472.0,332458768.0],[127968.0,139488.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100099208.0,100099208.0],null,[null,441516032.0,false],null,null,[null,1,false],[0.0,0.0],[0.0,0.0],[1.0,1.0],[13.0,13.0]],[null,null,null,null,null,null,null,null,null,[1.079,1.307],[2.059,2.715],[2.718,4.336],[1.07,1.266],[2.301,2.49],[2.816,3.744],[11.542,13.018],[14.796,15.992],[16.693,23.641],[448331776,438583296],[430833664.0,428195840.0],[294912.0,638976.0],[330284256.0,322461056.0],[158176.0,133792.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100099208.0,100099208.0],[1.3265856428326122,1.6520618079052312],[447053824.0,438599680.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[0.0,0.0]],null,null,null],"latenciesMs":{"baseline":[[1226.459,662.594,807.001],[796,241,201],[151.519,119.042,143.899,133.227,140.591,145.391,308.562,166.327,123.352,132.675,101.825,128.695,123.905,127.607,157.237],[417.277,434.978,467.06,442.47,489.284,446.009,459.282,461.221,413.812,467.627,430.732,448.863,441.335,436.234,454.635],[309.71,310.172,263.241,340.443,280.026,268.345,388.388,280.471,319.921,280.096,315.316,251.612,250.687,343.268,239.203],[324.09,256.515,287.588,295.761,314.458,254.68,286.021,327.013,260.194,256.314,260.225,243.878,242.279,280.309,242.89],[325.967,342.306,245.098,276.742,271.596,246.886,311.224,332.516,263.199,256.916,238.899,246.821,244.149,297.749,239.062],[3202.521,3289.873,3074.541,2890.155,3060.342,3110.732,3198.725,2865.926,3339.041,3065.77,3498.664,2859.447,3491.405,3303.704,3323.92],[27.243,32.422,44.184,27.142,29.259,41.749,60.527,33.028,28.72,27.99,26.231,47.294,46.79,28.795,29.371],[3002.636,3002.735,3001.474,3003.79,3003.286,3004.82,3007.576,3002.499,3003.738,3003.235,3002.592,3002.426,3003.462,3002.639,3004.242],[],[],[]],"candidate":[[795.649,848.801,652.872],[277,258,367],[120.835,150.163,150.773,164.62,132.618,101.801,145.271,115.547,125.643,113.469,155.147,134.649,132.195,152.528,122.804],[439.549,422.925,458.857,478.13,444.704,436.977,430.403,434.398,452.615,459.582,476.265,446.383,455.879,442.803,452.81],[264.034,249.756,416.668,283.283,265.357,255.372,260.329,270.392,285.948,239.774,246.434,305.674,316.524,285.56,241.87],[262.68,253.176,260.258,294.427,256.662,295.216,240.741,253.588,322.559,280.649,267.814,239.191,242.274,269.684,258.456],[271.559,240.59,309.839,375.365,278.471,256.648,258.148,242.993,264.669,273.283,243.905,259.382,259.376,267.053,261.192],[3558.008,3043.673,3540.01,2766.419,3323.377,2883.01,3323.143,3071.112,3097.041,3107.486,2786.152,3056.603,3329.852,3108.889,3074.424],[28.758,29.807,31.241,27.664,31.591,38.051,30.908,42.334,37.065,36.295,42.272,31.306,35.319,35.384,29.142],[3001.344,3003.44,3003.324,3004.016,3003.171,3001.85,3003.758,3003.239,3001.78,3001.884,3005.548,3005.632,3002.252,3002.498,3005.153],[],[],[]]}},{"platform":"Linux","cacheState":"cold","displayMode":"xvfb","job":{"id":137937268326,"name":"Same Linux host (cold, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/job/137937268326","key":"posix_pair"},"artifact":{"id":14861065544,"name":"pdf-pair-Linux-cold-profile","size":3052289,"digest":"sha256:b2cac67af324542f0aa98cfa2a31c367136e2256e4adcf696cdd810c7986c1e7","expires_at":"2026-12-07T20:31:51Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/artifacts/14861065544"},"startedAtEpochMs":1795460633920,"endedAtEpochMs":1795465911327,"hardwareId":"paired-ea7f3904792a-fbd84976685c4b5cae1a2183fbda6949","orchestratorCommit":"ea34a7b833886322225e3ee7de12af43ebd911fe","pdfCaseSha256":"9bf52d1c2b20f06a8bdaa8101a530120970f0fa5cadf6253e9591b143b6f95e8","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[11656.422,10135.247],[13212.756,11269.844],[13212.756,11269.844],null,null,null,null,null,null,[1.332,1.325],[148.006,146.436],[148.82,148.077],[1514.684,1384.458],[1807.096,1730.807],[3417.66,1877.785],[2732.491,1878.186],[4757.327,3488.958],[5017.275,4276.744],[571371520,549855232],[541491200.0,536985600.0],[207998976.0,203239424.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[371.7123737780994,386.7060994949365],[563859456.0,544067584.0],null,null,[1,1],null,null,null,null],[[6719.0,5038.0],[6784.0,5102.0],[6784.0,5102.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[359.72078927983154,396.15985989851674],[525918208.0,483241984.0],null,null,[1,1],null,null,null,null],[[8011.015,8110.207],[8351.572,8493.849],[8351.572,8493.849],[3798.631,3815.436],[4072.496,4307.221],[4072.496,4307.221],[8011.012,8110.204],[8351.57,8493.842],[8351.57,8493.842],[26.602,27.0],[46.701,70.446],[46.701,70.446],[1840.049,1846.892],[2134.57,2051.976],[2134.57,2051.976],[3273.782,3284.159],[3560.947,3874.311],[3560.947,3874.311],[790175744,769114112],[745803776.0,682254336.0],[-4272128.0,-16379904.0],[289761728.0,289720448.0],[98720.0,98656.0],[24004680.0,24004680.0],[6021984.0,6021984.0],[6021984.0,6021984.0],[30026664.0,30026664.0],[100093964.0,100093964.0],[391.5003782131115,390.55291301924404],[789798912.0,768602112.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[11665.166,11623.178],[13941.72,11748.38],[13941.72,11748.38],null,null,null,null,null,null,[11.772,12.376],[17.665,17.22],[20.629,17.547],[2192.032,2176.388],[2368.978,2255.325],[2574.893,2274.166],[4031.408,4042.693],[4524.297,4116.048],[4565.556,4402.472],[781389824,753188864],[745889792.0,672296960.0],[5304320.0,5255168.0],[293201408.0,293165056.0],[110752.0,110688.0],[30487264.0,30487264.0],[0.0,0.0],[0.0,0.0],[30487264.0,30487264.0],[100093964.0,100093964.0],[391.9431051847525,394.5139449380598],[780898304.0,752574464.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[8191.169,8260.563],[10295.723,8489.513],[10295.723,8489.513],null,null,null,null,null,null,[6.841,6.203],[18.29,14.659],[21.793,16.476],[2171.27,2175.08],[2225.552,2223.691],[2227.649,2226.239],[4322.371,4350.819],[4396.603,4396.867],[4398.977,4397.928],[775401472,735305728],[746151936.0,689053696.0],[13283328.0,28364800.0],[295252224.0,295219456.0],[117792.0,117792.0],[57269672.0,57269672.0],[12043968.0,12043968.0],[12043968.0,12043968.0],[69313640.0,69313640.0],[100093964.0,100093964.0],[394.44763285168113,392.76686853299157],[775200768.0,734826496.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[7209.09,7265.485],[7577.69,7477.154],[7577.69,7477.154],null,null,null,null,null,null,[4.715,5.638],[7.612,15.299],[7.612,15.299],[1898.946,1901.792],[2161.45,2106.201],[2161.45,2106.201],[3762.546,3766.523],[4088.119,4054.665],[4088.119,4054.665],[775782400,735383552],[748036096.0,697102336.0],[10854400.0,20619264.0],[297139904.0,297113536.0],[117664.0,117664.0],[56015680.0,56015680.0],[15037704.0,15037704.0],[15037704.0,15037704.0],[71053384.0,71053384.0],[100093964.0,100093964.0],[392.7338687295121,391.7145335698714],[775200768.0,734785536.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[4996.164,5022.132],[5332.055,5317.467],[5332.055,5317.467],null,null,null,null,null,null,[null,3.152,false],[null,3.152,false],[null,3.152,false],[null,1791.428,false],[null,1791.428,false],[null,1791.428,false],[null,3563.522,false],[null,3563.522,false],[null,3563.522,false],[771522560,735461376],[743821312.0,694296576.0],[7467008.0,7467008.0],[328799424.0,328756672.0],[231072.0,231008.0],[54021240.0,54021240.0],[12043968.0,12043968.0],[12043968.0,12043968.0],[66065208.0,66065208.0],[100093964.0,100093964.0],[392.1145440508501,390.13411387180696],[768565248.0,734896128.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[66701.338,66895.77],[67223.145,68289.73],[67223.145,68289.73],null,null,null,null,null,null,[3.789,4.275],[10.958,10.269],[18.581,20.658],[1873.279,1879.905],[1938.441,1943.127],[2171.303,2108.734],[3763.687,3778.645],[4153.57,4170.27],[4283.575,4329.406],[807927808,765911040],[766988288.0,737374208.0],[23203840.0,38567936.0],[297195136.0,297179728.0],[118432.0,118432.0],[72028320.0,72028320.0],[0.0,0.0],[0.0,0.0],[72028320.0,72028320.0],[100093964.0,100093964.0],[391.36182756540916,390.79313329842995],[807477248.0,765190144.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[1458.936,1465.112],[1793.883,1593.553],[1793.883,1593.553],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[788897792,762302464],[753250304.0,714592256.0],[2322432.0,-6811648.0],[309621184.0,309608128.0],[148768.0,148768.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100093964.0,100093964.0],[389.0036700466041,396.58196464401857],[788504576.0,759894016.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[13.0,13.0]],[null,null,null,null,null,null,null,null,null,[0.92,null,false],[0.92,null,false],[0.92,null,false],[1381.036,null,false],[1381.036,null,false],[1381.036,null,false],[2695.479,null,false],[2695.479,null,false],[2695.479,null,false],[779915264,765800448],[751378432.0,702795776.0],[-10756096.0,2576384.0],[320203200.0,326938176.0],[208864.0,229216.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100093964.0,100093964.0],[385.0873866358357,390.35781491467645],[779489280.0,765296640.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[1.0,1.0]],null,null,null],"latenciesMs":{"baseline":[[11656.422,13212.756,11338.748],[6784,6719,5047],[8252.656,8247.652,7891.047,7952.334,8107.241,8005.58,8050.251,8102.103,8176.128,8351.572,7994.33,8011.015,7954.122,7926.085,7934.862],[11510.153,11476.322,11834.795,11847.861,11790.015,11671.135,11665.166,11740.864,11680.923,13941.72,11652.811,11592.302,11551.244,11527.558,11568.993],[8145.899,8171.088,8127.937,8186.037,8140.068,8273.56,8299.456,10295.723,8271.437,8299.361,8191.169,8172.833,8177.779,8205.381,8244.827],[7197.569,7161.229,7207.657,7149.967,7178.42,7330.116,7218.49,7282.745,7268.181,7270.814,7577.69,7403.907,7200.325,7200.299,7209.09],[4959.298,4996.164,4974.684,4929.542,4934.844,5019.736,5033.009,5004.649,5068.829,5050.367,4968.501,5109.47,5332.055,4967.566,4940.373],[66378.501,66327.974,66339.635,66372.858,66384.65,67211.382,67202.596,67155.431,67223.145,67206.966,66701.338,66597.365,66619.051,66894.141,66910.362],[1454.002,1459.636,1445.299,1441.134,1440.465,1793.883,1479.035,1495.859,1516.665,1476.738,1458.936,1442.755,1443.737,1454.192,1481.885],[3001.919,3001.158,3002.031,3002.952,3002.749,3001.942,3001.622,3002.889,3001.898,3002.021,3001.889,3002.553,3001.485,3001.897,3001.922],[],[],[]],"candidate":[[10135.247,11269.844,9732.847],[5038,5102,5008],[8049.71,8332.5,8290.436,8271.503,8130.851,8121.978,8131.604,8073.214,8110.207,8067.628,8493.849,7910.669,7927.007,7955.98,7898.351],[11577.845,11623.178,11640.116,11599.491,11704.714,11696.856,11748.38,11730.156,11704.379,11688.69,11481.031,11516.483,11507.644,11491.68,11507.269],[8260.563,8209.224,8202.938,8213.363,8203.222,8338.815,8332.543,8273.744,8318.512,8319.022,8489.513,8265.661,8216.772,8154.804,8215.623],[7241.19,7178.567,7289.224,7128.594,7265.485,7224.93,7264.913,7298.939,7300.311,7326.081,7186.306,7459.782,7477.154,7298.812,7173.348],[5006.654,4985.429,4986.478,4972.236,5049.382,5296.749,5023.939,5022.132,5057.127,5036.127,4975.272,4945.92,4948.343,5135.321,5317.467],[66819.194,66877.444,66832.68,66895.77,67008.414,67586.072,67656.513,67744.874,67792.126,67767.768,68289.73,66415.92,66513.555,66493.155,66441.465],[1449.14,1492.181,1479.089,1508.402,1434.329,1449.102,1541.913,1465.112,1472.728,1593.553,1505.449,1428.748,1440.042,1447.391,1449.093],[3001.9,3001.898,3001.973,3001.511,3002.273,3002.884,3001.933,3001.892,3001.905,3002.796,3001.912,3001.951,3001.955,3002.74,3002.889],[],[],[]]}},{"platform":"Linux","cacheState":"warm","displayMode":"xvfb","job":{"id":137937268405,"name":"Same Linux host (warm, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/job/137937268405","key":"posix_pair"},"artifact":{"id":14860445848,"name":"pdf-pair-Linux-warm-profile","size":1647646,"digest":"sha256:be6bd7920696f4570bd16b664a5ba1753fe07fe967d003dfb611a95a09373f69","expires_at":"2026-12-07T20:30:45Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/artifacts/14860445848"},"startedAtEpochMs":1795460617331,"endedAtEpochMs":1795465844646,"hardwareId":"paired-43a0e3b7d6a3-d2a78e185de54eb9a5d93dc58fa0012d","orchestratorCommit":"ea34a7b833886322225e3ee7de12af43ebd911fe","pdfCaseSha256":"9bf52d1c2b20f06a8bdaa8101a530120970f0fa5cadf6253e9591b143b6f95e8","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[7605.304,7566.519],[8787.476,9387.102],[8787.476,9387.102],null,null,null,null,null,null,[1.174,5.379],[119.162,118.386],[119.801,118.751],[1063.238,1066.966],[1330.042,1327.047],[1332.159,1350.334],[1433.882,2107.185],[3283.762,2588.787],[3363.014,3321.964],[539922432,536924160],[536965120.0,535633920.0],[201863168.0,200794112.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[390.04585407893103,385.516036387617],[530624512.0,537645056.0],null,null,[1,1],null,null,null,null],[[3920.0,3899.0],[4970.0,4543.0],[4970.0,4543.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[395.6654996181261,378.22875638662606],[487804928.0,486174720.0],null,null,[1,1],null,null,null,null],[[6425.611,6432.087],[6640.551,6473.467],[6640.551,6473.467],[3181.993,3186.771],[3374.99,3238.537],[3374.99,3238.537],[6425.605,6432.082],[6640.548,6473.464],[6640.548,6473.464],[7.403,6.431],[20.791,20.425],[26.261,26.256],[1588.631,1589.787],[1672.053,1676.226],[1675.054,1682.181],[2997.656,2997.69],[3254.467,3264.123],[3267.098,3267.706],[778534912,757764096],[727289856.0,708997120.0],[3747840.0,-4444160.0],[290947264.0,290856640.0],[101920.0,101920.0],[24004680.0,24004680.0],[6021984.0,6021984.0],[6021984.0,6021984.0],[30026664.0,30026664.0],[100093964.0,100093964.0],[393.506286771857,393.956638273164],[778010624.0,756920320.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[8832.544,8839.162],[8883.83,9028.555],[8883.83,9028.555],null,null,null,null,null,null,[5.475,5.425],[10.854,12.534],[17.141,17.573],[1679.774,1680.777],[1705.95,1708.543],[1737.284,1796.125],[3105.988,3159.854],[3389.296,3386.327],[3428.881,3484.393],[777584640,756711424],[718749696.0,699207680.0],[2179072.0,2093056.0],[293208448.0,293182592.0],[110752.0,110752.0],[30487264.0,30487264.0],[0.0,0.0],[0.0,0.0],[30487264.0,30487264.0],[100093964.0,100093964.0],[394.70157583328296,393.6923880561246],[777392128.0,755294208.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[6262.153,6272.946],[6313.148,6397.773],[6313.148,6397.773],null,null,null,null,null,null,[8.681,10.397],[12.702,12.65],[12.702,12.65],[1685.264,1685.406],[1732.224,1694.518],[1732.224,1694.518],[3342.141,3337.265],[3382.886,3390.285],[3382.886,3390.285],[773238784,754622464],[737689600.0,711475200.0],[14643200.0,17440768.0],[295268480.0,295242240.0],[117792.0,117792.0],[57269672.0,57269672.0],[12043968.0,12043968.0],[12043968.0,12043968.0],[69313640.0,69313640.0],[100093964.0,100093964.0],[394.1654742340945,393.90328396796446],[772214784.0,753831936.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[5511.789,5496.549],[6900.036,7038.496],[6900.036,7038.496],null,null,null,null,null,null,[2.801,2.894],[7.404,5.694],[7.404,5.694],[1464.989,1473.717],[1553.65,1549.679],[1553.65,1549.679],[2922.996,2959.841],[2998.549,3090.407],[2998.549,3090.407],[772796416,755904512],[744439808.0,710606848.0],[15982592.0,18165760.0],[297160704.0,297133184.0],[117664.0,117664.0],[56015680.0,56015680.0],[15037704.0,15037704.0],[15037704.0,15037704.0],[71053384.0,71053384.0],[100093964.0,100093964.0],[394.79556605821824,394.3641887858386],[772276224.0,755216384.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[3765.981,3766.493],[3817.487,3809.6],[3817.487,3809.6],null,null,null,null,null,null,[2.408,2.568],[4.607,8.515],[4.607,8.515],[1387.212,1390.055],[1388.996,1391.641],[1388.996,1391.641],[2770.925,2775.39],[2775.939,2781.871],[2775.939,2781.871],[772882432,743374848],[740569088.0,709746688.0],[7266304.0,7639040.0],[300257216.0,314108992.0],[127264.0,152608.0],[54021240.0,54021240.0],[12043968.0,12043968.0],[12043968.0,12043968.0],[66065208.0,66065208.0],[100093964.0,100093964.0],[394.78489116368416,395.1167997747274],[772435968.0,739241984.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[51421.09,51409.213],[52896.442,52987.205],[52896.442,52987.205],null,null,null,null,null,null,[2.615,2.58],[7.372,7.068],[15.796,10.903],[1444.627,1444.256],[1472.783,1474.532],[1485.473,1495.885],[2893.782,2895.271],[3209.135,3214.842],[3220.854,3229.5],[786341888,759554048],[747286528.0,737325056.0],[14225408.0,28987392.0],[297206464.0,297182400.0],[118432.0,118432.0],[72028320.0,72028320.0],[0.0,0.0],[0.0,0.0],[72028320.0,72028320.0],[100093964.0,100093964.0],[393.80206721561575,393.63339562235365],[785604608.0,758915072.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[1067.138,1065.601],[1117.495,1105.456],[1117.495,1105.456],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[769245184,754384896],[731918336.0,726061056.0],[2686976.0,2564096.0],[309595008.0,309487040.0],[148768.0,148704.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100093964.0,100093964.0],[395.4209228983952,397.8422702576763],[766296064.0,751616000.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[13.0,13.0]],[null,null,null,null,null,null,null,null,null,[1.169,1.195],[1.212,10.601],[1.212,10.601],[1066.234,1059.89],[1070.447,1071.669],[1070.447,1071.669],[1648.385,2122.189],[2135.54,2138.001],[2135.54,2138.001],[771158016,757882880],[736350208.0,724340736.0],[2576384.0,2576384.0],[328409088.0,328392576.0],[234656.0,234656.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100093964.0,100093964.0],[393.54288869178737,393.385627166724],[770760704.0,757133312.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[1.0,1.0]],null,null,null],"latenciesMs":{"baseline":[[8787.476,7605.304,7583.016],[4970,3920,3905],[6425.611,6640.551,6424.799,6412.851,6399.087,6500.231,6439.342,6447.579,6451.906,6466.257,6403.357,6414.698,6473.934,6414.881,6413.212],[8784.772,8813.07,8805.564,8832.624,8831.459,8853.226,8828.952,8834.895,8853.956,8818.727,8880.896,8883.83,8807.836,8847.436,8832.544],[6250.581,6242.106,6301.655,6291.215,6313.148,6236.853,6257.928,6307.568,6262.153,6285.93,6272.063,6243.678,6261.39,6259.445,6265.182],[5529.487,5526.715,5487.891,5511.789,6900.036,5526.581,5503.836,5537.051,5477.706,5487.983,5464.313,5493.474,5521.654,5509.962,5522.045],[3749.118,3765.981,3780.701,3718.97,3777.481,3770.058,3759.036,3746.624,3817.487,3766.489,3776.222,3764.246,3801.792,3765.284,3744.937],[51383.877,51485.004,51420.045,51320.464,51366.995,51501.39,51473.013,51421.137,49919.856,51421.09,51343.002,52872.104,51337.299,51566.096,52896.442],[1117.495,1059.541,1052.044,1043.486,1068.72,1049.74,1069.051,1077.034,1067.138,1052.51,1076.657,1103.046,1075.918,1041.266,1059.13],[3001.792,3003.964,3004.526,3002.866,3002.912,3001.656,3001.937,3001.418,3003.461,3002.882,3002.877,3001.926,3002.961,3002.926,3002.584],[],[],[]],"candidate":[[7527.771,9387.102,7566.519],[3899,4543,3899],[6436.893,6437.162,6428.786,6432.087,6467.126,6412.774,6428.871,6416.855,6436.395,6429.814,6463.208,6391.525,6473.467,6408.766,6469.71],[8871.1,9028.555,8843.739,8961.315,8814.01,8819.835,8846.241,8839.162,8815.487,8905.616,8837.127,8822.813,8788.368,8838.16,8842.689],[6274.887,6251.048,6248.286,6230.753,6280.004,6397.773,6272.946,6310.255,6267.201,6294.878,6267.174,6256.689,6296.481,6225.476,6280.36],[5499.478,6901.288,5496.549,5514.51,7038.496,5493.764,5412.723,5480.532,5483.985,5504.911,5497.266,5482.423,5496.237,5527.795,5475.296],[3785.429,3757.466,3770.408,3773.265,3809.6,3765.045,3803.476,3766.493,3791.352,3756.996,3738.102,3790.991,3747.058,3742.984,3722.339],[51447.89,51505.67,51568.75,51488.107,52987.205,51464.484,51409.213,51430.025,51393.491,51323.557,51395.369,51335.734,51359.887,51320.093,51376.236],[1047.308,1068.386,1070.52,1067.66,1043.434,1054.368,1029.426,1105.456,1088.998,1061.425,1068.155,1065.601,1038.465,1087.743,1038.313],[3001.938,3003.857,3002.16,3006.732,3006.379,3001.917,3001.995,3001.942,4036.176,4042.804,3001.918,3002.138,3006.337,3001.756,3002.938],[],[],[]]}},{"platform":"Windows","cacheState":"cold","displayMode":"desktop","job":{"id":137937268201,"name":"Same Windows host (cold, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/job/137937268201","key":"pair"},"artifact":{"id":14854854816,"name":"pdf-pair-cold-profile","size":2497884,"digest":"sha256:1b817648f32c7ecdb3cbb9fcb6aba4b4f74806447a7dcd84e779ab60bb8d6158","expires_at":"2026-12-07T19:50:50Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/artifacts/14854854816"},"startedAtEpochMs":1795460715062,"endedAtEpochMs":1795463450009,"hardwareId":"paired-runnervmbpeip-fca28ab331e74dc78a792fedd9f1fb5e","orchestratorCommit":"ea34a7b833886322225e3ee7de12af43ebd911fe","pdfCaseSha256":"5d8bcb52ba6a1ccf3e7c0ef486fca2076f64db242edf2428975fc0aa6505ca3d","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[679.293,673.022],[823.761,689.978],[823.761,689.978],null,null,null,null,null,null,[3.928,4.935],[54.314,55.474],[121.4,59.867],[25.754,31.815],[127.992,133.123],[179.752,217.712],[60.409,87.492],[157.639,246.622],[301.335,260.185],[335540224,338006016],[335306752.0,336109568.0],[124653568.0,125378560.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[207.67405063291136,195.3125],[329629696.0,314945536.0],[326508544.0,309157888.0],[593,593],[1,1],null,null,null,null],[[426.0,387.0],[564.0,440.0],[564.0,440.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[160.63084112149534,131.77710843373492],[288620544.0,302489600.0],[278900736.0,297402368.0],[555,585],[1,1],null,null,null,null],[[109.09,92.153],[170.731,151.989],[170.731,151.989],[55.08,54.535],[82.135,78.244],[82.135,78.244],[109.087,92.15],[170.727,151.986],[170.727,151.986],[4.27,3.953],[14.4,10.853],[17.82,17.084],[2.893,2.889],[6.814,7.378],[22.663,12.682],[9.497,9.93],[19.701,17.935],[35.851,36.093],[411144192,407425024],[394948608.0,394493952.0],[22499328.0,21446656.0],[308736160.0,309815232.0],[80768.0,84544.0],[5997600.0,4003160.0],[27040044.0,30031704.0],[27040044.0,30031704.0],[34034864.0,34034864.0],[100634048.0,100359488.0],null,[389070848.0,381399040.0],[368717824.0,363171840.0],[599,585],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[11.0,11.0]],[[405.086,403.035],[426.528,427.238],[426.528,427.238],null,null,null,null,null,null,[0.787,0.8],[5.562,5.562],[6.248,6.316],[2.487,2.448],[9.011,8.324],[12.398,12.452],[4.978,4.722],[12.418,12.186],[15.29,18.731],[407216128,409681920],[397352960.0,396681216.0],[-2531328.0,-1290240.0],[307698432.0,339829728.0],[76160.0,80192.0],[34490424.0,34490424.0],[0.0,0.0],[0.0,0.0],[34490424.0,34490424.0],[100634048.0,100359488.0],null,[409464832.0,404262912.0],[391503872.0,386539520.0],[603,606],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[570.882,520.833],[645.203,661.403],[645.203,661.403],null,null,null,null,null,null,[1.807,1.905],[4.519,4.589],[5.802,5.352],[3.306,3.391],[19.002,23.608],[31.178,33.646],[7.299,7.54],[26.616,30.918],[40.614,47.936],[481980416,484016128],[450072576.0,451080192.0],[51814400.0,53460992.0],[320994592.0,316388256.0],[95872.0,91008.0],[10000760.0,10000760.0],[66065208.0,66065208.0],[66065208.0,66065208.0],[76065968.0,76065968.0],[100634048.0,100359488.0],[378.75441696113074,381.98103266596416],[485281792.0,485146624.0],[468008960.0,468283392.0],[608,615],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[274.104,285.426],[429.913,442.556],[429.913,442.556],null,null,null,null,null,null,[2.386,2.354],[3.304,3.209],[3.884,3.981],[2.665,2.732],[6.476,6.144],[17.829,12.523],[6.313,6.152],[10.963,9.854],[22.346,18.301],[483266560,506085376],[472940544.0,470200320.0],[51171328.0,44703744.0],[318489312.0,314829568.0],[85056.0,85120.0],[8006320.0,14003920.0],[69058944.0,63054204.0],[69058944.0,63054204.0],[77065264.0,77065264.0],[100634048.0,100359488.0],null,[504111104.0,497786880.0],[483713024.0,479522816.0],[603,612],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[363.198,391.471],[473.118,472.205],[473.118,472.205],null,null,null,null,null,null,[2.141,2.097],[3.344,3.266],[4.057,4.344],[2.579,2.732],[14.179,9.189],[30.336,29.533],[5.986,6.016],[22.078,16.91],[35.235,34.781],[505610240,510541824],[460087296.0,456622080.0],[25059328.0,23048192.0],[323399904.0,318400160.0],[84480.0,87872.0],[14003920.0,26013400.0],[45059328.0,39037344.0],[45059328.0,39037344.0],[55060088.0,55060088.0],[100634048.0,100359488.0],null,[499318784.0,482836480.0],[479502336.0,468561920.0],[607,612],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[3077.114,3077.53],[3123.933,3108.547],[3123.933,3108.547],null,null,null,null,null,null,[1.021,1.032],[2.191,2.106],[2.756,2.68],[4.646,4.764],[18.797,18.688],[23.047,22.898],[8.71,8.927],[28.327,27.928],[35.334,34.809],[460386304,459419648],[438595584.0,440766464.0],[-176128.0,-1105920.0],[326350752.0,331293056.0],[89408.0,93184.0],[62027560.0,62027560.0],[0.0,0.0],[0.0,0.0],[62027560.0,62027560.0],[100634048.0,100359488.0],[238.0712365591398,238.9671392961484],[455438336.0,459534336.0],[440225792.0,442392576.0],[607,612],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[26.378,23.345],[35.957,35.769],[35.957,35.769],null,null,null,null,null,null,[5.384,5.351],[5.862,6.032],[6.096,6.359],[1.59,1.645],[1.767,1.99],[1.821,2.239],[7.106,6.929],[9.027,9.057],[9.478,9.399],[446328832,456491008],[435646464.0,433303552.0],[2125824.0,1875968.0],[333258304.0,335423872.0],[107008.0,110912.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100634048.0,100359488.0],null,[null,450871296.0,false],[null,429993984.0,false],[null,607,false],[null,1,false],[0.0,0.0],[0.0,0.0],[1.0,1.0],[13.0,13.0]],[null,null,null,null,null,null,null,null,null,[0.963,0.971],[1.098,1.115],[1.316,1.224],[1.574,1.591],[1.817,1.958],[1.939,2.128],[3.678,3.675],[4.469,4.782],[5.043,5.245],[446451712,446824448],[370462720.0,371568640.0],[-61521920.0,-61513728.0],[335395488.0,343335552.0],[105792.0,122240.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100634048.0,100359488.0],[0.4998800287930896,0.4164223655455466],[442163200.0,446824448.0],[421634048.0,428916736.0],[599,605],[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[0.0,0.0]],null,null,null],"latenciesMs":{"baseline":[[823.761,679.293,605.199],[564,426,399],[170.731,90.585,138.332,91.641,121.684,109.09,92.377,109.546,136.514,92.267,92.263,111.032,121.228,108.099,92.466],[404.488,400.244,404.105,411.26,406.593,416.499,417.749,399.526,397.685,401.674,395.548,426.528,405.086,420.699,425.977],[449.88,582.055,581.354,600.164,486.976,645.203,563.714,644.976,630.571,517.938,570.882,483.266,395.424,564.995,613.568],[256.315,429.913,254.526,359.724,271.838,274.104,270.206,300.191,283.533,271.668,268.922,290.395,285.725,305.216,268.388],[363.72,349.841,259.242,254.231,436.959,357.567,363.198,425.349,300.89,473.118,424.006,382.37,331.322,359.008,397.4],[3123.933,3077.114,3084.735,3078.898,3092.962,3095.053,3092.233,3075.849,3076.494,3063.818,2841.286,2821.543,3096.849,3061.192,3063.602],[20.557,23.62,27.203,35.957,21.846,35.736,26.378,26.462,22.043,33.597,27.457,26.345,20.685,21.356,34.759],[3000.646,3001.384,3000.994,3001.382,3002.125,3001.716,3001.519,3000.872,3001.194,3002.297,3000.79,3001.04,3001.33,3001.51,3001.377],[],[],[]],"candidate":[[689.978,673.022,628.989],[336,440,387],[110.906,123.172,123.493,95.314,91.941,151.989,89.416,90.154,91.796,89.142,89.144,93.984,92.153,119.648,91.535],[398.172,401.091,404.54,400.554,403.035,427.238,415.727,414.633,415.555,395.063,399.745,414.915,415.787,383.749,382.927],[380.989,645.391,515.537,491.691,520.833,408.772,552.385,378.614,441.097,539.599,582.616,661.403,554.474,597.148,350.622],[261.154,271.092,264.129,359.642,241.849,318.97,368.009,285.426,442.556,270.173,254.704,378.429,269.768,363.347,360.101],[265.393,472.205,390.381,456.274,352.676,377.105,406.826,409.497,409.69,379.825,272.153,426.391,380.867,391.471,441.429],[3062.564,3093.37,3079.528,2840.313,3059.329,3061.653,3108.547,3093.124,3060.101,3077.53,3078.093,3107.591,3091.372,2825.693,2839.625],[22.512,21.275,22.385,21.007,22.227,20.862,21.561,33.631,26.365,26.046,29.512,35.769,23.345,34.131,27.25],[3001.046,3002.102,3001.03,3001.103,3001.509,3001.684,3001.925,3001.963,3001.279,3001.541,3000.843,3000.806,3002.526,3002.286,3001.241],[],[],[]]}},{"platform":"Windows","cacheState":"warm","displayMode":"desktop","job":{"id":137937268210,"name":"Same Windows host (warm, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/job/137937268210","key":"pair"},"artifact":{"id":14856501629,"name":"pdf-pair-warm-profile","size":1172589,"digest":"sha256:82c033ad74a79b72a2d92d7e9bc691061d97b245d343f33b968959c9e9f153da","expires_at":"2026-12-07T19:37:41Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45244336970/artifacts/14856501629"},"startedAtEpochMs":1795460647925,"endedAtEpochMs":1795462661400,"hardwareId":"paired-runnervmbpeip-e547fe40a6f94148afc355f5193ad165","orchestratorCommit":"ea34a7b833886322225e3ee7de12af43ebd911fe","pdfCaseSha256":"5d8bcb52ba6a1ccf3e7c0ef486fca2076f64db242edf2428975fc0aa6505ca3d","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[457.067,440.762],[474.094,444.321],[474.094,444.321],null,null,null,null,null,null,[4.679,3.029],[30.129,33.634],[31.434,42.687],[21.365,13.591],[83.001,78.942],[84.82,141.862],[47.357,42.079],[102.6,157.281],[103.461,161.597],[339804160,341151744],[339210240.0,340037632.0],[127025152.0,127700992.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[207.03125,null,false],[332468224.0,337059840.0],[322686976.0,333086720.0],[603,610],[1,1],null,null,null,null],[[265.0,253.0],[266.0,261.0],[266.0,261.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[231960576.0,null,false],[210821120.0,null,false],[503,null,false],[1,null,false],null,null,null,null],[[98.554,93.001],[127.765,151.495],[127.765,151.495],[79.193,68.041],[93.4,137.877],[93.4,137.877],[98.549,92.999],[127.761,151.492],[127.761,151.492],[3.903,3.096],[12.869,12.355],[14.606,13.631],[1.998,1.924],[4.476,3.045],[8.885,4.905],[7.825,7.318],[17.565,18.738],[25.405,26.357],[408682496,399581184],[392245248.0,392548352.0],[22097920.0,23404544.0],[334646144.0,333864576.0],[91712.0,91776.0],[16012640.0,16012640.0],[12017484.0,12017484.0],[12017484.0,12017484.0],[28030124.0,28030124.0],[100446704.0,100446704.0],null,[376188928.0,372088832.0],[356737024.0,352370688.0],[596,596],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[11.0,11.0]],[[397.506,397.337],[409.066,406.815],[409.066,406.815],null,null,null,null,null,null,[0.727,0.57],[3.738,3.847],[4.72,5.544],[1.908,1.645],[6.067,5.367],[8.372,8.002],[3.967,3.545],[9.625,9.234],[12.19,12.734],[405073920,410181632],[399151104.0,397893632.0],[-1515520.0,-638976.0],[339873632.0,346512832.0],[80192.0,80256.0],[34490424.0,34490424.0],[0.0,0.0],[0.0,0.0],[34490424.0,34490424.0],[100446704.0,100446704.0],null,[406396928.0,400646144.0],[386232320.0,381296640.0],[611,603],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[264.263,266.209],[369.72,341.31],[369.72,341.31],null,null,null,null,null,null,[2.099,2.043],[3.461,3.614],[4.416,5.291],[2.294,2.279],[4.692,4.676],[18.529,13.175],[5.23,5.143],[8.484,10.233],[21.331,16.74],[497512448,480284672],[458878976.0,439590912.0],[59510784.0,42721280.0],[314113792.0,324236864.0],[86080.0,95872.0],[28007840.0,44020480.0],[51064068.0,30058188.0],[51064068.0,30058188.0],[75068748.0,76065968.0],[100446704.0,100446704.0],null,[479494144.0,492793856.0],[459915264.0,472948736.0],[615,604],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[1.0,1.0]],[[262.494,293.299],[357.144,373.468],[357.144,373.468],null,null,null,null,null,null,[1.929,1.816],[3.615,2.917],[6.797,4.583],[1.872,1.814],[3.433,3.246],[11.809,8.272],[4.622,4.444],[8.441,7.19],[15.131,13.812],[498601984,512237568],[456212480.0,455704576.0],[23060480.0,23842816.0],[337660384.0,323747648.0],[90752.0,90304.0],[56015680.0,64022000.0],[15037704.0,15037704.0],[15037704.0,15037704.0],[77058124.0,76065968.0],[100446704.0,100446704.0],null,[503373824.0,517644288.0],[482607104.0,499253248.0],[612,609],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[245.041,248.276],[301.965,309.3],[301.965,309.3],null,null,null,null,null,null,[1.839,1.695],[2.967,2.611],[4.309,3.593],[1.795,1.659],[3.026,2.418],[6.349,4.09],[4.44,4.165],[7.673,5.795],[11.56,7.111],[475320320,492789760],[447037440.0,449077248.0],[2744320.0,1662976.0],[321868896.0,311034112.0],[84736.0,81408.0],[72028320.0,56015680.0],[0.0,0.0],[0.0,0.0],[74022760.0,74047144.0],[100446704.0,100446704.0],null,[518754304.0,511336448.0],[497823744.0,490639360.0],[612,607],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[3054.087,3227.692],[3493.6,3447.523],[3493.6,3447.523],null,null,null,null,null,null,[0.629,0.566],[1.518,1.394],[2.036,1.843],[2.386,2.272],[5.647,7.144],[10.371,10.27],[4.306,4.143],[8.66,9.322],[13.024,12.811],[467247104,472846336],[447885312.0,451665920.0],[-1642496.0,2138112.0],[337876096.0,332322688.0],[99712.0,93952.0],[76031480.0,76031480.0],[0.0,0.0],[0.0,0.0],[76031480.0,76031480.0],[100446704.0,100446704.0],[28.241525960053664,22.952298149541928],[466690048.0,470384640.0],[446558208.0,451776512.0],[614,607],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[28.824,28.823],[47.155,33.431],[47.155,33.431],null,null,null,null,null,null,[3.621,4.209],[5.169,4.631],[12.892,4.885],[1.282,1.229],[2.177,1.544],[3.298,1.969],[6.185,6.057],[8.65,7.313],[17.221,7.52],[451944448,458162176],[438820864.0,441257984.0],[-1392640.0,-61440.0],[333528032.0,333572096.0],[110528.0,110528.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100446704.0,100446704.0],null,[443863040.0,null,false],[422838272.0,null,false],[600,null,false],[1,null,false],[0.0,0.0],[0.0,0.0],[1.0,1.0],[12.0,13.0]],[null,null,null,null,null,null,null,null,null,[0.931,0.918],[1.17,1.059],[2.219,1.125],[1.301,1.259],[1.569,1.444],[2.937,1.641],[3.518,3.156],[4.323,4.191],[6.244,4.537],[448491520,452956160],[370208768.0,368422912.0],[-71266304.0,-76111872.0],[336209984.0,342460800.0],[110720.0,121344.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100446704.0,100446704.0],[0.3332533525287264,0.2112628447809627],[448491520.0,452960256.0],[431120384.0,431132672.0],[607,603],[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[0.0,0.0]],null,null,null],"latenciesMs":{"baseline":[[474.094,398.078,457.067],[266,259,265],[123.837,93.922,89.379,105.801,106.275,85.565,71.28,88.911,91.935,112.665,127.765,113.606,91.366,107.208,98.554],[381.88,409.066,387.641,380.371,397.506,408.835,407.801,386.17,400.609,400.082,397.389,399.702,396.281,383.502,406.222],[326.921,369.72,311.962,264.263,289.521,340.573,295.815,262.764,261.417,244.282,260.882,261.537,308.619,263.833,263.511],[357.144,249.07,245.05,249.039,292.726,293.464,263.032,262.494,310.726,248.437,243.956,337.115,264.822,245.419,248.685],[233.912,248.224,247.111,247.733,232.056,222.966,295.985,229.081,301.965,231.561,232.335,247.619,226.295,277.46,245.041],[3256.905,3040.238,3054.087,3462.94,3024.451,3463.899,2820.774,2788.485,3023.834,3225.782,3068.499,3053.962,3493.6,2804.995,3196.751],[28.824,27.859,28.061,30.696,29.448,28.016,30.172,28.731,27.617,30.535,28.986,27.057,47.155,29.501,28.43],[3001.039,3001.088,3001.634,3001.663,3001.638,3001.978,3001.325,3002.102,3001.017,3002.097,3001.864,3001.373,3001.771,3001.397,3001.016],[],[],[]],"candidate":[[440.762,444.321,394.076],[208,261,253],[85.57,74.793,151.495,81.922,124.038,108.432,76.854,94.319,106.657,93.001,104.534,93.859,90.13,88.584,90.709],[406.815,394.513,396.333,397.42,398.926,401.367,395.771,398.465,399.1,380.688,400.375,397.337,395.815,396.931,394.424],[244.877,262.886,309.742,250.66,266.209,246.043,309.209,325.687,264.572,341.31,324.763,324.798,262.48,280.167,264.305],[294.397,276.013,309.518,311.776,309.67,373.468,282.108,312.716,248.315,251.639,294.834,263.035,279.643,279.465,293.299],[307.377,246.36,229.418,261.189,248.276,232.173,277.215,246.4,230.665,229.654,261.987,262.852,309.3,229.728,275.442],[3008.561,3009.155,3259.516,3242.749,3228.748,3007.75,3244.964,3447.523,3242.993,3227.685,3241.967,3227.692,2806.606,3007.302,2852.233],[28.565,26.173,33.431,30.427,28.212,31.058,29.561,28.125,28.649,29.639,30.182,28.823,26.513,30.333,28.08],[3001.298,3001.053,3001.805,3002.103,3001.608,3001.176,3000.829,3001.191,3000.823,3000.827,3001.167,3000.537,3000.848,3001.975,3001.522],[],[],[]]}}]}
```

</details>

**yom-chadash** 2026-11-24T07:00:
### שימור ראיות המדידה — run 45268641522

עותק קבוע של כל מדדי comparison בששת זוגות המדידה ושל זמני כל הדגימות הנמדדות, לפני תפוגת ה־artifacts. הערכים נשמרו ללא עיגול ונבדקו מול קבלות המקור. סכמת הפענוח, זהויות המקורות, המנוע, סדר הריצות, מספרי הדגימות והאזהרות כלולים ב־JSON. הצלחה באימות הזוג אינה כשלעצמה הוכחת שיפור בביצועים.

<details>
<summary>נתונים מלאים: 6 זוגות, 37 מדדים, דגימות latency ומקורות</summary>

```json
{"schema":"otzaria-pdf-pair-evidence-v1","runId":45268641522,"runUrl":"https://github.com/Otzaria/otzaria/actions/runs/45268641522","workflow":{"GITHUB_REPOSITORY":"Otzaria/otzaria","GITHUB_WORKFLOW_REF":"Otzaria/otzaria/.github/workflows/perf_probe_paired.yml@refs/pull/5873/merge","GITHUB_WORKFLOW_SHA":"6f164f49313b3a5325d9e21c1f7718e23abac440","GITHUB_SHA":"6f164f49313b3a5325d9e21c1f7718e23abac440","GITHUB_RUN_ID":"45268641522","GITHUB_RUN_ATTEMPT":"2"},"sources":{"baseline":{"commit":"74aa3ce93f0f85715018aee8552c201ad469babd","tree":"04cbe2cc4a2205de1a84c463ec7b5fd5f98e9670","harnessObjects":{"tool/perf_probe":"621ba3502f74d8faf7400b6c4d9c97c296932964","integration_test":"8c0f65a2454991b729ba3f6064e7194021f3305f","test_driver":"91c9a9494b63768a34eb34c02c4239780b499dc0","lib/core/diagnostics":"aee09369e7b0b88868d317cb66ff2dd9a169972c","lib/pdf_book/models/pdf_book_render_observation.dart":"77efcf7aa70954e0417ac161de101c60aaf4c5c3"},"dependencyObjects":{"pubspec.yaml":"81ff3a69074adfd0b52127b3ccdda1b93ee4090e","pubspec.lock":"3c153ac2d5ee4a1ebbc6053f963eb2ce83ee5526"}},"candidate":{"commit":"ef6da1034c2a863fafecac055c335a068fa50743","tree":"d09d04b4a08d01c52bc963d66ef2b54535cf275a","harnessObjects":{"tool/perf_probe":"621ba3502f74d8faf7400b6c4d9c97c296932964","integration_test":"8c0f65a2454991b729ba3f6064e7194021f3305f","test_driver":"91c9a9494b63768a34eb34c02c4239780b499dc0","lib/core/diagnostics":"aee09369e7b0b88868d317cb66ff2dd9a169972c","lib/pdf_book/models/pdf_book_render_observation.dart":"77efcf7aa70954e0417ac161de101c60aaf4c5c3"},"dependencyObjects":{"pubspec.yaml":"81ff3a69074adfd0b52127b3ccdda1b93ee4090e","pubspec.lock":"3c153ac2d5ee4a1ebbc6053f963eb2ce83ee5526"}}},"experiment":{"schemaVersion":1,"repository":"yom-chadash/otzaria","kind":"controlled source experiment; not a historical release baseline","candidate":"ef6da1034c2a863fafecac055c335a068fa50743","baseline":"74aa3ce93f0f85715018aee8552c201ad469babd","sourceBasis":"4006e950e5d816c6b32a4446dd29b5becafdd641","sharedHarnessAddition":"Bundled POSIX Flutter engine hash before/after measurement and owned-process mapping evidence; bounded Darwin exit observation with unchanged ownership checks and refusal diagnostics","controlBasis":"candidate with exactly the six-file delta of Otzaria/otzaria#5800 reverted","revertedCommit":"9a1c6c691db4b13d487cc0532f58ae9f6c7505de","changedPaths":["lib/pdf_book/utils/pdf_book_layout.dart","lib/pdf_book/view/pdf_book_screen.dart","test/pdf_book/book_view_layout_memo_test.dart","test/pdf_book/pdf_book_layout_memo_callback_test.dart","test/pdf_book/pdf_book_view_current_page_test.dart","test/test_helpers/book_view_layout_document.dart"]},"sdk":{"frameworkVersion":"3.47.7","frameworkRevision":"abaf9c523780a608bd46686fd5e53740a07077f8","engineRevision":"deb287481e3ce9468f3434937ced4240a70539ca","dartSdkVersion":"3.13.5"},"order":["baseline","candidate"],"settings":{"mode":"profile","scenario":"pdf-book-view","launches":3,"repetitions":5,"pages":1000},"coldDefinition":"fresh application data; OS file cache is not flushed","scenarioNames":["startup.first_content","startup.window_useful","pdf.book_view.open","pdf.book_view.thumbnails_first_image","pdf.book_view.jump_forward","pdf.book_view.jump_backward","pdf.book_view.prepare_reversals","pdf.book_view.rapid_reversals","pdf.book_view.close","pdf.book_view.idle_after_close","windows.native_open_close","queues.depth","pdf.book_view.first_preview_image"],"scenarioStatuses":["compared","compared","compared","compared","compared","compared","compared","compared","compared","compared","unavailable","unavailable","unavailable"],"metricNames":["latencyMs.p50","latencyMs.p95","latencyMs.p99","checkpointsMs.controller_ready.p50","checkpointsMs.controller_ready.p95","checkpointsMs.controller_ready.p99","checkpointsMs.final_image_ready.p50","checkpointsMs.final_image_ready.p95","checkpointsMs.final_image_ready.p99","frames.buildMs.p50","frames.buildMs.p95","frames.buildMs.p99","frames.rasterMs.p50","frames.rasterMs.p95","frames.rasterMs.p99","frames.totalMs.p50","frames.totalMs.p95","frames.totalMs.p99","memory.rssPeakBytes","memory.rssEndBytes.p50","memory.rssDeltaBytes.p50","heap.after.heapUsage.p50","heap.after.externalUsage.p50","imageBudget.after.retainedBytes.p50","imageBudget.after.pendingBytes.p50","imageBudget.after.speculativePendingBytes.p50","imageBudget.after.estimatedBytes.p50","imageBudget.after.processPeakEstimatedBytes.max","resources.cpuAverageCorePercent","resources.treeWorkingSetPeakBytes","resources.treePrivatePeakBytes","resources.handlesPeak","resources.processesPeak","counters.after.activeWork.max","counters.after.openTabs.max","counters.after.flutterViews.max","counters.after.schedulerCallbacks.max"],"encoding":{"metrics":"Rows follow scenarioNames and columns follow metricNames. Null row: scenario has no metrics. Null cell: [null,null,false] (baseline,candidate,available). Two-value cell [baseline,candidate]: available=true. Three-value cell [baseline,candidate,false]: unavailable comparison with at least one observed value. No values are rounded.","derived":"Original delta=candidate-baseline and deltaPercent=delta/baseline*100; unavailable comparisons have both derived fields null; deltaPercent is also null when baseline=0.","latenciesMs":"Per-role rows follow scenarioNames. Values preserve report sample order and durationMs for passed non-warmup samples. Action rows: 15 values (3 launches x 5 repetitions). Startup rows: 3. Empty rows: no measured samples.","counts":"countsPerRolePerPair applies identically to baseline and candidate in every pair; columns follow countColumns."},"countColumns":["measured","warmupExcluded","failures","skipped"],"countsPerRolePerPair":[[3,0,0,0],[3,0,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[15,3,0,0],[0,0,0,3],[0,0,0,3],[0,0,0,3]],"quantileMethod":"nearest-rank: ceil(p * n) - 1, no interpolation","warnings":["p95/p99 עם מעט חזרות מתארים את המדגם בלבד; יש לבדוק את n"],"limitations":["Synthetic 1000-page PDF, not a real scanned/OCR book corpus.","baseline always ran before candidate; order was not reversed.","Compare baseline/candidate within each pair only; raw timings across hosts/platforms/cache states are not comparable.","Profile build with measurement instrumentation, not an uninstrumented release benchmark.","With 15 action samples, nearest-rank p95 and p99 equal the sample maximum.","Passed/comparable validates evidence integrity, not a performance improvement threshold."],"pairs":[{"platform":"Darwin","cacheState":"cold","displayMode":"desktop","job":{"id":138036850101,"name":"Same macOS host (cold, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/job/138036850101","key":"posix_pair"},"artifact":{"id":14868793860,"name":"pdf-pair-macOS-cold-profile","size":2519156,"digest":"sha256:86ffa504cdb781d6c83f6d3a0a4fc1b9292c521c6aac7e2cda3f927603cd1f2e","expires_at":"2026-12-07T22:27:18Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/artifacts/14868793860"},"startedAtEpochMs":1795470813281,"endedAtEpochMs":1795472837314,"hardwareId":"paired-iad20-eo1210-d7bc4cf5-517a-4c40-b5de-6d72b042e04d-9E7398CEC3BC.local-109734a863d14a17989871d65f288c7d","orchestratorCommit":"6f164f49313b3a5325d9e21c1f7718e23abac440","pdfCaseSha256":"ed2a01f19861ac07b1ef454f820ffef9679efe01b5b902fae58c5d01fa9e550e","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[759.846,831.047],[1379.039,2279.147],[1379.039,2279.147],null,null,null,null,null,null,[4.197,4.391],[119.112,99.561],[178.078,146.066],[6.575,6.162],[329.334,617.048],[388.259,690.974],[47.414,68.967],[553.268,721.688],[567.928,736.074],[340819968,343080960],[334413824.0,338460672.0],[122060800.0,125845504.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[43.278150566178645,59.647927666576486],[308543488.0,316243968.0],null,null,[1,1],null,null,null,null],[[302.0,261.0],[1010.0,1532.0],[1010.0,1532.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[56.51256369739329,42.933533291115154],[293617664.0,296550400.0],null,null,[1,1],null,null,null,null],[[142.505,154.936],[253.104,242.494],[253.104,242.494],[101.778,111.102],[183.297,185.218],[183.297,185.218],[142.502,154.934],[253.073,242.491],[253.073,242.491],[5.419,4.699],[21.876,25.511],[29.17,33.577],[2.745,3.132],[7.87,8.741],[10.503,15.969],[16.566,18.089],[39.392,43.956],[90.557,64.359],[455294976,453017600],[433422336.0,442941440.0],[10469376.0,15597568.0],[322553056.0,321096512.0],[89440.0,94816.0],[18007080.0,18007080.0],[0.0,0.0],[0.0,0.0],[18007080.0,18007080.0],[100099208.0,100099208.0],null,[448299008.0,438009856.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[11.0,11.0]],[[444.846,448.893],[499.752,491.59],[499.752,491.59],null,null,null,null,null,null,[1.018,0.728],[6.197,4.272],[11.945,5.911],[1.374,1.24],[3.887,2.672],[9.23,4.075],[11.336,11.141],[21.193,17.408],[25.706,20.104],[454918144,461701120],[424689664.0,427393024.0],[-12091392.0,-7815168.0],[313957088.0,317446000.0],[76640.0,76512.0],[37658000.0,37658000.0],[0.0,0.0],[0.0,0.0],[37658000.0,37658000.0],[100099208.0,100099208.0],null,[437338112.0,442466304.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[290.598,284.839],[472.209,381.806],[472.209,381.806],null,null,null,null,null,null,[3.05,3.411],[7.312,8.531],[10.126,12.373],[2.415,2.548],[6.928,7.407],[8.881,11.674],[9.803,10.045],[25.435,25.63],[38.479,34.654],[472612864,457359360],[446005248.0,448364544.0],[17416192.0,18464768.0],[312502992.0,313834640.0],[91744.0,87008.0],[32011000.0,38008600.0],[33049848.0,24053448.0],[33049848.0,24053448.0],[70068368.0,67062428.0],[100099208.0,100099208.0],null,[450756608.0,458883072.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[1.0,1.0]],[[279.052,254.163],[424.058,416.87],[424.058,416.87],null,null,null,null,null,null,[2.82,2.509],[7.953,6.202],[15.216,10.507],[1.81,1.551],[6.938,5.434],[10.175,8.006],[10.185,7.911],[28.439,23.53],[47.454,39.287],[462372864,463749120],[446693376.0,450592768.0],[2293760.0,4767744.0],[315012512.0,307586496.0],[85088.0,85088.0],[36014160.0,50018080.0],[39056664.0,15037704.0],[39056664.0,15037704.0],[72064884.0,73062104.0],[100099208.0,100099208.0],null,[468533248.0,458850304.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[260.997,254.841],[363.033,380.58],[363.033,380.58],null,null,null,null,null,null,[2.907,2.698],[8.95,7.071],[22.284,10.654],[1.672,1.569],[6.881,6.65],[11.263,13.719],[8.922,8.007],[24.076,26.439],[39.176,41.932],[465567744,462422016],[447135744.0,444825600.0],[1720320.0,-4423680.0],[315239584.0,309695168.0],[81760.0,78944.0],[54021240.0,54021240.0],[0.0,0.0],[0.0,0.0],[55060088.0,64058564.0],[100099208.0,100099208.0],null,[461619200.0,448462848.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[3199.364,3060.076],[3520.365,3331.344],[3520.365,3331.344],null,null,null,null,null,null,[0.911,1.02],[2.973,2.661],[5.196,3.754],[1.519,1.576],[3.661,2.824],[6.155,3.488],[10.316,10.194],[16.329,15.703],[24.098,18.082],[465420288,455540736],[428490752.0,432177152.0],[-16105472.0,-11124736.0],[334351712.0,335705056.0],[112224.0,115680.0],[62027560.0,62027560.0],[0.0,0.0],[0.0,0.0],[62027560.0,62027560.0],[100099208.0,100099208.0],[36.17697406619236,36.315599763888116],[446185472.0,452886528.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[37.128,34.085],[60.056,80.32],[60.056,80.32],null,null,null,null,null,null,[5.478,5.902],[19.528,14.956],[20.368,18.839],[1.537,1.743],[5.147,3.624],[12.627,4.73],[16.595,15.144],[34.065,35.302],[37.362,53.778],[441794560,441417728],[430145536.0,430456832.0],[2031616.0,1703936.0],[316520656.0,313236640.0],[121408.0,105696.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100099208.0,100099208.0],null,null,null,null,null,[0.0,0.0],[0.0,0.0],[1.0,1.0],[13.0,13.0]],[null,null,null,null,null,null,null,null,null,[1.221,1.454],[3.393,2.442],[7.588,4.339],[1.126,1.482],[2.319,2.717],[38.321,10.461],[11.844,13.025],[18.612,18.232],[62.167,36.794],[442580992,438648832],[425672704.0,428097536.0],[311296.0,671744.0],[321464992.0,320816160.0],[127840.0,127712.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100099208.0,100099208.0],[1.5751689428340072,1.8177219954658228],[436699136.0,436092928.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[0.0,0.0]],null,null,null],"latenciesMs":{"baseline":[[1379.039,759.846,660.109],[1010,298,302],[110.028,128.083,187.771,182.929,244.972,125.891,132.162,195.014,253.104,154.697,142.505,119.253,122.14,125.748,174.686],[450.852,413.532,455.34,499.752,437.04,453.929,451.07,428.399,429.446,444.846,442.906,457.773,421.315,400.44,466.118],[331.678,294.88,283.358,318.795,289.498,265.785,322.194,472.209,290.598,269.085,284.937,289.093,359.915,268.026,319.408],[257.769,259.644,298.438,291.831,254.234,294.41,342.433,424.058,284.35,284.805,279.052,258.822,263.523,257.763,274.101],[260.997,363.033,250.588,238.29,287.191,244.313,266.591,320.713,358.3,257.842,251.288,241.136,292.66,258.732,302.74],[3075.625,3184.311,3199.364,3166.269,3379.095,3027.739,3253.102,3024.92,3206.626,3094.007,3245.728,3005.38,3520.365,3373.588,3497.992],[36.714,53.202,50.992,60.056,48.123,50.222,28.947,37.128,38.33,32.576,24.633,30.288,33.09,48.399,33.557],[3003.665,3003.465,3002.333,3012.76,3004.471,3003.813,3002.211,3002.868,3003.253,3004.23,3003.86,3003.738,3003.412,3001.941,3003.415],[],[],[]],"candidate":[[2279.147,730.532,831.047],[1532,261,245],[118.388,242.494,191.907,108.86,147.036,171.924,170.717,154.936,213.307,195.392,156.479,139.183,115.996,151.217,119.356],[458.475,442.334,491.59,420.942,445.027,414.505,464.635,455.876,460.006,458.928,448.893,433.0,460.318,440.331,436.235],[245.203,321.467,381.806,270.813,276.228,354.322,284.839,246.357,294.99,302.94,258.619,273.46,288.223,255.47,286.446],[238.822,327.552,416.87,256.224,253.805,247.524,251.617,293.965,254.163,259.407,243.532,251.654,243.112,259.475,299.018],[243.935,260.435,380.58,274.891,281.578,256.124,338.931,277.582,249.526,253.682,254.841,254.129,241.775,241.455,246.977],[3276.675,3060.076,3052.71,3276.086,2837.059,3039.93,3331.344,2891.519,2808.505,3110.876,3027.925,3285.916,3073.607,3118.773,2841.915],[25.182,30.453,28.872,30.055,25.308,45.89,39.913,80.32,44.664,46.784,34.864,37.3,25.424,34.085,25.942],[3002.874,3003.093,3005.067,3006.104,3003.728,3001.19,3004.196,3002.674,3004.395,3004.1,3003.746,3003.0,3004.511,3003.834,3003.696],[],[],[]]}},{"platform":"Darwin","cacheState":"warm","displayMode":"desktop","job":{"id":138036850778,"name":"Same macOS host (warm, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/job/138036850778","key":"posix_pair"},"artifact":{"id":14871630326,"name":"pdf-pair-macOS-warm-profile","size":1207401,"digest":"sha256:78c9e2eddefb90cda10b0042936b33c8c368bf5c341a602987d29df11f2b73c1","expires_at":"2026-12-07T22:56:15Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/artifacts/14871630326"},"startedAtEpochMs":1795472486813,"endedAtEpochMs":1795474573748,"hardwareId":"paired-sjc22-be112-ef3b994f-6345-45ae-a977-06dd676402ac-06B4665B63A8.local-ada2a28bf8374561a6c41822f8bfb6b3","orchestratorCommit":"6f164f49313b3a5325d9e21c1f7718e23abac440","pdfCaseSha256":"ed2a01f19861ac07b1ef454f820ffef9679efe01b5b902fae58c5d01fa9e550e","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[841.981,692.675],[1013.668,1370.554],[1013.668,1370.554],null,null,null,null,null,null,[5.464,4.89],[91.442,53.904],[92.672,113.548],[9.78,5.799],[103.158,32.101],[124.008,36.878],[51.077,42.096],[178.821,180.54],[276.589,203.187],[349454336,348028928],[345473024.0,344981504.0],[132694016.0,132300800.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[111.88153692733339,78.20898277114549],[312524800.0,348028928.0],null,null,[1,1],null,null,null,null],[[391.0,336.0],[424.0,477.0],[424.0,477.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[223559680.0,244924416.0],null,null,[1,1],null,null,null,null],[[130.982,144.469],[180.031,217.767],[180.031,217.767],[88.199,105.974],[141.172,128.825],[141.172,128.825],[130.98,144.466],[180.028,217.765],[180.028,217.765],[4.652,4.175],[16.125,15.11],[23.018,20.524],[2.484,2.218],[7.638,5.262],[19.097,10.63],[14.975,13.986],[35.073,37.4],[48.979,62.583],[460177408,456474624],[397623296.0,438714368.0],[4489216.0,9420800.0],[321412976.0,320791008.0],[96608.0,90464.0],[18007080.0,18007080.0],[0.0,0.0],[0.0,0.0],[18007080.0,18007080.0],[100099208.0,100099208.0],null,[447578112.0,433340416.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[11.0,11.0]],[[447.365,443.674],[490.327,470.136],[490.327,470.136],null,null,null,null,null,null,[0.796,0.775],[4.568,4.265],[8.536,9.145],[1.26,1.209],[2.927,2.373],[4.722,2.884],[11.131,10.702],[19.321,16.386],[25.888,23.235],[460308480,451461120],[395264000.0,421429248.0],[-12206080.0,-5324800.0],[314593376.0,311095456.0],[76704.0,76512.0],[37658000.0,37658000.0],[0.0,0.0],[0.0,0.0],[37658000.0,37658000.0],[100099208.0,100099208.0],null,[460193792.0,439091200.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[269.508,264.442],[464.978,395.641],[464.978,395.641],null,null,null,null,null,null,[3.442,3.224],[7.774,7.113],[9.663,9.844],[2.192,2.159],[6.284,5.248],[9.256,6.487],[10.091,9.135],[28.343,21.773],[34.072,39.122],[471597056,460079104],[414466048.0,444825600.0],[17645568.0,20955136.0],[319776928.0,308748480.0],[87136.0,86880.0],[42011760.0,54021240.0],[24053448.0,12043968.0],[24053448.0,12043968.0],[70061228.0,66065208.0],[100099208.0,100099208.0],null,[458833920.0,443006976.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[1.0,1.0]],[[266.868,262.861],[1043.294,277.57],[1043.294,277.57],null,null,null,null,null,null,[2.793,2.976],[7.781,6.401],[11.586,7.763],[1.856,1.761],[8.673,6.151],[73.834,7.922],[9.458,8.64],[28.946,22.484],[138.62,39.065],[472399872,475086848],[407699456.0,450953216.0],[1032192.0,3850240.0],[312235136.0,309977440.0],[81888.0,84960.0],[48023640.0,48023640.0],[21021024.0,15037704.0],[21021024.0,15037704.0],[69058944.0,73062104.0],[100099208.0,100099208.0],[37.17111598858249,null,false],[450887680.0,447250432.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[255.366,259.576],[324.556,306.285],[324.556,306.285],null,null,null,null,null,null,[2.87,2.782],[6.732,5.61],[12.454,8.857],[1.755,1.692],[5.592,5.13],[9.73,10.827],[7.906,7.752],[22.176,20.392],[36.772,32.628],[468320256,471859200],[416464896.0,444416000.0],[-3063808.0,-196608.0],[311286496.0,316148272.0],[82272.0,82400.0],[56015680.0,50018080.0],[0.0,15037704.0],[0.0,15037704.0],[59058184.0,61052624.0],[100099208.0,100099208.0],null,[452771840.0,454639616.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[3094.25,3078.928],[3531.127,3558.013],[3531.127,3558.013],null,null,null,null,null,null,[0.882,0.95],[2.699,2.522],[4.264,3.733],[1.522,1.59],[3.19,2.938],[4.632,4.012],[10.386,10.244],[15.192,15.436],[18.184,17.771],[464420864,467419136],[395083776.0,431964160.0],[-13139968.0,-16941056.0],[316850832.0,327349104.0],[90848.0,104416.0],[62027560.0,64022000.0],[0.0,0.0],[0.0,0.0],[62027560.0,64022000.0],[100099208.0,100099208.0],[35.28967076885949,36.4610805230991],[454000640.0,456687616.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[32.802,35.472],[65.661,52.277],[65.661,52.277],null,null,null,null,null,null,[5.342,6.512],[16.513,9.874],[27.601,12.434],[1.555,1.472],[6.398,6.944],[7.75,8.192],[14.354,14.361],[32.297,20.015],[38.439,21.119],[447315968,441991168],[394543104.0,431161344.0],[2015232.0,1736704.0],[318290336.0,317365808.0],[128352.0,127776.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100099208.0,100099208.0],null,[null,432930816.0,false],null,null,[null,1,false],[0.0,0.0],[0.0,0.0],[1.0,1.0],[13.0,13.0]],[null,null,null,null,null,null,null,null,null,[1.065,1.224],[1.999,2.243],[2.669,3.742],[1.102,1.191],[2.07,2.036],[2.525,2.483],[11.96,12.778],[16.016,15.937],[23.939,20.517],[446038016,440909824],[388120576.0,425803776.0],[671744.0,671744.0],[327929824.0,321734624.0],[159072.0,136544.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100099208.0,100099208.0],[1.3772108674114423,1.3957187540726725],[446038016.0,440811520.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[0.0,0.0]],null,null,null],"latenciesMs":{"baseline":[[841.981,796.543,1013.668],[336,391,424],[138.561,125.827,158.84,130.982,158.065,159.481,153.145,108.164,125.507,92.668,180.031,160.815,130.924,110.231,89.623],[447.365,434.378,450.261,433.408,473.374,447.632,436.203,439.973,490.327,429.068,439.103,435.837,451.456,456.037,458.099],[264.849,251.171,334.442,290.907,464.978,285.137,269.508,250.42,252.422,268.657,304.206,275.26,240.429,287.625,262.793],[263.214,268.286,267.743,281.215,260.874,241.856,244.242,243.072,244.515,244.314,1043.294,290.097,270.197,266.868,269.109],[311.124,244.883,273.28,290.546,324.556,243.7,252.256,241.603,255.366,239.084,254.561,296.196,260.145,248.175,277.367],[3094.25,3053.014,3065.828,3094.387,3378.332,3531.127,3029.996,3255.237,3030.164,3112.202,2823.649,2800.74,3279.691,3358.3,2815.435],[37.846,32.099,28.205,58.386,65.661,36.613,41.16,28.844,26.233,28.045,32.055,37.925,29.011,33.847,32.802],[3003.516,3002.527,3005.59,3002.934,3001.296,3003.811,3001.849,3003.423,3003.805,3003.217,3003.941,3002.841,3001.687,3004.237,3004.572],[],[],[]],"candidate":[[452.47,1370.554,692.675],[231,477,336],[125.927,217.767,175.08,113.834,138.419,169.393,146.182,158.409,117.5,108.933,145.319,94.364,144.469,144.739,121.756],[470.136,420.421,431.491,465.778,450.661,449.36,417.239,460.924,422.922,445.376,439.511,463.291,418.079,430.333,443.674],[247.832,395.641,320.488,249.535,265.586,249.943,268.051,251.002,257.157,270.618,264.442,260.492,243.321,292.21,275.523],[257.997,261.392,262.861,270.594,271.887,242.844,243.78,276.77,258.555,263.38,277.57,257.031,265.253,273.817,253.459],[306.285,285.45,238.776,259.576,294.59,265.859,259.542,266.097,253.3,269.848,243.561,251.116,238.389,263.906,252.869],[2970.831,3284.176,2821.898,3558.013,3258.329,3306.908,3078.928,3112.584,2823.756,3305.349,3029.102,2839.787,3335.486,3061.515,3051.62],[27.926,35.472,35.617,44.232,33.61,29.481,35.822,30.634,23.541,38.7,52.277,35.706,39.783,35.096,32.411],[3003.405,3002.852,3002.929,3003.773,3003.363,3003.855,3004.356,3003.865,3003.105,3006.33,3005.909,3003.751,3005.86,3004.427,3004.629],[],[],[]]}},{"platform":"Linux","cacheState":"cold","displayMode":"xvfb","job":{"id":138036850223,"name":"Same Linux host (cold, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/job/138036850223","key":"posix_pair"},"artifact":{"id":14870713261,"name":"pdf-pair-Linux-cold-profile","size":2984443,"digest":"sha256:254354d15ae8d33d05f18d2285b8b1579eed83d8b3a414ad1dde4b58cc1a0d02","expires_at":"2026-12-07T22:54:31Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/artifacts/14870713261"},"startedAtEpochMs":1795470538692,"endedAtEpochMs":1795474471339,"hardwareId":"paired-7aca6fd57d22-0da325bf64164ef39207e65a24c6ca67","orchestratorCommit":"6f164f49313b3a5325d9e21c1f7718e23abac440","pdfCaseSha256":"2ff0abcc40014f70edfe865cdf2375e982b1d65c390e545bd918ff5e9ee186d8","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[6253.479,6272.872],[9907.035,7597.793],[9907.035,7597.793],null,null,null,null,null,null,[1.068,3.439],[120.136,119.602],[123.349,119.611],[1084.081,1076.096],[1320.397,1300.303],[1936.22,1307.222],[1418.465,1420.208],[3029.964,2544.139],[3365.156,3470.819],[561053696,539045888],[542334976.0,530321408.0],[207675392.0,196616192.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[387.52477224291744,394.6639254909893],[560295936.0,532238336.0],null,null,[1,1],null,null,null,null],[[2618.0,2639.0],[4972.0,2644.0],[4972.0,2644.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[396.01913601054935,397.3510285077935],[490262528.0,465793024.0],null,null,[1,1],null,null,null,null],[[6482.749,6484.526],[6705.461,6598.885],[6705.461,6598.885],[3224.398,3221.91],[3427.701,3266.31],[3427.701,3266.31],[6482.745,6484.522],[6705.459,6598.882],[6705.459,6598.882],[7.594,6.548],[26.293,20.589],[32.227,25.094],[1589.508,1586.766],[1683.65,1693.583],[1685.169,1734.343],[2987.216,2990.938],[3277.151,3282.122],[3281.149,3339.071],[780124160,751083520],[751661056.0,711413760.0],[11378688.0,12324864.0],[290836352.0,290833280.0],[101856.0,101856.0],[24004680.0,24004680.0],[6021984.0,6021984.0],[6021984.0,6021984.0],[30026664.0,30026664.0],[100093964.0,100093964.0],[395.18304624618196,395.0190600837374],[778813440.0,750604288.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[8868.349,8874.841],[8931.615,8976.814],[8931.615,8976.814],null,null,null,null,null,null,[5.039,5.118],[15.274,10.667],[15.794,13.669],[1682.664,1682.464],[1702.317,1706.131],[1708.46,1712.73],[3114.008,3117.425],[3392.113,3393.133],[3410.79,3413.939],[781332480,750161920],[735350784.0,683859968.0],[-3379200.0,-4636672.0],[295976640.0,293170240.0],[110688.0,110688.0],[30487264.0,30487264.0],[0.0,0.0],[0.0,0.0],[30487264.0,30487264.0],[100093964.0,100093964.0],[396.0361280155697,395.8852878439649],[781107200.0,749740032.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[6309.403,6321.485],[6384.296,6361.067],[6384.296,6361.067],null,null,null,null,null,null,[8.91,9.507],[11.034,11.951],[11.034,11.951],[1686.493,1691.097],[1699.694,1717.03],[1699.694,1717.03],[3348.764,3350.471],[3373.237,3394.403],[3373.237,3394.403],[777748480,745934848],[748646400.0,701419520.0],[12066816.0,14643200.0],[295226176.0,295220288.0],[117728.0,117728.0],[57269672.0,57269672.0],[12043968.0,12043968.0],[12043968.0,12043968.0],[69313640.0,69313640.0],[100093964.0,100093964.0],[395.6923241306225,395.7035651777099],[777334784.0,745250816.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[5554.593,5549.473],[6982.602,6994.199],[6982.602,6994.199],null,null,null,null,null,null,[2.506,2.3],[4.51,2.5],[4.51,2.5],[1464.66,1474.269],[1569.046,1563.545],[1569.046,1563.545],[2959.384,2981.396],[3040.912,3032.352],[3040.912,3032.352],[777682944,746528768],[748384256.0,702373888.0],[15298560.0,15523840.0],[297149248.0,297103296.0],[117856.0,117600.0],[56015680.0,56015680.0],[15037704.0,15037704.0],[15037704.0,15037704.0],[71053384.0,71053384.0],[100093964.0,100093964.0],[396.11713130952637,395.8645437584073],[777326592.0,746119168.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[3807.893,3813.403],[3868.968,3842.164],[3868.968,3842.164],null,null,null,null,null,null,[4.203,4.117],[5.908,4.117],[5.908,4.117],[1387.517,1400.812],[1404.211,1400.812],[1404.211,1400.812],[2770.763,2790.506],[2800.25,2790.506],[2800.25,2790.506],[771670016,741269504],[749744128.0,704708608.0],[7827456.0,7213056.0],[300246528.0,308809280.0],[127200.0,152544.0],[54021240.0,54021240.0],[12043968.0,12043968.0],[12043968.0,12043968.0],[66065208.0,66065208.0],[100093964.0,100093964.0],[396.5059686725647,396.29811695757525],[768708608.0,740638720.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[51436.411,51582.267],[51729.035,52915.137],[51729.035,52915.137],null,null,null,null,null,null,[2.471,2.454],[6.723,7.343],[14.472,10.099],[1446.307,1449.743],[1472.372,1476.83],[1481.696,1484.922],[2895.396,2902.182],[3212.275,3222.035],[3237.736,3246.456],[780931072,761114624],[758210560.0,737722368.0],[19652608.0,35086336.0],[297160320.0,297153664.0],[118368.0,118368.0],[72028320.0,72028320.0],[0.0,0.0],[0.0,0.0],[72028320.0,72028320.0],[100093964.0,100093964.0],[395.15002941979924,395.03964529513365],[780308480.0,760143872.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[1093.657,1104.898],[1136.856,1131.214],[1136.856,1131.214],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[774139904,747048960],[746328064.0,724402176.0],[2670592.0,2416640.0],[309543936.0,309519808.0],[148512.0,148576.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100093964.0,100093964.0],[397.4009972999856,397.389896701944],[771059712.0,743821312.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[13.0,13.0]],[null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[776040448,751443968],[750456832.0,728891392.0],[2576384.0,2576384.0],[328371776.0,328361856.0],[234400.0,234400.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100093964.0,100093964.0],[395.2012762051729,395.2837225486195],[775647232.0,750743552.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[1.0,1.0]],null,null,null],"latenciesMs":{"baseline":[[4551.352,9907.035,6253.479],[355,4972,2618],[6472.375,6471.458,6705.461,6493.029,6509.119,6492.293,6444.432,6495.943,6411.239,6434.964,6496.629,6482.749,6480.398,6498.797,6467.032],[8905.803,8857.865,8931.615,8916.91,8900.996,8909.562,8803.977,8851.02,8831.296,8850.068,8928.281,8868.349,8829.921,8850.212,8872.447],[6349.752,6309.403,6372.992,6315.535,6384.296,6340.13,6311.803,6310.656,6267.172,6294.329,6307.277,6302.57,6264.16,6285.69,6274.654],[5490.116,6965.408,5569.689,6982.602,5559.266,5565.924,5553.052,5532.563,5529.109,5545.112,5554.593,5537.04,6965.828,5532.215,6954.645],[3802.761,3807.313,3807.893,3835.72,3822.941,3868.968,3797.381,3843.592,3789.949,3797.507,3793.717,3829.344,3809.91,3798.041,3812.232],[51394.783,51389.333,51626.555,51473.849,51490.897,51729.035,51617.24,51437.216,51293.919,51436.411,51498.217,51319.425,51380.213,51313.2,51375.789],[1090.109,1083.155,1081.569,1136.856,1084.296,1096.794,1111.668,1101.923,1081.065,1093.657,1100.849,1098.164,1087.32,1090.152,1113.738],[3005.333,3002.835,3001.928,3002.74,3009.707,3002.865,3002.514,3014.526,3002.601,3010.597,3013.954,3002.192,3001.423,3004.9,3004.458],[],[],[]],"candidate":[[7597.793,6262.352,6272.872],[1611,2639,2644],[6418.965,6484.526,6472.7,6449.104,6458.091,6456.102,6598.885,6438.406,6486.556,6509.987,6491.91,6525.332,6518.429,6508.865,6483.017],[8874.841,8866.411,8830.86,8836.517,8865.91,8867.608,8976.814,8822.943,8942.423,8894.396,8880.913,8865.085,8928.816,8905.917,8932.598],[6269.331,6335.352,6324.336,6271.577,6321.485,6288.04,6361.067,6295.079,6315.593,6353.993,6309.75,6347.231,6333.635,6266.366,6326.328],[5523.485,5544.49,5525.458,5505.824,5572.859,5559.039,5546.195,5534.062,5593.663,5594.453,6994.199,5500.587,5591.987,5549.473,5562.144],[3787.457,3813.403,3792.213,3804.341,3824.921,3838.654,3813.966,3809.357,3820.524,3811.653,3842.164,3830.987,3817.302,3810.406,3803.774],[51351.611,51465.089,51570.026,51381.415,51546.629,52117.356,51677.464,52915.137,51582.267,51727.08,51615.155,51457.107,51459.409,51863.65,51652.381],[1101.059,1107.739,1077.178,1105.683,1112.684,1110.07,1094.84,1083.394,1091.513,1106.656,1109.745,1131.214,1087.055,1104.114,1104.898],[3001.805,3002.911,3007.4,3009.988,3001.74,3002.805,3011.674,3002.649,3002.934,3002.914,3002.605,3002.569,3001.93,3002.603,3001.915],[],[],[]]}},{"platform":"Linux","cacheState":"warm","displayMode":"xvfb","job":{"id":138036850095,"name":"Same Linux host (warm, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/job/138036850095","key":"posix_pair"},"artifact":{"id":14873717616,"name":"pdf-pair-Linux-warm-profile","size":1727912,"digest":"sha256:f1305d834204f9d14af3b4622f7d617c2358bf4d1edecb8892829c33e1b02410","expires_at":"2026-12-07T23:39:39Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/artifacts/14873717616"},"startedAtEpochMs":1795470572227,"endedAtEpochMs":1795477178590,"hardwareId":"paired-cb9cfe791359-4c4891c6ef0f42f188fb102806fc2966","orchestratorCommit":"6f164f49313b3a5325d9e21c1f7718e23abac440","pdfCaseSha256":"2ff0abcc40014f70edfe865cdf2375e982b1d65c390e545bd918ff5e9ee186d8","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[11423.382,12732.722],[11423.626,14238.299],[11423.626,14238.299],null,null,null,null,null,null,[4.019,1.155],[147.303,152.226],[147.303,152.678],[1532.791,1411.898],[1770.871,1715.307],[1779.6,1761.132],[2959.435,2910.934],[4417.356,4368.777],[4450.726,4576.112],[538001408,539344896],[535814144.0,538349568.0],[201338880.0,204017664.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[391.2197533154386,392.060420195595],[537362432.0,533229568.0],null,null,[1,1],null,null,null,null],[[5081.0,6361.0],[6448.0,6424.0],[6448.0,6424.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[394.4926255693369,395.51122687899255],[485388288.0,485838848.0],null,null,[1,1],null,null,null,null],[[8051.487,7908.758],[8497.5,8168.851],[8497.5,8168.851],[3826.531,3735.696],[4281.719,4023.125],[4281.719,4023.125],[8051.483,7908.751],[8497.497,8168.848],[8497.497,8168.848],[26.036,30.415],[47.818,47.177],[47.818,47.177],[1854.699,1838.726],[2063.358,1860.012],[2063.358,1860.012],[3294.39,3281.925],[3913.397,3304.149],[3913.397,3304.149],[774881280,786612224],[720478208.0,723886080.0],[9940992.0,176128.0],[289768288.0,289742336.0],[98720.0,98720.0],[24004680.0,24004680.0],[6021984.0,6021984.0],[6021984.0,6021984.0],[30026664.0,30026664.0],[100093964.0,100093964.0],[393.20714356217786,390.88657474384036],[774492160.0,785887232.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[11649.496,11482.01],[11726.588,11643.653],[11726.588,11643.653],null,null,null,null,null,null,[11.948,11.306],[16.007,16.473],[22.831,18.243],[2188.773,1840.468],[2254.277,2250.863],[2286.09,2253.396],[4072.547,3641.127],[4123.195,4084.57],[4436.25,4092.606],[772096000,786534400],[718524416.0,710246400.0],[3829760.0,10612736.0],[293207040.0,293169280.0],[110752.0,110752.0],[30487264.0,30487264.0],[0.0,0.0],[0.0,0.0],[30487264.0,30487264.0],[100093964.0,100093964.0],[393.738284717997,393.8298505164037],[771608576.0,785903616.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[8258.842,8142.706],[8286.797,8296.121],[8286.797,8296.121],null,null,null,null,null,null,[6.886,6.76],[16.265,13.322],[16.453,14.888],[2158.078,2161.019],[2223.454,2203.286],[2226.999,2208.521],[4350.189,4299.086],[4382.629,4368.842],[4390.519,4370.741],[768049152,770953216],[718053376.0,707735552.0],[14651392.0,12599296.0],[295268960.0,295245056.0],[117792.0,117792.0],[57269672.0,57269672.0],[12043968.0,12043968.0],[12043968.0,12043968.0],[69313640.0,69313640.0],[100093964.0,100093964.0],[393.7755338832447,393.71453087284806],[767582208.0,770465792.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[7513.874,7182.641],[9471.471,9138.628],[9471.471,9138.628],null,null,null,null,null,null,[3.335,5.32],[8.888,9.222],[8.888,9.222],[1920.041,1897.469],[2243.88,1926.027],[2243.88,1926.027],[3816.998,3751.947],[4128.075,3816.349],[4128.075,3816.349],[767602688,763875328],[718659584.0,709607424.0],[16777216.0,17113088.0],[297169408.0,297148096.0],[117664.0,117664.0],[56015680.0,56015680.0],[15037704.0,15037704.0],[15037704.0,15037704.0],[71053384.0,71053384.0],[100093964.0,100093964.0],[381.90189693343405,393.8624185475981],[767217664.0,763502592.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[5057.361,4930.374],[5341.483,5282.643],[5341.483,5282.643],null,null,null,null,null,null,[6.293,null,false],[6.293,null,false],[6.293,null,false],[1809.374,null,false],[1809.374,null,false],[1809.374,null,false],[3606.504,null,false],[3606.504,null,false],[3606.504,null,false],[757981184,758513664],[714612736.0,704131072.0],[7340032.0,7204864.0],[328834880.0,328779840.0],[231072.0,231200.0],[54021240.0,54021240.0],[12043968.0,12043968.0],[12043968.0,12043968.0],[66065208.0,66065208.0],[100093964.0,100093964.0],[385.9303972878415,391.9035260310679],[755249152.0,757911552.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[67139.916,66511.116],[67495.844,67521.329],[67495.844,67521.329],null,null,null,null,null,null,[4.629,3.941],[11.81,11.305],[21.663,17.389],[1884.599,1862.097],[1935.848,1940.287],[2189.73,2138.163],[3780.936,3754.559],[4168.08,4155.235],[4248.396,4422.79],[786464768,785424384],[753860608.0,755318784.0],[40083456.0,34484224.0],[301379328.0,297175744.0],[151584.0,118432.0],[72028320.0,72028320.0],[0.0,0.0],[0.0,0.0],[72028320.0,72028320.0],[100093964.0,100093964.0],[390.8062055273387,389.65134447178855],[787681280.0,784760832.0],null,null,[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[1492.749,1463.559],[1542.503,1750.948],[1542.503,1750.948],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[773767168,782368768],[740507648.0,751054848.0],[2686976.0,2805760.0],[313784832.0,309598144.0],[181792.0,148768.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100093964.0,100093964.0],[395.4788390590717,381.44579930709796],[773234688.0,778821632.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[13.0,13.0]],[null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[775548928,784248832],[744988672.0,740487168.0],[2576384.0,-9216000.0],[326981504.0,315854336.0],[229536.0,175712.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100093964.0,100093964.0],[392.7504072763523,389.1340078046024],[775155712.0,785760256.0],null,null,[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[1.0,1.0]],null,null,null],"latenciesMs":{"baseline":[[11423.626,10000.176,11423.382],[5081,2152,6448],[8011.104,8079.287,8051.487,8081.181,8035.779,8040.115,8015.24,8497.5,7978.434,8012.607,8061.548,8052.306,8142.449,8057.548,7996.051],[11716.118,11689.178,11726.588,11673.203,11650.813,11618.14,11587.05,11631.093,11616.258,11586.475,11720.254,11610.957,11619.729,11649.496,11666.442],[8274.72,8244.023,8274.936,8270.118,8228.456,8201.366,8258.842,8212.438,8253.446,8273.929,8276.77,8272.106,8238.313,8241.969,8286.797],[7629.121,7562.634,7268.019,7272.917,7253.311,7588.49,7530.967,7429.23,7267.953,7241.57,7513.874,9471.471,7568.844,9454.797,7287.342],[5012.49,5038.502,5334.043,5341.483,5057.361,5081.134,4971.126,5167.756,5290.883,5128.546,4993.411,4977.492,4982.407,5056.595,5315.868],[67135.256,67119.37,67143.02,67109.82,67495.844,67224.642,67320.543,67118.493,66967.257,67242.969,67139.916,67089.22,67057.667,67247.301,67187.987],[1442.386,1477.613,1477.965,1493.872,1529.913,1494.029,1492.749,1542.503,1497.49,1490.055,1538.585,1455.172,1498.134,1460.78,1464.713],[3002.9,3002.886,3001.641,3002.696,3001.62,3002.082,3889.318,3002.804,3002.694,3000.88,3001.888,3001.884,3001.886,3001.369,3002.389],[],[],[]],"candidate":[[12732.722,14238.299,11112.089],[6424,5003,6361],[8040.639,8064.267,8006.764,7966.617,8020.472,7871.083,7863.09,7908.758,7848.421,7861.525,7833.145,7856.926,7842.21,8164.011,8168.851],[11616.043,11625.228,11624.159,11615.704,11643.653,11484.995,11482.01,11462.929,11443.729,11438.042,11499.681,11461.821,11419.203,11409.766,11448.394],[8241.269,8254.769,8264.912,8249.041,8296.121,8119.944,8128.683,8164.728,8129.319,8161.897,8142.706,8123.634,8105.933,8121.663,8110.003],[7287.092,7265.472,7224.67,7270.066,9138.628,7126.313,7182.641,7180.417,7185.637,7172.817,7207.097,7163.495,7049.295,7072.559,7178.587],[4966.155,4985.471,5067.253,5006.071,5052.417,5282.643,4897.883,4922.595,4919.66,4887.607,4914.374,4958.811,4904.275,4899.125,4930.374],[67478.518,67485.609,67342.784,66996.029,67521.329,66097.837,66753.614,66776.5,66511.116,66446.203,66448.464,66190.133,66187.58,66144.42,66067.103],[1458.476,1496.441,1463.559,1750.948,1573.647,1421.934,1447.755,1409.972,1574.766,1442.902,1489.858,1429.847,1462.583,1472.463,1515.095],[3002.88,3002.001,3002.887,3002.664,3001.886,3002.274,3002.942,3001.953,3002.325,3001.972,3001.938,3002.624,3002.118,3002.861,3002.876],[],[],[]]}},{"platform":"Windows","cacheState":"cold","displayMode":"desktop","job":{"id":138036850056,"name":"Same Windows host (cold, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/job/138036850056","key":"pair"},"artifact":{"id":14868053444,"name":"pdf-pair-cold-profile","size":2478046,"digest":"sha256:e8f6169b68723b183eadfd2a79539129b780733fe707a49698a70d2824cf7883","expires_at":"2026-12-07T22:23:49Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/artifacts/14868053444"},"startedAtEpochMs":1795470528847,"endedAtEpochMs":1795472629207,"hardwareId":"paired-runnervmbpeip-ef258118b38c43a4bf0c91d2d9cd0f6b","orchestratorCommit":"6f164f49313b3a5325d9e21c1f7718e23abac440","pdfCaseSha256":"2a0611b82c4f3c323a0d125b0834f52ae5af8db7d5fd378c8ee0965bb109e2d6","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[489.575,460.879],[602.502,534.005],[602.502,534.005],null,null,null,null,null,null,[4.152,4.242],[44.317,62.321],[101.267,74.164],[17.711,21.643],[159.791,101.319],[165.306,108.976],[62.003,53.275],[192.17,122.961],[207.444,131.135],[344477696,336453632],[338694144.0,333877248.0],[126808064.0,121769984.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[232.43801652892563,228.76381215469613],[337010688.0,331632640.0],[330444800.0,326025216.0],[604,604],[1,1],null,null,null,null],[[229.0,291.0],[436.0,333.0],[436.0,333.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[255139840.0,238714880.0],[239362048.0,222162944.0],[530,514],[1,1],null,null,null,null],[[98.188,99.257],[144.892,157.75],[144.892,157.75],[74.954,73.409],[110.911,98.04],[110.911,98.04],[98.185,99.255],[144.89,157.747],[144.89,157.747],[3.538,4.443],[10.096,11.186],[14.099,12.584],[2.179,2.197],[4.638,3.768],[5.869,5.83],[8.172,8.16],[16.172,20.051],[24.61,23.663],[399351808,401362944],[388104192.0,391778304.0],[18558976.0,25088000.0],[307641712.0,305556336.0],[80448.0,75200.0],[16012640.0,5997600.0],[12017484.0,27040044.0],[12017484.0,27040044.0],[28030124.0,33037644.0],[100446704.0,100446704.0],null,[399335424.0,372891648.0],[384040960.0,351416320.0],[605,594],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[11.0,11.0]],[[407.77,398.058],[427.384,424.855],[427.384,424.855],null,null,null,null,null,null,[0.552,0.551],[3.754,3.801],[5.039,5.82],[1.807,1.721],[6.955,3.725],[9.373,7.724],[3.744,3.555],[10.072,8.869],[11.453,11.09],[404082688,404611072],[394534912.0,395735040.0],[-344064.0,237568.0],[315419328.0,315518656.0],[76160.0,76160.0],[34490424.0,34490424.0],[0.0,0.0],[0.0,0.0],[34490424.0,34490424.0],[100446704.0,100446704.0],null,[407900160.0,402550784.0],[388898816.0,383385600.0],[605,615],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[281.59,339.262],[388.652,512.762],[388.652,512.762],null,null,null,null,null,null,[2.118,2.062],[3.631,3.74],[4.699,6.304],[2.485,2.484],[8.271,8.641],[21.662,26.796],[5.55,5.587],[13.751,16.125],[25.322,31.295],[487354368,488472576],[454791168.0,452907008.0],[57540608.0,51970048.0],[319855008.0,327352064.0],[91008.0,100864.0],[10000760.0,10000760.0],[66065208.0,66065208.0],[66065208.0,66065208.0],[76065968.0,76065968.0],[100446704.0,100446704.0],null,[491044864.0,481992704.0],[469798912.0,463421440.0],[612,617],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[1.0,1.0]],[[303.702,294.293],[356.681,400.419],[356.681,400.419],null,null,null,null,null,null,[1.943,1.864],[3.047,2.769],[4.123,5.016],[2.003,2.056],[5.555,4.017],[21.27,19.258],[4.899,4.871],[9.737,9.336],[23.884,23.364],[509628416,514457600],[461950976.0,447352832.0],[36941824.0,24756224.0],[325650432.0,319534528.0],[92032.0,83328.0],[26013400.0,46014920.0],[51066144.0,27047184.0],[51066144.0,27047184.0],[73062104.0,72028320.0],[100446704.0,100446704.0],null,[504344576.0,496463872.0],[482496512.0,476844032.0],[610,618],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[262.72,308.724],[308.706,385.415],[308.706,385.415],null,null,null,null,null,null,[1.807,1.754],[2.852,2.992],[3.924,5.46],[1.838,1.934],[3.494,4.326],[9.806,15.644],[4.52,4.634],[6.751,8.823],[14.44,21.78],[486916096,506277888],[454979584.0,453898240.0],[14426112.0,21499904.0],[317980384.0,310194112.0],[81408.0,77696.0],[40017320.0,42026040.0],[15037704.0,21005880.0],[15037704.0,21005880.0],[55060088.0,55060088.0],[100446704.0,100446704.0],null,[514871296.0,507043840.0],[495562752.0,488202240.0],[610,616],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[3054.639,3068.72],[3085.918,3096.539],[3085.918,3096.539],null,null,null,null,null,null,[0.583,0.567],[1.428,1.368],[2.039,1.855],[2.579,2.507],[7.823,6.163],[11.4,11.531],[4.525,4.468],[10.478,9.263],[14.292,14.221],[469209088,464314368],[441798656.0,445624320.0],[-3047424.0,-1318912.0],[317130976.0,335913024.0],[80768.0,97664.0],[62027560.0,62027560.0],[0.0,0.0],[0.0,0.0],[62027560.0,62027560.0],[100446704.0,100446704.0],[72.47951537694402,65.94562789213339],[464633856.0,466771968.0],[446238720.0,446701568.0],[610,621],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[27.334,27.208],[29.06,28.47],[29.06,28.47],null,null,null,null,null,null,[1.735,1.72],[4.819,4.74],[4.821,4.776],[1.222,1.256],[1.466,1.586],[1.655,1.843],[4.829,4.858],[7.524,7.539],[7.722,8.044],[456335360,460804096],[438673408.0,443482112.0],[2502656.0,-466944.0],[340824096.0,328270464.0],[132480.0,95360.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100446704.0,100446704.0],null,[null,441647104.0,false],[null,422260736.0,false],[null,606,false],[null,1,false],[0.0,0.0],[0.0,0.0],[1.0,1.0],[12.0,12.0]],[null,null,null,null,null,null,null,null,null,[0.85,0.869],[0.975,0.984],[1.187,1.003],[1.28,1.287],[1.44,1.419],[1.512,1.65],[3.508,3.356],[4.146,4.15],[4.262,4.47],[453095424,454479872],[365641728.0,370180096.0],[-68173824.0,-68395008.0],[309758656.0,341546432.0],[81152.0,120704.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100446704.0,100446704.0],[0.4717045859977495,0.16896001730150575],[452702208.0,454086656.0],[435466240.0,434900992.0],[603,618],[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[0.0,0.0]],null,null,null],"latenciesMs":{"baseline":[[602.502,486.468,489.575],[436,226,229],[95.994,96.368,97.927,86.062,95.956,99.016,98.188,114.718,99.058,99.023,133.74,93.04,144.892,96.919,98.25],[404.079,412.639,406.697,405.135,410.228,406.882,410.383,395.498,393.437,407.815,408.445,417.788,407.77,427.384,402.71],[355.495,386.168,388.652,355.772,261.252,277.73,387.686,281.59,279.977,260.104,278.68,262.658,274.165,290.198,369.602],[356.681,312.475,296.14,338.354,308.831,303.702,305.629,256.744,308.572,281.781,273.676,262.363,260.988,260.561,340.433],[278.141,240.681,245.031,308.501,260.753,246.12,308.706,274.801,261.421,257.62,259.813,262.72,278.593,275.675,305.288],[3085.918,3085.771,3085.539,2835.15,2820.257,2820.092,3067.838,3054.639,2820.643,3084.375,2852.198,3066.29,3050.307,3050.382,3068.543],[27.26,23.666,25.178,29.06,28.65,27.927,27.334,28.791,27.529,27.734,26.643,27.464,25.381,26.638,26.2],[3000.463,3000.906,3001.759,3000.97,3001.545,3001.783,3001.587,3001.737,3001.094,3000.46,3001.782,3001.01,3001.355,3001.29,3001.92],[],[],[]],"candidate":[[534.005,460.879,454.221],[333,285,291],[95.709,143.968,104.705,114.85,113.699,157.75,88.495,96.881,113.338,99.257,85.607,95.846,100.34,95.108,95.372],[424.855,398.058,408.248,394.94,396.044,380.445,406.446,394.213,397.728,393.828,407.036,381.755,400.473,408.111,409.274],[339.262,399.306,262.185,354.512,296.689,436.224,294.874,387.437,322.405,245.329,345.091,384.413,512.762,292.465,276.964],[294.293,280.425,245.909,325.16,286.9,244.745,400.419,339.436,339.464,308.819,250.708,260.751,244.486,306.906,370.183],[260.637,336.428,324.368,308.724,318.635,260.418,293.492,260.418,339.748,259.394,308.842,307.082,260.388,324.098,385.415],[3084.733,3068.72,3096.539,3070.41,3053.745,3068.465,3068.574,3068.209,3068.267,3082.267,3083.103,3037.414,2805.322,3068.777,3070.05],[27.806,27.462,26.289,27.59,27.116,28.47,26.217,26.594,27.243,27.597,28.317,26.549,27.088,27.053,27.208],[3001.149,3000.768,3001.102,3001.002,3001.742,3001.982,3001.056,3001.855,3002.204,3002.066,3001.956,3001.44,3001.992,3001.659,3001.503],[],[],[]]}},{"platform":"Windows","cacheState":"warm","displayMode":"desktop","job":{"id":138036850217,"name":"Same Windows host (warm, profile)","conclusion":"success","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/job/138036850217","key":"pair"},"artifact":{"id":14869057667,"name":"pdf-pair-warm-profile","size":1195255,"digest":"sha256:3ca4a86d5c3e350d37b6ee3b9ad859104a3e7659b8e5a5535aa12229a3fa7c7e","expires_at":"2026-12-07T22:35:20Z","url":"https://github.com/Otzaria/otzaria/actions/runs/45268641522/artifacts/14869057667"},"startedAtEpochMs":1795470555259,"endedAtEpochMs":1795473320150,"hardwareId":"paired-runnervmbpeip-8ae8c95543bf427b8f952bdf57fe3fa7","orchestratorCommit":"6f164f49313b3a5325d9e21c1f7718e23abac440","pdfCaseSha256":"2a0611b82c4f3c323a0d125b0834f52ae5af8db7d5fd378c8ee0965bb109e2d6","status":"passed","comparable":true,"comparisonReasons":[],"metrics":[[[596.854,606.115],[682.288,641.971],[682.288,641.971],null,null,null,null,null,null,[4.643,5.716],[55.183,53.152],[66.692,63.004],[28.131,22.764],[119.047,132.439],[218.334,145.151],[82.928,91.861],[235.303,158.715],[244.11,174.727],[339173376,334393344],[337649664.0,332173312.0],[126828544.0,121401344.0],null,null,[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[219.7265625,255.81395348837208],[317313024.0,327933952.0],[318631936.0,325332992.0],[600,591],[1,1],null,null,null,null],[[366.0,385.0],[378.0,419.0],[378.0,419.0],null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,[239046656.0,246763520.0],[231743488.0,234389504.0],[504,516],[1,1],null,null,null,null],[[93.321,94.187],[142.067,132.37],[142.067,132.37],[60.583,54.641],[97.401,87.614],[97.401,87.614],[93.318,94.183],[142.064,132.366],[142.064,132.366],[4.637,4.753],[9.026,11.907],[13.524,15.155],[2.528,2.805],[6.81,7.468],[14.693,20.799],[9.082,10.707],[19.336,20.831],[28.785,26.266],[403148800,407347200],[391520256.0,393502720.0],[21381120.0,22417408.0],[307750624.0,308910720.0],[80768.0,82560.0],[4003160.0,5997600.0],[30031704.0,27040044.0],[30031704.0,27040044.0],[34034864.0,34034864.0],[100359488.0,100632288.0],null,[384966656.0,398991360.0],[366649344.0,381976576.0],[599,595],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[11.0,11.0]],[[404.078,413.873],[433.445,435.466],[433.445,435.466],null,null,null,null,null,null,[0.632,0.847],[5.138,6.013],[5.627,6.541],[2.223,2.523],[9.22,7.418],[12.192,13.022],[4.274,4.889],[12.255,11.667],[14.782,18.286],[406290432,405934080],[395743232.0,397139968.0],[-425984.0,-2191360.0],[314164480.0,332022464.0],[76160.0,76160.0],[34490424.0,34490424.0],[0.0,0.0],[0.0,0.0],[34490424.0,34490424.0],[100359488.0,100632288.0],null,[405749760.0,405204992.0],[390705152.0,387956736.0],[606,606],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[521.811,565.562],[646.572,612.442],[646.572,612.442],null,null,null,null,null,null,[1.763,1.976],[4.412,4.61],[6.156,5.822],[3.265,3.516],[19.416,21.878],[31.439,35.196],[6.906,7.969],[28.154,30.764],[38.035,47.28],[481648640,487174144],[450760704.0,458092544.0],[52297728.0,58757120.0],[325286880.0,321712768.0],[100736.0,104480.0],[10000760.0,10000760.0],[66065208.0,66065208.0],[66065208.0,66065208.0],[76065968.0,76065968.0],[100359488.0,100632288.0],[null,375.27292576419217,false],[481464320.0,482947072.0],[466079744.0,466808832.0],[614,608],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,1.0]],[[273.125,291.51],[414.388,396.083],[414.388,396.083],null,null,null,null,null,null,[2.238,2.41],[3.014,3.212],[4.178,3.929],[2.472,2.751],[7.641,7.509],[20.927,26.462],[5.814,6.291],[12.156,14.638],[25.673,29.801],[499146752,511717376],[456671232.0,471519232.0],[30695424.0,47718400.0],[321932800.0,319849584.0],[81408.0,81408.0],[22010240.0,8006320.0],[48053064.0,69058944.0],[48053064.0,69058944.0],[70063304.0,77065264.0],[100359488.0,100632288.0],null,[502697984.0,505290752.0],[486125568.0,490360832.0],[613,603],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[377.094,395.413],[425.744,484.021],[425.744,484.021],null,null,null,null,null,null,[2.017,2.104],[3.155,3.514],[6.913,5.157],[2.501,2.724],[10.411,12.343],[26.012,33.99],[5.607,6.075],[16.165,20.729],[30.152,42.753],[510681088,513134592],[457154560.0,459939840.0],[22339584.0,26542080.0],[326700992.0,323440448.0],[91392.0,91392.0],[14003920.0,18007080.0],[39054588.0,39037344.0],[39054588.0,39037344.0],[55060088.0,55060088.0],[100359488.0,100632288.0],null,[507899904.0,513916928.0],[490504192.0,498630656.0],[614,610],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[3065.665,3075.53],[3081.572,3139.815],[3081.572,3139.815],null,null,null,null,null,null,[0.838,1.08],[1.861,2.196],[2.423,2.736],[3.609,5.608],[16.728,19.086],[22.25,23.336],[6.234,10.538],[24.149,28.901],[34.381,37.338],[460926976,460840960],[440819712.0,438038528.0],[-2768896.0,-6127616.0],[330114080.0,332255296.0],[93504.0,93824.0],[62027560.0,62027560.0],[0.0,0.0],[0.0,0.0],[62027560.0,62027560.0],[100359488.0,100632288.0],[200.87924543309384,260.2017385053646],[462422016.0,466128896.0],[447000576.0,449060864.0],[612,606],[1,1],[0.0,0.0],[1.0,1.0],[1.0,1.0],[0.0,0.0]],[[22.583,27.476],[28.414,36.206],[28.414,36.206],null,null,null,null,null,null,[5.185,5.815],[5.375,6.001],[6.715,6.014],[1.473,1.635],[1.771,2.309],[1.911,2.663],[6.786,8.476],[8.556,9.358],[8.775,9.682],[457490432,447664128],[434036736.0,440307712.0],[-2232320.0,1929216.0],[335482512.0,326522992.0],[110976.0,93952.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100359488.0,100632288.0],null,[434036736.0,null,false],[416423936.0,null,false],[596,null,false],[1,null,false],[0.0,0.0],[0.0,0.0],[1.0,1.0],[13.0,13.0]],[null,null,null,null,null,null,null,null,null,[0.838,0.959],[0.948,1.122],[1.342,1.293],[1.45,1.549],[1.629,1.683],[1.765,1.738],[3.287,3.771],[4.276,4.52],[4.467,4.81],[448606208,443277312],[370421760.0,369815552.0],[-65372160.0,-64417792.0],[338941600.0,340642880.0],[114240.0,116160.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[0.0,0.0],[100359488.0,100632288.0],[0.33323558422862626,0.5828981027499467],[448196608.0,442884096.0],[428613632.0,422739968.0],[599,603],[1,1],[0.0,0.0],[0.0,0.0],[1.0,1.0],[0.0,0.0]],null,null,null],"latenciesMs":{"baseline":[[682.288,596.854,568.791],[330,378,366],[110.608,92.523,93.6,109.934,94.282,92.01,93.702,93.961,92.606,90.173,89.187,90.96,142.067,90.602,93.321],[403.179,417.937,404.078,416.922,387.159,404.137,403.362,433.445,416.499,401.683,386.106,405.482,404.322,399.655,401.216],[381.095,552.275,537.192,537.662,459.1,646.572,567.412,319.135,504.824,521.811,505.255,477.594,539.0,569.049,476.125],[413.972,273.125,256.835,257.861,320.199,257.113,414.388,257.572,305.079,305.161,256.955,256.63,351.694,270.708,412.684],[318.448,425.744,395.13,347.789,379.657,377.094,397.928,319.091,396.718,287.656,364.955,395.1,334.661,397.112,353.931],[3080.984,3065.027,3079.483,3064.712,3081.572,3065.197,3080.038,3077.334,3062.478,3062.602,3080.959,3065.665,3080.392,3062.879,3060.543],[28.414,23.36,23.153,23.507,22.156,21.637,22.583,22.168,21.91,22.851,23.563,21.078,22.966,22.296,21.764],[3000.322,3000.902,3001.683,3001.171,3001.294,3001.213,3001.815,3001.701,3002.102,3001.535,3001.483,3000.826,3001.131,3000.961,3001.767],[],[],[]],"candidate":[[641.971,590.567,606.115],[419,385,375],[104.906,132.37,118.708,100.402,90.084,87.217,102.813,92.75,104.3,92.59,90.454,88.628,94.187,121.965,89.546],[415.507,435.466,405.442,415.939,425.057,413.873,400.786,405.864,382.968,426.368,424.911,412.531,380.2,421.448,401.766],[602.764,553.764,581.216,319.118,581.238,486.421,565.562,583.981,611.558,612.442,411.126,302.099,320.105,611.541,548.282],[356.982,269.729,291.51,255.253,391.508,269.785,285.853,253.872,350.34,396.083,376.447,309.138,261.861,302.363,271.038],[425.045,484.021,385.081,365.226,476.24,364.487,367.429,439.696,395.413,360.057,395.437,379.12,409.049,345.356,467.041],[3058.949,3091.653,3093.97,2856.365,2840.27,3045.027,3062.115,3093.177,2855.053,3061.932,3091.569,3106.399,3139.815,3075.53,3078.276],[27.6,27.201,26.717,34.715,27.1,27.766,33.64,27.238,27.211,27.388,27.476,36.206,34.081,35.503,27.268],[3002.282,3001.888,3001.84,3001.817,3001.191,3001.151,3001.931,3001.48,3000.635,3001.202,3000.888,3001.548,3000.871,3000.745,3001.079],[],[],[]]}}],"pdfInput":{"inputManifestSha256":"0bd3a81a7887b9540406eaef84193b68a6c384abe4cb0d9bca43ee4ad1e5dec3","case":{"schemaVersion":1,"source":{"kind":"external","pageCount":1000,"sha256":"88153e65fefdc74d9463102a0a04bffacf6925219e5211266175161ca045aa3d"},"navigation":{"initialPage":1,"forwardPage":750,"backwardPage":100,"zoomFactor":2.0,"zoomPage":100,"zoomAnchor":"pageCenter"}},"sourceSha256":"88153e65fefdc74d9463102a0a04bffacf6925219e5211266175161ca045aa3d","sourceBytes":1464532}}
```

</details>

**yom-chadash** 2026-11-24T07:07:
## מיצוי המדידות והחלטות ההמשך — 24 בנובמבר 2026

**נמדדו חסכונות ברורים ברכיבים, אך אין ראיה להאצה כוללת ויציבה של הקורא.** מצב הסבב הראשון שאומת כעת: **38 PRים מוזגו, 2 נסגרו ללא מיזוג (#5800, #5865), ואין PR פתוח מהסבב.** גרסאות Flutter **3.47.7**, pdfrx **2.13.1**, engine **0.9.3** נשמרות. המקור שנסקר: `dev@3949a122ab4c247389d498aa5e03007e63ec64d4`.

### 1. מה כבר שופר ונמזג, ומה בדיוק נמדד

| תחום | הממצא והפעולה שנעשו | הראיה |
|---|---|---|
| תוצאות חיפוש, #5783 | ב־1,000 עמודים × 100 עדכונים, יצירות תוצאה/קטע ירדו **382,500→10,000**, או **18** עבור השורות הנראות. זמן המיפוי ברכיב: **141.505→23.887 ms**, או **4.775 ms** לשורות הנראות. | [PR](https://github.com/Otzaria/otzaria/pull/5783), [ריצה 45045903975](https://github.com/Otzaria/otzaria/actions/runs/45045903975) |
| הדגשות, #5788 | במסמך mock בן 10,000 עמודים: **10,000→1** טעינות טקסט/גאומטריה. 20 בקשות לאותו עמוד מתאחדות לטעינה אחת. | [ריצה 45048933532](https://github.com/Otzaria/otzaria/actions/runs/45048933532) |
| תמונות ממוזערות, #5805 | **21→0** הפעלות loader עודפות; במסלול native, `[null,20]→[20]`. | [ריצה 45095942494](https://github.com/Otzaria/otzaria/actions/runs/45095942494) |
| הדפסת טווח, #5786 | ב־PDF native בן 10,000 עמודים, metadata לתמונה הראשונה **10,000→2**; תמונת `ui.Image` ראשונה **115.5→18.7 ms**, פתיחת טווח של 5 עמודים **114.6→5.3 ms**, וקומפוזיציה כולל פתיחה/סגירה **124.1→53.7 ms**. | [מדידה מקומית ושחזור](https://github.com/Otzaria/otzaria/pull/5786#issuecomment-7082548597), [CI לתקינות](https://github.com/Otzaria/otzaria/actions/runs/45046642655) |
| העתקה ארוכה, #5808 | ב־1,001 עמודים, מטמון טקסט/גאומטריה **26,182,976→77,478 בתים**, 1,001→3 עמודים, ופלט זהה בן 273,744 תווים. | [מדידה](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7083255641), [ריצה 45062372930](https://github.com/Otzaria/otzaria/actions/runs/45062372930) |
| ייצוא לקובץ, #5877/#5878 | קלט 37,750,721 B ופלט כ־37.8 MB: שיא RSS במסלול bytes **237,502,464/237,318,144 B**, ובמסלול file **132,464,640/132,370,432 B** — כ־100 MiB פחות, בשתי הרצות לכל צד. הכותב הפיק מעל 12 MiB ביותר מ־100 כתיבות, כל אחת ≤64 KiB. | [ניסוי RSS מקומי ב־AOT](https://github.com/Otzaria/otzaria/pull/5878), [בדיקות הכותב](https://github.com/Otzaria/otzaria/actions/runs/45167955050) |
| preview והדפסה, #5866 | בקשות חופפות לאותו קלט חולקות **הפקה אחת**. | [ריצה 45126669134 / job 137532643422](https://github.com/Otzaria/otzaria/actions/runs/45126669134/job/137532643422) |
| אינדוקס, #5785 | **50/50** פתיחות מאוחרות נסגרו פעם אחת; 100 עמודים שנתקעו יצרו 100 חילוצים, ללא חילוץ נוסף לאותו ניסיון. | [ריצה 45046164846](https://github.com/Otzaria/otzaria/actions/runs/45046164846) |
| prefetch ובעלות, #5806 | 28 בקשות viewer + 5 spread + 4 thumbnail; 26 רינדורים הושלמו, 11 חזרו null או בוטלו. לא היה מפתח raw כפול ברינדורים שהושלמו; **38/38** ידיות `ui.Image` פונו ואפס reservations נשארו. | [ריצה 45092965062](https://github.com/Otzaria/otzaria/actions/runs/45092965062) |
| עצירה ודפדוף, #5870/#5874 | אין סריקה חלופית אחרי עצירה/השהיה/שגיאה. תוקן משך אנימציה שנקבע לפני הכנת התמונה והתיישן כשהתור השתנה (**250/500 ms**). | [עצירה](https://github.com/Otzaria/otzaria/actions/runs/45128007303/job/137537751590), [שחזור כשל](https://github.com/Otzaria/otzaria/actions/runs/45143439998/job/137586827983), [תיקון](https://github.com/Otzaria/otzaria/actions/runs/45146053523/job/137595553664) |

מוני פעולות ובדיקות Flutter test/debug אינם מדידת זמן UI ב־release. מטמון הטקסט אינו RSS; פלט ההעתקה, PDFium, פונטים ומבנה המסמך עדיין צורכים זיכרון. ניסוי ה־RSS של הייצוא נערך מקומית ב־AOT, ולא ב־CI. המסלולים שמחייבים bytes, למשל `Printing.onLayout` וצילום WebView, עדיין קיימים.

### 2. ניסויים שלא הצדיקו מיזוג

- **#5800 — נסגר ללא מיזוג.** ניסוי הרכיב חסך 2,000,000 קריאות מידות ב־100 עדכונים של 10,000 עמודים (3,104→15 µs). בבדיקת PDFium של המתחזק, ה־callback הצטמצם מכ־338 לכ־4.5 µs, אך ניווט מלא לא השתפר באופן יציב; ב־Windows warm קפיצה לאחור **262.5→293.3 ms**, וכל שלוש ההפעלות היו איטיות יותר. ניסוי macOS על בסיס #5874 נפסל עקב viewport משתנה. [החלטת הסגירה ותנאי ניסוי חוזר](https://github.com/Otzaria/otzaria/pull/5800#issuecomment-7114494910).
- **#5865 — נסגר ללא מיזוג.** הוכח איחוד בקשות גופן ורישום/רענון יחידים, ו־10 מסמכים הציגו `שלום` ו־618 פיקסלי דיו. אבל המתנת הפתיחה למסמכים אחרים וה־fallback הגורף ל־ANSI הוסיפו סיכון ועיכוב. נדרש דיווח גופנים ששייך למסמך/עמוד, גם בטעינה הדרגתית ובחילוץ; אין להציג את המימוש שנדחה כשיפור קיים באוצריא. [מדידת native](https://github.com/Otzaria/otzaria/actions/runs/45151098521/job/137612444006), [החלטת הסגירה](https://github.com/Otzaria/otzaria/pull/5865#issuecomment-7113354059).

### 3. מה המדידות הזוגיות האחרונות לימדו

כל 37 מדדי ההשוואה וזמני הדגימות נשמרו כאן כנתונים קבועים: [ארכיון 45244336970](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7124512839), [ארכיון 45268641522](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7124513475). הנתונים נמצאים ב־details ואינם תלויים בתפוגת ה־artifacts.

הריצות שבאמת מדדו לאחר תיקון Darwin הן [45244336970 / #5872](https://github.com/Otzaria/otzaria/actions/runs/45244336970) ו־[45268641522 / #5873, ניסיון 2](https://github.com/Otzaria/otzaria/actions/runs/45268641522). הן משוות **רק את דלתת ששת הקבצים של #5800**: baseline `74aa3ce93f0f85715018aee8552c201ad469babd`, candidate `ef6da1034c2a863fafecac055c335a068fa50743`. תיקון ניקוי התהליך משותף לשני הצדדים. זו אינה מדידת כל שיפורי ה־issue יחד.

כל זוג רץ באותו host, אבל hosts של jobs נפרדים אינם אותו ניסוי. שלוש הפעלות × חמש חזרות = 15 דגימות לפעולה; החימום הוצא. baseline תמיד ראשון. p95/p99 של זמן הפעולה הם מקסימום המדגם. cold מאפס נתוני אפליקציה בלבד. גם הקלט ה״חיצוני״ של #5873 סינתטי.

| מערכת/מטמון | שינוי p50 בפתיחה — #5872 האחרון | #5873 האחרון |
|---|---:|---:|
| Windows/cold | −15.5% | +1.1% |
| Windows/warm | −5.6% | +0.9% |
| macOS/cold | −18.1% | +8.7% |
| macOS/warm | −0.5% | +10.3% |
| Linux/cold | +1.2% | +0.03% |
| Linux/warm | +0.1% | −1.8% |

מינוס = זמן קצר יותר. לדוגמה, macOS cold: **169.768→139.011 ms** ב־[#5872](https://github.com/Otzaria/otzaria/actions/runs/45244336970/job/137937268582), אך **142.505→154.936 ms** ב־[#5873](https://github.com/Otzaria/otzaria/actions/runs/45268641522/job/138036850101). גם תוצאות הניווט וה־RSS מעורבות; ב־Windows cold, קפיצה קדימה −8.8% לעומת +20.5%. המספרים אינם בסיס לאחוז האצה כללי. [הסיכום הקודם וכל זוגות הייחוס](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7109886269) נשמר כהיסטוריה.

בסיום כל הזוגות האחרונים, מוני תקציב התמונות retained/pending/speculative/estimated ו־activeWork/openTabs חזרו לאפס. לצד זאת, ב־Linux/Xvfb, ה־CPU בחלון של 3 שניות אחרי סגירה נותר **כ־385%–395% מליבה**, למשל **392.750→389.134%** [בריצה זו](https://github.com/Otzaria/otzaria/actions/runs/45268641522/job/138036850095), אפילו ללא frames שנרשמו. המקור לכך לא אובחן. אין להסיק מכאן דליפת PDF, התנהגות GPU פיזי או תקלה אצל המשתמש; אפס בתקציב אינו הוכחת פינוי כל זיכרון ה־native/GPU.

### 4. טקסט — ממצא חוזר, לא האצה

[45260971647 / job 137997382148](https://github.com/Otzaria/otzaria/actions/runs/45260971647/job/137997382148) היא מדידת AOT נוספת אמיתית. [Artifact 14861691681](https://github.com/Otzaria/otzaria/actions/runs/45260971647/artifacts/14861691681), ZIP SHA256 `da5f774ca335475598ceed0bf3f4afdd971243ec09d336743b9e79bef01964f6`, אומת. המקור: merge `c25300ab96d32f4baa11c668b6ffeedb19f81026`, HEAD `97a130effe92d935a906d0edcc7dcffa325d2c91`. עברו 47 בדיקות Dart ו־28 בדיקות Python.

בכל אחת משתי הריצות: 32 עמודים, 576 תצפיות = 96 חימום + 480 מדודות; parity תקין וכל צירופי העמוד/שלב/חזרה קיימים. **160/160 הביקורים המדודים ב־cacheRepeat חילצו raw מחדש**, כמו בסריקה הראשונה. LRU של 16 עמודים אינו מועיל לסריקה רציפה חוזרת של 32.

| חציון סכום 32 עמודים, 5 חזרות, ms | [45212962036](https://github.com/Otzaria/otzaria/actions/runs/45212962036/job/137875286889) | [45260971647](https://github.com/Otzaria/otzaria/actions/runs/45260971647/job/137997382148) |
|---|---:|---:|
| raw load | 7.457 | 7.055 |
| formatting | 3.325 | 3.188 |
| matching | 1.459 | 1.461 |
| תוצאות ומלבנים | 1.656 | 1.491 |
| cacheFirst load | 11.051 | 10.353 |
| cacheRepeat load | 11.306 | 10.594 |

ה־executable זהה ב־SHA256 בשתי הריצות, והמארחים שונים: זו שונות/חזרתיות, לא שיפור מוצר. raw כולל native + נרמול + תזמון + העברה; זו אינה מדידה נפרדת שלהם, ולא מדידת UI/FPS/RSS.

**ניקוד:** בארבעת העמודים 2/10/18/26, 60 סימנים לעמוד ואפס התאמות `niqqud_tolerant` נשמרו גם בריצה החדשה. הטקסט `שָׁ לוֹם עוֹלָ ם` מפוצל ברווחים. בדיקה של אותו PDF ב־MuPDF וב־PDFium נוסף שחזרה את הפיצול באזורי TJ של הקורפוס. אין ב־API הציבורי זיהוי בטוח שמבדיל רווח משוחזר מגבול מילה מכוון, ולכן **לא הסרנו רווחים ולא החלשנו assertions**. כדי להכריע תיקון כללי צריך גם PDF אמיתי שמדגים את הבעיה.

**המשך E03:** שימוש חוזר בטקסט קומפקטי מחייב מסלול סריקה נפרד מ־`loadText`, שמשמש גם צרכני גאומטריה. הגדלת LRU ל־32 או החזרת `PdfPageText` חסר geometry תסתיר את הסינתטי או תפר את החוזה; היא אינה תיקון מבוסס.

### 5. בדיקות שמוכיחות תקינות ונשארות רלוונטיות

- תקציב תמונות **88,581,472→0 בתים** בסגירה, ונשאר 0 אחרי 3 שניות ([45070174246](https://github.com/Otzaria/otzaria/actions/runs/45070174246/job/137355303806)). binding ישן מסוג fullyLive ייצר 192 פריימים בחלון זה, ולכן אינו מדידת idle של האפליקציה הרגילה.
- ייצוא native שבוטל נעצר אחרי **2.52 MB מתוך 37.76 MB** ([45166735026](https://github.com/Otzaria/otzaria/actions/runs/45166735026/job/137665586103)).
- **50 מחזורי פתיחה/סגירה**, עד 10 טאבים וריבוי חלונות עברו; בסיום היו 0 חלונות/מסמכים/פעולות בבעלות התרחיש. אלה בדיקות lifecycle, ולא הבטחה לאפס דליפות. [מחזורים](https://github.com/Otzaria/otzaria/actions/runs/45126774215), [Windows release](https://github.com/Otzaria/otzaria/actions/runs/45133068351), [Linux](https://github.com/Otzaria/otzaria/actions/runs/45133068509), [macOS](https://github.com/Otzaria/otzaria/actions/runs/45133068235).
- אומתו binary/ABI גם ב־[Windows ARM64](https://github.com/Otzaria/otzaria/actions/runs/45206415832/job/137819486528) וב־[Linux ARM64](https://github.com/Otzaria/otzaria/actions/runs/45206415973/job/137819784331); אין השוואת מהירות בין הארכיטקטורות.
- **iOS/Files:** [45253170653 / job 137968156302](https://github.com/Otzaria/otzaria/actions/runs/45253170653/job/137968156302) עבר בפועל: 22/22 UIKit ו־2/2 Files UI, עם validator=passed. [Artifact 14858071412](https://github.com/Otzaria/otzaria/actions/runs/45253170653/artifacts/14858071412), SHA256 `bf527256712251a4677cb93b5603d1ec617f959dff8fabc4027eb27d82fb5767`. כל 12 קובצי המקור המתועדים זהים בחתימותיהם ל־HEAD הסופי של #5892. נשמר קובץ בן 2,247 בתים עם hash זהה; ביטול לא יצר יעד, ובשניהם staging פונה. הבדיקות חשפו ותיקנו הכרעת כשל מוקדמת בזמן ש־UIKit עדיין מציג את הבורר; הבעלות נשמרת עד סיום ההצגה/הסגירה. זוהי ראיית Simulator וספק Files מקומי, ללא מכשיר פיזי, iCloud או מדידת RSS כוללת.

**תיקון לתיעוד CI:** הריצות האחרונות 45286186672/45292926765 (זוגות), 45266702586 (AOT), 45266893130 (iOS) מסומנות success, אך המדידות skipped ויש 0 artifacts. גם בראשים הסופיים של #5895/#5898 חלק מה־CI דולג. אין לכתוב ״כל בדיקות הראש הסופי עברו״ על סמך הירוק. ההפניות לעיל הן לריצות שביצעו בדיקות, עם זהות הקוד והמגבלות.

### 6. מה מסירים ומה משאירים

המימוש פורסם ב־[PR #5944](https://github.com/Otzaria/otzaria/pull/5944), על בסיס dev העדכני.

| רכיב | החלטה | נימוק |
|---|---|---|
| `pdf_layout_pair.json` והפעלת הניסוי הקבוע ב־6 jobs אוטומטיים | להסיר | השאלה ההיסטורית נמדדה; הריצה אינה בוחנת את מוצר ה־PR שמפעיל אותה, ו־#5800 לא אומץ. |
| `pdf_bookview_idle_probe_test.dart` | להסיר | אבחון ספינר חד־פעמי התלוי בספר ברכות ובפרופיל מותקן; אינו guard מוצר. |
| מדידות PDF כפולות ב־integration/fullyLive | להסיר מה־CI | נשאר אותו workload ב־framework, עם מוכנות, זהויות, תקציב ומשאבים. |
| כלי השוואה כללי | להשאיר יזום | שני SHA מלאים נבחרים במפורש; חוזי הכלי המהירים נשארים ב־PR. |
| טקסט AOT וקורפוס | להשאיר | E03 עדיין לא נפתר; אלה מקור לשחזור הכשל ולבדיקת שינוי תואם עתידי. |
| בדיקות רגרסיה/native/ARM/ביטול/Files/ריבוי חלונות | להשאיר | מגינות על תקינות שנלמדה, וחלקן כבר תפסו באגי מוצר. |
| FINDINGS ותוצאות המדידה ב־issue | לשמר | המסקנות צריכות להישאר גם אחרי מחיקת יעדים ותפוגת artifacts. |

### 7. השיפורים הממוקדים בעקבות הסקירה

שני השינויים פורסמו יחד ב־[PR #5945](https://github.com/Otzaria/otzaria/pull/5945).

- בבניית פריסת ספר, שימוש במידות שכבר נקראו: ב־10,000 עמודים **40,000→20,000 קריאות getter** בבנייה/שינוי כריכה/מרווח; ב־cache hit נשארות 20,000 קריאות ונשמר אותו מופע. מדיניות ה־invalidation נשמרת; זו אינה החזרת #5800 ואין טענת האצה בניווט.
- בדיקת שכבת טקסט אחרי חיפוש ריק נעצרת ברגע שנמצאת אות שימושית: **3→1 קריאות loadText** אם הטקסט בדגימה הראשונה, 3→2 בשנייה, 3→3 בשלישית. מצבי כל־null/שלילי וביטול נשמרים. זהו חיסכון של עד 2 קריאות לבדיקה, שיכולות להיענות מהמטמון; לא פתרון ל־160/160.

**אימות הסבב החדש — הושלם:** [#5944](https://github.com/Otzaria/otzaria/pull/5944) ו־[#5945](https://github.com/Otzaria/otzaria/pull/5945) נמצאים במצב **Ready for review**, וכל עבודות ה־CI הרלוונטיות הסתיימו בהצלחה על הראשים `ce0e63bd` / `8ac7d5ac`, עם `run-ci`. נבדקו עבודות הריצה וה־artifacts עצמם. אין כאן ייחוס של ריצות מראשים קודמים לראשים הנוכחיים.

| קבוצת אימות | #5944 — `ce0e63bd` | #5945 — `8ac7d5ac` |
|---|---|---|
| Flutter Tests | [45354314199](https://github.com/Otzaria/otzaria/actions/runs/45354314199) | [45354207221](https://github.com/Otzaria/otzaria/actions/runs/45354207221) |
| Performance: PDF reader / book-view / multi-window / WebView | [45354314320](https://github.com/Otzaria/otzaria/actions/runs/45354314320) | [45354207166](https://github.com/Otzaria/otzaria/actions/runs/45354207166) |
| Installed plugins / Windows x64 + ARM64 | [45354314188](https://github.com/Otzaria/otzaria/actions/runs/45354314188) | [45354207461](https://github.com/Otzaria/otzaria/actions/runs/45354207461) |
| Installed plugins / Linux x64 + ARM64 | [45354314483](https://github.com/Otzaria/otzaria/actions/runs/45354314483) | [45354207206](https://github.com/Otzaria/otzaria/actions/runs/45354207206) |
| Apple: macOS + iOS Simulator | [45354314381](https://github.com/Otzaria/otzaria/actions/runs/45354314381) | [45354207106](https://github.com/Otzaria/otzaria/actions/runs/45354207106) |
| Android: installed plugins + PDF runtime | [45354314294](https://github.com/Otzaria/otzaria/actions/runs/45354314294) | [45354207051](https://github.com/Otzaria/otzaria/actions/runs/45354207051) |
| Windows WebView2 | [45354314305](https://github.com/Otzaria/otzaria/actions/runs/45354314305) | [45354207203](https://github.com/Otzaria/otzaria/actions/runs/45354207203) |

גם Lockfile/UI/Goldens Guards עברו בשני ה־PRים. ב־#5944 [חוזי ההשוואה הזוגית](https://github.com/Otzaria/otzaria/actions/runs/45354314099/job/138308271780) עברו **106 בדיקות**; שתי עבודות ההשוואה הכבדות דולגו כמתוכנן כי עברו להרצה יזומה. עבודות updater שאינן קשורות לשינוי דולגו לפי מסנן הנתיבים; הן אינן מוצגות כאילו רצו.

**בדיקות הקוד ששונה:** ב־[#5945 / Flutter Tests](https://github.com/Otzaria/otzaria/actions/runs/45354207221) אומתו **133/133** בדיקות רלוונטיות, ללא כישלונות או דילוגים: 67 הדגשה/חיפוש, 10 שכבת טקסט, 13 פריסה, 35 multi-window ו־8 Windows engine. פירוט הראיות: [shard 0](https://github.com/Otzaria/otzaria/actions/runs/45354207221/artifacts/14901519839), [shard 1](https://github.com/Otzaria/otzaria/actions/runs/45354207221/artifacts/14901629430), [shard 2](https://github.com/Otzaria/otzaria/actions/runs/45354207221/artifacts/14901559836). מקומית, על בסיס `3949a122`, full analyze עבר בשני הענפים; בניקוי עברו 160 בדיקות Python ובדיקות YAML/תחביר/diff. **90/90** בדיקות Flutter של שיפורי המוצר עברו יחד. הוכחת לפני/אחרי עם אותן בדיקות: פריסה 12 הצלחות וכשל צפוי אחד → 13/13; חיפוש 73 הצלחות ו־4 כשלי assertion צפויים → 77/77. לאחר תיקון POSIX עברו **43/43** בדיקות החוזים וגם Analyze על הדלתא הסופית; שתי בדיקות סנכרון התוצר עברו בכל ענף. חסימת clang המקומית נפתרה בפריסת חבילות Debian רשמיות ללא שינוי SDK/hooks/נעילה.

**אימות POSIX על הקוד המתוקן בפועל:** ב־#5944 [Linux x64](https://github.com/Otzaria/otzaria/actions/runs/45354314483/artifacts/14903177090) ו־[macOS](https://github.com/Otzaria/otzaria/actions/runs/45354314381/artifacts/14901489879) עברו עם זהות מנוע התואמת לפלטפורמה, `complete=true`, `successful=true`, `dirty=false`, שלוש תצפיות מקור נקיות וללא סיבת פסילה להשוואה. כל שבעת שלבי ה־native עברו, ובסיום נשארו **0 חלונות ו־0 מסמכים בבעלות התרחיש, ו־0 פעולות ממתינות**. אלה ריצות PR על merge commit `b05fc8af` המכיל את `ce0e63bd`, ולא replay של artifact ישן. SHA256 של ZIP Linux: `e57523eb2c9630711484b7c66c976d04e09d7dd7a5bea70f3191fa4662aad602`; של macOS: `4ddbcacf804d0f114de3affcc81743a3b0b02e47090134be24a286f6cc2d1498`.

ב־#5945 אומתו גם [מדידות Linux](https://github.com/Otzaria/otzaria/actions/runs/45354207206/artifacts/14902929237) ו־[מדידות macOS](https://github.com/Otzaria/otzaria/actions/runs/45354207106/artifacts/14903621843): בשתי הפלטפורמות שני מצבי התזמון `framework` ו־`integration`, וכן מאמת ריבוי החלונות המתוקן, עברו; כל שבעת השלבים הסתיימו עם 0 משאבים בבעלות. [Windows release](https://github.com/Otzaria/otzaria/actions/runs/45354207166/artifacts/14903445498) עבר עם `patched-action-sha256` והתאמה בין ה־hash הצפוי לבינארי שנטען.

גם ב־iOS נבדקו outputs של הרצות Simulator אמיתיות: [#5944 / artifact 14902569458](https://github.com/Otzaria/otzaria/actions/runs/45354314381/artifacts/14902569458) ו־[#5945 / artifact 14902663415](https://github.com/Otzaria/otzaria/actions/runs/45354207106/artifacts/14902663415) עברו עם Flutter exit 0, שלבי PDF תקינים, `appUnmounted=true` ו־0 מסמכים/טאבים בבעלות בסיום. זו אינה בדיקה על מכשיר iOS פיזי.

הריצות החדשות מאמתות תקינות, בעלות על משאבים וזהות מקור/מנוע; הן אינן השוואת לפני/אחרי שמוכיחה האצה כוללת בממשק. החיסכון החדש המוכח הוא במספר הפעולות המתואר לעיל.

**תקלות שה־CI המלא חשף וטופלו:**

1. `3949a122` שינה את מקור רשימת התוספים, וה־build hook שינה שורה בתוצר המחולל בזמן המדידה. [התרחיש עבר אך validator פסל `unverified_worktree`](https://github.com/Otzaria/otzaria/actions/runs/45345378075/job/138278953833). השורה סונכרנה במחולל הקיים בשני ה־PRים. [הריצה המתוקנת על `ba49a882`](https://github.com/Otzaria/otzaria/actions/runs/45348711251/artifacts/14900061751) אישרה שלוש תצפיות מקור נקיות, `dirty=false`, ללא פסילת השוואה, וכל שבעת שלבי native עברו. גם הפעלה חוזרת של המחולל משאירה עץ נקי.
2. ב־[Linux x64](https://github.com/Otzaria/otzaria/actions/runs/45348623607/job/138289340524) וב־[macOS](https://github.com/Otzaria/otzaria/actions/runs/45348711028/job/138289669340), מאמת ריבוי החלונות הישן דחה זהות Flutter POSIX תקינה כאילו הייתה Windows. התיקון מאמת schema/platform/mode/binary/bytes/SHA וזהות תואמת ב־manifest/report/launch; הוא דורש ראיית אימות ומיפוי של אותו PID/נתיב/מקור לאחר השלמת הריצה. ה־runner נשאר אחראי לאימות הבינארי והמיפוי בפועל; חוזה Windows נשמר. 35 בדיקות multi-window ו־8 בדיקות Windows engine עברו, עם שליליים לראיות חסרות/סותרות. Replay של שני ה־artifacts האמיתיים נכשל לפני התיקון ועבר אחריו: שונו רק נתיבי replay, וקובץ המקור שוחזר מעותק ארכיוני בעל hash זהה; תוצאות המדידה לא שונו. זו ראיה לתיקון המאמת, לא מדידת ביצועים חדשה.
3. [Android/Maven HTTP 429](https://github.com/Otzaria/otzaria/actions/runs/45345528723/job/138281751135) התרחש לפני הרצת האפליקציה. הוא לא חזר ב־[בדיקת Android של `c589398`](https://github.com/Otzaria/otzaria/actions/runs/45348623942/job/138289267267), שאימתה PDF/runtime בפועל; לא שונו גרסאות תלויות כדי לטפל בו.
4. ב־[Windows x64 של #5944, ניסיון 1](https://github.com/Otzaria/otzaria/actions/runs/45354314188/job/138308302543), בדיקת יומן השגיאות הכשילה את התרחיש בגלל `onWebViewCreated did not fire within 20s`. ה־[artifact המקורי](https://github.com/Otzaria/otzaria/actions/runs/45354314188/artifacts/14903805719) מראה `firstOpen` מוצלח אחרי **27,090.397ms**, כל 19 שלבי התרחיש וכל 8 שלבי PDF עברו, 50/50 מחזורים, ובסיום 0 מסמכים/טאבים בבעלות התרחיש ואינדוקס כבוי; `contractErrors=[]` וללא Windows Application Error. SHA256 של ZIP: `07dc0fbfb07f17e0654ac80fb22aca1f233cad68afea0cf897975ce262eb3568`. בהשוואה, [ניקוי קודם](https://github.com/Otzaria/otzaria/actions/runs/45348710890/artifacts/14900538205) נפתח ב־6,242.272ms ו־[#5945 הנוכחי](https://github.com/Otzaria/otzaria/actions/runs/45354207461/artifacts/14901669895) ב־7,129.591ms; בשלושתם WebView2 `157.0.4341.46`. קוד ה־[watchdog](https://github.com/Otzaria/otzaria/blob/ce0e63bdda5b4583020656f8f7fef38badd783cf/lib/plugins/view/plugin_tab_page.dart#L729-L735), התרחיש, ה־runner וה־workflow אינם משתנים מול dev. זה תומך בעיכוב אתחול זמני, אך סיבתו אינה מוכחת. הופעל [ניסיון חוזר ממוקד ל־x64 בלבד](https://github.com/Otzaria/otzaria/actions/runs/45354314188/job/138323503364), באותו `ce0e63bd`, בלי לשנות סף או guard; שאר הבדיקות עברו. **ניסיון 2 הסתיים בהצלחה:** [artifact 14905775458](https://github.com/Otzaria/otzaria/actions/runs/45354314188/artifacts/14905775458), SHA256 `6f93ceef5a0351bd7d11b6ba5a3ee022ebeb6885c2deaa1524376d85b62df940`, על אותו merge `b05fc8af`. `firstOpen=9,522.028ms`, כל 19 השלבים וכל 8 שלבי PDF עברו, 50/50 מחזורים ו־0 מסמכים/טאבים בבעלות התרחיש; האינדוקס כבוי. יומן השגיאות ריק, `errors/testFailures/contractErrors=[]`, קבלת native עברה ו־`driverExitCode=stepExitCode=0`. מצב היציאה של התהליך native עצמו הוא `0xFFFFFFFF`; אין להסיק ממנו סיבת סיום, שכן `flutter drive` עשוי לעצור את האפליקציה. זה מאמת שהתרחיש יכול לעבור באותו קוד ובאותם guards; הפער בזמני האתחול בין הניסיונות אינו הוכחה לשיפור מוצר.

### 8. מה עדיין נותר

S02 נפתח מחדש כי צד אוצריא ב־#5865 נדחה; צד ה־upstream שלו הושלם. ספירת המפה: **31/43 מסומנים; 12 פתוחים/חלקיים**. אלה סעיפים מעורבים של חבילה ואפליקציה, לא 12 תיקוני אוצריא מוכנים לביצוע.

- **M01:** קורפוס אמיתי, יותר חזרות, סדרים מוחלפים, viewport קבוע, בסיס שכולל #5874, סף רעש ובדיקת CPU/Linux על מכשיר ממשי. כל השיפורים יחד עדיין לא נמדדו.
- **M02/S02:** אימוץ/backport תואם לשיפורים פנימיים ודיווח גופנים למסמך/עמוד; ללא שדרוג SDK שלא אושר.
- **E03:** מסלול טקסט קומפקטי נפרד מגאומטריה ושחזור ניקוד במסמך אמיתי.
- **E09:** sink/stream כללי בחבילה; מסלולי bytes מחויבים נותרו. מימושי desktop/mobile נמזגו, אך אין מכאן אימות מקצה לקצה של מסמך גדול בכל הספקים והמכשירים.
- **Q02:** מכשירים חלשים/בינוניים פיזיים, מדפסת, שינה/חזרה ולחץ זיכרון אמיתי.
- **R01/R10/E10/E12/Q01/S15:** חבילה/מסלולים שאינם פעילים בקורא הנוכחי; לא לסגור על סמך מיזוגי האפליקציה.

**yom-chadash** 2026-11-24T11:22:
## בעבודה — השלמת מדידות ב־fork והוצאת תשתית המדידה מהמאגר הראשי

בהתאם לבקשה העדכנית של בעל המשימה, הסוכן הראשי ושלושה סוכנים ממשיכים על בסיס `dev@3949a122ab4c247389d498aa5e03007e63ec64d4`. #5944 ו־#5945 עדיין פתוחים ומוכנים לסקירה; אין להניח שכבר מוזגו. Flutter/pdfrx נשארים בגרסאות הנעולות.

**חלוקת בעלות, למניעת עבודה כפולה:**

- **סוכן מיפוי:** בדיקה מחודשת של כל פערי המדידה והקבלה ב־M01/M02/E03/E09/Q01/Q02 ושל R01/R10/E10/E12/S02/S15; התאמת המפה למצב upstream, איתור קורפוס PDF אמיתי עם מקור ורישיון, והפרדה בין כיסוי CI לבין בדיקות שמצריכות חומרה/ספק חיצוני.
- **סוכן מדידות fork:** workflow ייעודי וענף `perf/5538-final-measurements-20261124` ב־`yom-chadash/otzaria`. השוואות מקור מפורשות באותו host, סדר AB/BA מאוזן, viewport קבוע, יותר חזרות, קורפוס אמיתי וראיות source/engine/fixture. ייקראו jobs ו־artifacts בפועל, כולל כישלונות ודילוגים; workflow ירוק לבדו אינו מדידה. העבודה אינה משנה את ענף ברירת המחדל או תהליכי פרסום.
- **סוכן טקסט/שיפור:** הרצת שלבי E03 על PDF אמיתי ובדיקת העבודה ב־`lib/pdf_book/utils/pdf_page_highlights.dart`: החילוץ הסינכרוני של matches עטוף כיום ב־async stream לכל התאמה. נבדקת הסרת התקורה תוך שמירה על geometry, נרמול, yield וביטול; PR מוצר יוגש רק עם ראיית לפני/אחרי. אין טענה שהשינוי פותר את 160/160 החילוצים בחבילה.
- **הסוכן הראשי:** ניהול מקורות/הרצות ב־fork, שימור התשתית והראיות שם, ו־PR נוסף שמסיר מהמאגר הראשי את תשתית המדידות של #5538: runners, יעדי benchmark/probe, hooks שנועדו למדידה וה־CI התלוי בהם. בדיקות התנהגות רגילות אינן תשתית מדידה. מתואם מול #5944; לא יוגשו שני מימושי ניקוי סותרים בלי לציין מי מחליף את מי.

**סדר הסיום:** כיסוי כל מדידה שניתן לבצע ב־CI → רישום מלא של תוצאות ומגבלות → שיפור מוצר שהמדידה מצדיקה → PR להסרת המדידות מהמאגר הראשי, כשאפשר לשחזרן מה־fork. בדיקות חומרה או API שאינם זמינים לא יסומנו כאילו הוכחו ב־CI; בסוף תפורסם הכרעה מפורשת לכל סעיף כדי להגיע לסגירה מסודרת של המעקב.

**yom-chadash** 2026-11-24T11:49:
## הסבב הראשון הושלם — ארבעה PRים משמעותיים ל־pdfrx, 24 בנובמבר 2026

הסוכן הראשי ושלושה סוכנים טיפלו במשימה אחת כל אחד, לאחר סימון ארבע המשימות בגוף ה־issue למניעת כפילות. ארבעת ה־PRים פתוחים ומוכנים לסקירה, **טרם מוזגו**. המשימות מסומנות כבוצעו לפי מוסכמת ה־issue ובקשת המשתמש: השלמת מימוש ובדיקות, בלי להמתין למיזוג.

| משימה ובעלים | PR | מה השתנה והראיה |
|---|---|---|
| **R01 — הסוכן הראשי** | [pdfrx#870](https://github.com/espresso3389/pdfrx/pull/870) | כשלי פתיחת URL/full-body ב־WASM משתמשים כעת במנגנון הבעלות הרשום הקיים ומשחררים את הקלט גם בלי docHandle תקין. נשמר סדר סגירת native לפני שחרור הקלט, ולמסמכים גדולים מוקצים שמות וירטואליים ייחודיים. באותן **15 רגרסיות**: baseline נכשל והתיקון עובר. 50 סיסמאות שגויות לקלט של 1,048,575 בתים: **52,428,750 בתים שנותרו מוקצים → 0**. מונה הקצאות wrapper, לא RSS. |
| **E03 — סוכן 1** | [pdfrx#873](https://github.com/espresso3389/pdfrx/pull/873) | native מעצב טקסט ב־worker ומעביר מחרוזת; אינדקס נפרד מוגבל ל־**4 MiB / 4,096 עמודים**; geometry נטענת בעמודים שיש בהם התאמות. בחמש סריקות ללא התאמה של 80 עמודים: **400→80 חילוצים**; אומדן המטמון **5,252,896→520,480 בתים**, עם 80 מחרוזות במקום 16 עמודי geometry. |
| **E09 — סוכן 2** | [pdfrx#872](https://github.com/espresso3389/pdfrx/pull/872) | API נוסף ל־saveTo עם backpressure, chunk בבעלות Dart עד 64 KiB, ביטול, short-write/error handling ושמירת lifetime. native אינו צובר את הפלט המלא. בקובץ אמיתי בן 64 עמודים, 67,160,310 בתים בפלט, חמש הרצות AOT מתחלפות לכל מסלול: חציון peak RSS **332.21→78.82 MiB**, ירידה של **76.3%**. כל הפלטים נפתחו שוב עם 64 עמודים. |
| **S15 — סוכן 3** | [pdfrx#871](https://github.com/espresso3389/pdfrx/pull/871) | chunks ממוינים, חיפוש בינארי וסמן מתקדם במקום סריקה מתחילת המערך בכל מקטע; lookup של **O(log N + K)** לקריאה החוצה K מקטעים. ב־2,048 קריאות נקודתיות: **4,198,400→24,577 בדיקות offset**. 32,768 קריאות cache במדידה: **53.864→8.675 ms** בסדר עולה; **72.258→12.144 ms** בסדר מעורבב. נשמר אותו payload של 128 MiB. |

### בדיקות וסקירה

בסיס ארבעת השינויים: `espresso3389/pdfrx@683df93e986af19bbcefd22606a417083116847b`.

- **בדיקת שילוב: 767 בדיקות עברו** — 488 מנוע/native, 188 Node ו־91 חיפוש ב־Flutter. Analyze מלא בשתי החבילות עבר.
- בדיקות נפרדות: R01 — 181 Node; S15 — 175 Node; E03 — 456 engine + 91 Flutter; E09 — 472 engine. המספרים חופפים בין הסבבים; אין לחבר אותם למספר בדיקות ייחודיות.
- סוכן S15 סקר עצמאית את R01, E09 ו־E03. בסקירת E03 תוקנו זיהום מטמון משותף על ידי loader מותאם וחוסר התאמה בין מטמון קומפקטי למטמון geometry לאחר שינוי נרמול. לכל ממצא נוסף כיסוי רגרסיה.
- נבדקה השתלבות אוטומטית של ארבעת ה־PRים ללא התנגשויות; אין שינויים בגרסאות, changelog או SDK.
- תיאורי ה־PRים כוללים תנאי מדידה, נתוני baseline, hashes, פקודות שחזור ומגבלות. אין ספי זמן רועשים בבדיקות היחידה.

### CI על ראשי ה־PRים — כל 60 העבודות עברו

| PR | ראש שנבדק | Build Test | Pana |
|---|---|---|---|
| #870 | `6c4d188` | [עבר: 10/10](https://github.com/espresso3389/pdfrx/actions/runs/45385126081) | [עבר: 5/5](https://github.com/espresso3389/pdfrx/actions/runs/45385126066) |
| #871 | `909549a` | [עבר: 10/10](https://github.com/espresso3389/pdfrx/actions/runs/45385277534) | [עבר: 5/5](https://github.com/espresso3389/pdfrx/actions/runs/45385277462) |
| #873 | `5b49e76` | [עבר: 10/10](https://github.com/espresso3389/pdfrx/actions/runs/45386166394) | [עבר: 5/5](https://github.com/espresso3389/pdfrx/actions/runs/45386166368) |
| #872 | `2c2ce9c` | [עבר: 10/10 לאחר תיקון CI בלבד](https://github.com/espresso3389/pdfrx/actions/runs/45387050981) | [עבר: 5/5](https://github.com/espresso3389/pdfrx/actions/runs/45387051018) |

ב־E09, כל 32 הבדיקות החדשות עברו כבר ב־[Windows](https://github.com/espresso3389/pdfrx/actions/runs/45385564401/job/138415429898) וב־[macOS SwiftPM](https://github.com/espresso3389/pdfrx/actions/runs/45385564401/job/138415429661) בהרצה הראשונה. הפעלת קובץ הבדיקות המלא באותו צעד חשפה שלוש בדיקות מוני I/O קיימות של פונטים שנכשלו בפלטפורמות האלה. הן לא שונו ב־PR. התיקון ל־CI בוחר את 19 בדיקות writer/fallback ואת 13 בדיקות native streaming save, עם בדיקת קוד יציאה ב־PowerShell; כל הכיסוי שהיה קיים קודם, ובפרט native document המלא ב־Linux, נשמר. ניידות בדיקות הפונטים נשארת ב־Q01. לא בוצע תיקון קוד ייצור בעקבות הרצה זו.

### מגבלות ואימוץ באוצריא

**E03 הוא opt-in:** `useCompactText: true`. בשאילתה שבה כל העמודים מתאימים, הסריקה הראשונה עושה 160 חילוצים במקום 80; במדידת הבקרה היא התארכה מ־138.860 ל־225.525 ms. לכן ברירת המחדל נשארת false. הנתיב עדיין זקוק ל־geometry זמנית בתוך ה־worker עבור נרמול וסדר קריאה, ושומר על הטקסט הקנוני, כולל חולשות נרמול עברית קיימות. מדידת טקסט/מטמון אינה מדידת מהירות האפליקציה כולה.

**E09 חוסך את אגירת הפלט המלא ב־native.** Web ו־custom backends משתמשים ב־fallback ל־encodePdf, שמחזיק פלט מלא. יעד כתיבה איטי מעסיק את worker/process gate ומעכב פעולות PDFium אחרות; התיעוד ממליץ לשמור לקובץ מקומי לפני העלאה איטית. אסור להמתין לפעולת PDFium או ל־dispose מתוך callback הכתיבה. הטיפול ב־encodePdf הישן נשאר במפורש ב־R10.

**R01 ו־S15 משפרים Web/WASM.** אין לייחס את נתוני ה־microbench שלהם ל־native של אוצריא. הטמעת ארבעת השינויים בגרסה הנעולה של האפליקציה ובדיקות על קורפוס ומכשירים אמיתיים נשארות M02/Q02.

### מה נשאר: 8 משימות מתוך 43

לאחר הסבב: **35 מסומנות כהושלמו; 8 פתוחות/חלקיות** (לפניו: 31 ו־12).

| מזהה | העבודה שנותרה |
|---|---|
| **M01** | קורפוס אמיתי עם hashes, חזרות מבוקרות ב־profile/release, cold/warm ומטריצת מכשירים; מדדי זמן, CPU, זיכרון ותורים. |
| **M02** | אימוץ תואם או backport צר לאוצריא, ללא שדרוג SDK לא מתוכנן; שילוב השיפורים בגרסאות הנעולות ומדידת השפעתם בפועל. |
| **R10** | לבדוק את תוצאת FPDF_SaveAsCopy ב־encodePdf הישן ולדווח כשל במקום הצלחה עם buffer חלקי. ה־API החדש ב־#872 אינו סוגר את המסלול הישן. |
| **E10** | מדידת ranges, coalescing, single-flight ומדיניות quota למטמון הדיסק, תוך שמירת ביטול וקבצים פעילים. |
| **E12** | CoreGraphics: מדידה, תור מוגבל עם תעדוף וביטול, lifetime ואסטרטגיית קלט חסכונית בקבצים גדולים; QA ב־Apple. |
| **Q01** | השלמת suites דטרמיניסטיות לכל הפלטפורמות והפרדת מדידת ביצועים; לתקן גם את ניידות שלוש בדיקות מוני קריאות הגופן הקיימות שנחשפו ב־Windows/macOS. |
| **Q02** | QA של אוצריא ושל release bundle אמיתי: מכשירים, הדפסה, שינה וחזרה, לחץ זיכרון, טאבים וחלונות מרובים. |
| **S02** | דיווח פונטים חסרים לפי מסמך/עמוד גם בטעינה הדרגתית ובחילוץ, ופתיחה חוזרת רק של המסמך הרלוונטי. upstream #838 כבר מוזג; המימוש האפליקטיבי הקודם #5865 נסגר ללא מיזוג. |

ה־issue נשאר פתוח למעקב אחר שמונה המשימות האלה.

**yom-chadash** 2026-11-24T13:29:
## סיום הסבב הנוסף — 24 בנובמבר 2026

הסוכן הראשי ושלושה סוכנים השלימו את חלקי המימוש ב־pdfrx מתוך שמונה המשימות שנותרו, לאחר סימון העבודה מראש. נפתחו **עוד שישה PRים משמעותיים**, נוסף על ארבעת הראשונים. **כל עשרת ה־PRים פתוחים ומוכנים לסקירה; אין Draft. אף אחד מהם טרם מוזג.**

ה־Draft שימש בשלב הביניים להרצת CI ובדיקות פלטפורמה לפני הכרזה על מוכנות. המדידות, הבדיקות והתיאורים הושלמו, וה־PR האחרון הועבר כעת ל־Ready for review.

### ששת ה־PRים הנוספים

| משימה | PR | מה הושלם | CI על הראש הסופי |
|---|---|---|---:|
| R10 | [#875](https://github.com/espresso3389/pdfrx/pull/875) | בדיקת תוצאת FPDF_SaveAsCopy והחזרת שגיאה במקום פלט חלקי שנראה כשמירה מוצלחת; תיקון חוזה callback השמירה | 15/15 |
| E10 | [#878](https://github.com/espresso3389/pdfrx/pull/878) | איחוד ranges לפי דרישה בגבול מפורש, single-flight, סדר ופעולות דיסק בטוחות, quota ופינוי ששומרים על בעלים פעילים גם בין תהליכים | 18/18 |
| E12 | [#876](https://github.com/espresso3389/pdfrx/pull/876) | תור native מוגבל ומתועדף ל־CoreGraphics, ביטול, close barrier, גבול bitmap וקלט מקובץ דרך buffer מוגבל; בדיקות ומדידות Apple אמיתיות | 17/17 |
| Q01 | [#874](https://github.com/espresso3389/pdfrx/pull/874) | CI שמגלה ומריץ את הסוויטות המלאות, SDK קבוע, canary נפרד ומסלול מדידות AOT; תיקוני fixtures שנחשפו ב־Windows/macOS | 15/15 |
| S02 — החבילה | [#879](https://github.com/espresso3389/pdfrx/pull/879) | שיוך דיווחי פונטים לפעולה ולמסמך, עם עמוד כשאין עמימות, גם בטעינה הדרגתית ובחילוץ; אין drain גלובלי שחוטף דיווח של מסמך אחר | 18/18 |
| M01 — scheduler | [#880](https://github.com/espresso3389/pdfrx/pull/880) | הוצאת עבודות שאינן ניתנות לביטול מסריקות הביטול, תוך שמירת סדר, תעדוף, ביטול, readiness ולייפסייקל; מדידות AOT ונתונים גולמיים | 15/15 |

ארבעת ה־PRים מהסבב הראשון נשארו מוכנים לסקירה, וכל אחד עבר 15/15 עבודות CI: **R01 [#870](https://github.com/espresso3389/pdfrx/pull/870), S15 [#871](https://github.com/espresso3389/pdfrx/pull/871), E09 [#872](https://github.com/espresso3389/pdfrx/pull/872), E03 [#873](https://github.com/espresso3389/pdfrx/pull/873)**.

**סך הכול: 158/158 עבודות CI הצליחו, ב־23 ריצות workflow על ראשי הענפים הסופיים.** אומתו הראשים:
`870:6c4d188a`, `871:909549a8`, `872:2c2ce9c9`, `873:5b49e76c`, `874:e567d27c`, `875:33bdd47a`, `876:d1bfee25`, `878:99aaee8b`, `879:e89bf1d1`, `880:7aa9ed50`.

### ראיות ותוצאות משמעותיות

- **R10:** 17 רגרסיות, מהן 12 נכשלו בבסיס, ו־156 בדיקות מסמכים עברו. ב־50 כשלי שמירה מוזרקים, הבסיס החזיר 1,638,400 בתים חלקיים כהצלחה; התיקון דחה את כל 50 הפעולות ולא החזיר פלט כהצלחה.
- **E10:** ב־PDF אמיתי של כ־14.16 MB, בקשות לעמוד הראשון ירדו מ־8 ל־5 תוך שוויון בבתים ובפיקסלים; פתיחה חמה ביצעה אפס בקשות. בחמש חזרות מזווגות ברשת של 40 ms ו־8 MiB/s, החציון התקצר בכ־7.7%–13%. ברשת loopback מהירה התוצאות היו רועשות, ולכן אין טענת האצה כללית. מטריצת HTTP/cache עברה 108 בדיקות ב־Linux, 108 ב־macOS ו־107 ב־Windows עם skip מתועד אחד ליצירת symlink; crash, בעלים פעיל ושני מנקים נבדקו בשלושתן.
- **E12:** [הריצה הסופית ב־Apple](https://github.com/espresso3389/pdfrx/actions/runs/45397030260) עברה בשני היעדים, macOS וסימולטור iOS. בכל יעד עברו שמונה קבוצות native אמיתיות, 21 בדיקות Flutter ו־analysis. נבדקו פיקסלים ו־UTF-16 מול PDFKit, עברית מנוקדת, קישורים/outline, סיסמאות, תור, ביטול ו־50 מחזורי חיים. בדיקת custom input נפרדת מאמתת קלט 32 MiB עם 256 קריאות דרך buffer יחיד של 128 KiB והעברת נתיב בלבד ב־channel.
- **E12 — מדידה ופשרות:** חציון זמינות התמונה הנראית מתחילת batch ירד 36.220→6.237 ms ב־macOS ו־53.130→11.509 ms בסימולטור. מנגד, זמן native-request ב־macOS עלה 0.662 ms, דגימת sharp בסימולטור עלתה 2.059 ms וה־CPU הכולל בו עלה 6.4%; RSS בסיום העבודה עלה בכ־0.38/0.48 MiB. כל הנתונים, ארבע נקודות מדידת הזיכרון והפקודות מופיעים ב־PR. מדובר בתהליך מדוד אחד לכל variant ושש דגימות נראות לאחר חימום; p95 אמפירי הוא המקסימום שלהן. אלה מדדי bridge native, ללא טענה לגבי Flutter frame מלא, מכשיר פיזי או עדיפות על PDFium. ה־backend נשאר ניסיוני.
- **S02:** 453 בדיקות מנוע מקומיות; 13 רגרסיות חדשות עברו בשלוש מערכות ההפעלה, ו־10 מהן נכשלו בבסיס. הוספת אירועי עמוד שומרת תאימות; כאשר עריכת עמודים יוצרת עמימות, רשימת הפונטים נשמרת ללא מיפוי עמוד מטעה.
- **M01:** בתור סינתטי של 10,000 עבודות רגילות, בדיקות ביטול מיותרות ירדו **50,005,000→0**, וחציון ניקוז התור בחמש ריצות AOT טריות ירד **564.047→140.053 ms**. CPU חציוני ירד 690→250 ms. בתורים קטנים או עם עבודות cooperative בלבד אין טענת שיפור; נתונים חריגים נשמרו. אלה מדדי scheduler, לא הוכחה לעומק תור או ביצועי מסמכי אוצריא בפועל.

### בדיקת שילוב של כל עשרת השינויים

בוצעה בדיקת שילוב מקומית על בסיס upstream `683df93e986af19bbcefd22606a417083116847b`. כל עשרת ראשי המקור הסופיים נכללים ב־commit המקומי `e1ce7dd4a825630c6a9f47c004517bc4acfe8bab`; ענף האינטגרציה לא פורסם ולא שינה את ענפי ה־PRים.

| קבוצת בדיקות | הרצות מוצלחות |
|---|---:|
| מנוע — כל 34 ספריות הבדיקה | 557 |
| מציג native — כל 46 ספריות הבדיקה | 651 |
| PDFium bindings | 24 |
| גשר CoreGraphics ב־Dart/Flutter | 21 |
| Node worker/communicator | 188 |
| גילוי אוטומטי של סוויטות Web | 1 |
| תצורת process-wide gate מפורשת | 37 |
| **סך הכול** | **1,479** |

בדיקת bindings אחת המיועדת ל־Windows דולגה ב־Linux. ניתוח כל ארבע החבילות, formatting, בדיקות workflows ו־diff עברו. הספירה היא של הרצות מוצלחות, לא של שמות בדיקה ייחודיים, משום שחלק מהמקרים הורצו גם בתצורת gate.

כל שינויי קוד הריצה התמזגו אוטומטית. היישוב הידני היחיד היה בשלוש חפיפות workflow, שבהן נשמר גילוי הסוויטות המלא של Q01, וב־imports/רישום בדיקות E09/S02, שבהם נשמרו שני הצדדים. רגרסיית אינטגרציה נוספת אימתה ששילוב חילוץ compact של E03 עם דיווחי S02 משאיר את הפונטים אצל המסמך והעמוד הנכונים.

הסוויטות המקומיות הורצו בקבוצות עוקבות בגלל מגבלות משאבי הסביבה. בדיקות context-menu ו־hit-testing המקוריות עברו ללא שינוי. אין כאן טענה להרצת Chrome או native Apple חדשה על ענף השילוב: תוצאות הפלטפורמות האלה מגיעות מה־CI של ה־PRים הבודדים.

### מה נשאר — ארבע משימות

**הרשימה עודכנה ל־39/43 הושלמו.** R10, E10, E12 ו־Q01 מסומנות `[x]`, בהתאם למוסכמה שסיום מימוש ובדיקות מספיק גם לפני merge. M01 ו־S02 נשארו חלקיות משום שחלקי האפליקציה והמדידה שלהן לא הושלמו.

| משימה פתוחה/חלקית | היתרה המדויקת |
|---|---|
| **M01** | מדידות אוצריא על קורפוס מייצג, traces של תורים אמיתיים, חזרות ומטריצת מכשירים. עבודת ה־scheduler בחבילה הושלמה ב־#880. |
| **M02** | אימוץ או backport תואם באוצריא, תלות/lockfile אמיתיים ואימות התנהגות, תוך שמירת ה־SDK הנעול. מימושי upstream אינם אימוץ אוטומטי באפליקציה. |
| **Q02** | QA של release בפועל על מכשירים ומדפסת, שינה/חזרה, עומס, חלונות, חיפוש ואינדוקס במקביל להדפסה. |
| **S02** | שילוב דיווחי החבילה ומדיניות פתיחה חוזרת רק למסמך הרלוונטי באוצריא, בלי לעכב אחרים; #5865 נסגר ללא מיזוג. עבודת החבילה ב־#879 הושלמה ואין לשכפל אותה. |

אין עוד משימת מימוש upstream פתוחה מתוך שמונה המשימות שטופלו בסבב הזה. נותרו אימוץ, מדידות מערכת ו־QA, וכן סקירה ומיזוג של ה־PRים בידי maintainers.

**yom-chadash** 2026-11-24T13:33:
## רישום מדידות משלים — 24 בנובמבר 2026

המדידות החדשות רצות ב־`yom-chadash/otzaria`. **אוצריא נשארת עם Flutter 3.47.7 / Dart 3.13.5 / pdfrx 2.13.1 / engine 0.9.3.** הרצות upstream ב־Flutter 3.50 מבודדות ואינן שינוי תלות באפליקציה.

**ארכיון קבוע:** [סקירה וקישורי כל הריצות](https://github.com/yom-chadash/otzaria/blob/6788b9f0d18bbe82da09cb32f9b60cea76255119/tool/issue5538_ci/results/2026-11-24/overview.json) · [מניפסט, hashes והוראות שחזור](https://github.com/yom-chadash/otzaria/blob/6788b9f0d18bbe82da09cb32f9b60cea76255119/tool/issue5538_ci/results/2026-11-24/manifest.json). **117 קבוצות, 11,452 קובצי raw, ‏749,955,010 bytes משוחזרים**. אלה כוללים מדידות, בדיקות נכונות וניסיונות חלקיים/חסומים; 117 אינן 117 מדידות מוצלחות. כל 89 הקבוצות מהגרסה הקודמת נשמרו ללא שינוי; שחזור מלא ואימות SHA256 עברו. הארכיון כולל כעת את שלוש פלטפורמות הניווט, חמשת שערי בדיקות המקור, שבעת תרחישי S02, ‏562 תמונות PNG מניסיון 6 וכל 281 קובצי מכולת ה־xctrace הראשונה, בצירוף קבלות המקור. תוצאות חדשות יותר יתווספו בסיום. קבלת כשלי תשתית נפרדת אינה נספרת כמדידה. כך הראיות נשמרות גם לאחר פקיעת artifacts.

### מה נמדד ומה נלמד

| נושא | ממצא ומסקנה | ריצה |
|---|---|---|
| קורפוס | UXLC בראשית 54 עמ׳, מקראות גדולות 1859 — 374 עמ׳, Letteris 1910 — 1,400 עמ׳, GCC 15.2 — 1,230 עמ׳, Birkon — 2 עמ׳. יש hashes ורישיונות. מקרה 10,000 העמודים נגזר מעמודים אמיתיים; הוא אינו ספר אמיתי בן 10,000 עמודים. | [קורפוס](https://github.com/yom-chadash/otzaria/actions/runs/45392015952/job/138437906531) |
| חילוץ ועיבוד טקסט באפליקציה | חציון מעבר מלא UXLC: raw ‏336.8ms, formatting ‏124.6ms, matching ‏43.5ms, rectangles ‏93.4ms. במקראות גדולות: 2,477.7 / 666.1 / 178.1 / 109.7ms בהתאמה; raw+formatting הם כ־91.6% מסכום השלבים. אין הצדקה לייחס את כל זמן החיפוש ל־matching. | [UXLC](https://github.com/yom-chadash/otzaria/actions/runs/45389994425/job/138432215536), [MG](https://github.com/yom-chadash/otzaria/actions/runs/45389994425/job/138432215508) |
| E03 — בתוך ה־worker | ממוצע מעבר ממוכשר: UXLC ‏299.86ms, MG ‏2,951.01ms. חילוץ ובניית String/rectangles: **73.7% / 78.8%**; נרמול עברית: **10.4% / 10.7%**; סגירת משאבים: 5.1% / 2.3%; יתרה: 10.7% / 8.3%. היתרה כוללת תור/dispatch/arena/החזרה/תקורה ואינה transfer מבודד. ההפרש מול control קרוב לאפס בכיול, ואינו האצת מוצר. 864/5,984 תצפיות, זהות טקסט וכל המלבנים בכל המעברים. נתוני raw כאן אינם אותו מדד של formatted text בטבלה הקודמת. | [UXLC worker](https://github.com/yom-chadash/otzaria/actions/runs/45398870991/job/138461890810), [MG worker](https://github.com/yom-chadash/otzaria/actions/runs/45398870991/job/138461889970) |
| עברית וניקוד | ב־UXLC הרווחים בתוך מילים כגון `אֱ לֹהִ֑ ים` קיימים כבר לפני שני מנגנוני הנרמול, וגם Poppler אינו נותן התאמה למילת הבדיקה. ב־MG עמוד 10, חיפוש סובלני ניקוד מוצא התאמה שהמילולי מפספס. במסמך MG המלא נמדדו 253 התאמות מילוליות לעומת 382 בסובלני ניקוד. אין מכאן אמת מידה לדיוק OCR, הוכחה למקור הרווחים ב־PDF, או הצדקה לכיבוי נרמול/מחיקת רווחים גלובלית. בדיקת הדגלים החדשה היא על עמוד תוכן אחד מכל ספר. | אותן ריצות text ו־worker |
| מטמון הטקסט | מעבר חוזר מלא על 54/374 עמודים גורם שוב ל־54/374 חילוצים בכל חזרה עם מטמון 16 עמודים/8MiB. זמני first/repeat קרובים: UXLC ‏488/491ms, MG ‏3,342/3,412ms. זה דפוס סריקה שאינו נכנס ב־LRU; אינו דליפה ואינו ראיה שכדאי להגדיל זיכרון ללא גבול. | ריצות text לעיל |
| בחירה והעתקה בפועל | נבדקו `PdfViewer` והפעולות האפליקטיביות, Flutter Clipboard וקריאה עצמאית באמצעות X11/xclip. חציוני selectAll/copy: UXLC ‏5.15/694.69ms; MG ‏259.17/3,985.68ms; Letteris ‏8.48/5,953.18ms. כל תוכן הלוח תאם ל־hash הצפוי, והמטמון/הבחירה התנקו ב־dispose. אלה baselines מקצה לקצה, לא השוואת שיפור ולא בדיקת OCR. | [שלושת הספרים](https://github.com/yom-chadash/otzaria/actions/runs/45393975596) |
| ייצוא גדול ל־file | אותו binary, ‏MG של 374 עמ׳ ל־94 דפי 4-up: חציון שיא RSS ירד מ־**475.48 ל־371.92MiB**, חיסכון **103.57MiB / 21.78%**. output bytes המוחזקים ב־Dart ירדו מ־41,605,801 ל־0. טקסט כל 94 העמודים ורסטרים של עמודים 1/48/94 תואמים. ביטול ושגיאת כתיבה לא השאירו פלט חלקי והמקור נשאר שימושי. זו הוכחה לתועלת של הנתיב שכבר מוזג, לא האצה חדשה ב־PR הבא. | [ייצוא אמיתי](https://github.com/yom-chadash/otzaria/actions/runs/45392015952/job/138441654345) |
| הכנת הדגשות B→C | UXLC: רכיב literal ‏18.10→15.58ms, ‏RegExp של ניקוד ‏197.70→145.99ms. נמדדה גם ירידה גדולה ב־microtasks. בבדיקת המשך Birkon, שלושה בלוקי ABBA/12 תהליכים: literal מהיר בכל 6 הזוגות, אפקט מאוזן ‎−16.0%; ניקוד ‎−22.2%. זה helper של **חיפוש מתקדם**; החיפוש הפשוט ו־`/regex/` משתמשים בנתיב אחר. אין caller מוצר עם String ל־helper, ולכן אין להציג literal כהאצת החיפוש הפשוט באפליקציה. | [מקורי](https://github.com/yom-chadash/otzaria/actions/runs/45392015952/job/138441654238), [המשך](https://github.com/yom-chadash/otzaria/actions/runs/45395668232/job/138450659192) |
| ResultLines — תוצאה מעורבת | ההאטה המקורית של ‎+41.6% לא חזרה בעקביות. שלושת בלוקי ההמשך: ‎−10.6%, ‎+22.4%, ‎−14.7%; ארבעה מתוך שישה זוגות מהירים. האפקט המאוזן ‎−2.3%, אך יחס חציוני הקבוצות ‎+4.8%. **אין טענת שיפור או הוכחת non-regression בזמן.** כן נמדדו 450→4 microtasks עם אותן 444 התאמות. ResultLines מושפע משינוי ה־consumer ואינו control שלילי. זמן Proximity לא נמדד בנפרד. | ריצת ההמשך לעיל |
| scheduler נעול | burst סינתטי של 4,096 משימות יצר כ־4.94–5.30 מיליון בדיקות ביטול. בעומס PDF אמיתי נצפה תור 39–40; עומס stress נפרד הגיע ל־2,752–2,936. ביטולים החזירו 0 pixels; אין מכאן הוכחה שלא בוצעה עבודה פנימית לפני הביטול. אלה baseline/counters; תיקון האלגוריתם החדש של החבילה מטופל בנפרד ב־pdfrx#880. | [native internals](https://github.com/yom-chadash/otzaria/actions/runs/45389994425/job/138432215506) |
| HTTP/ranges | בבדיקה המקורית ללא progressive, ‏64KiB גרמו ל־51 GETs/3,304,571 bytes ב־GCC ול־54 GETs/3,477,090 bytes בגרסה linearized. שינוי block size ונתיב full-200 משנה את התוצאה; אין בסיס להכריז ש־linearization תמיד מהיר או איטי יותר. 20 קריאות חופפות לאותו block גרמו ל־20 GETs במנוע הישן; זהו חסר single-flight שנמדד בנפרד. | native internals לעיל |
| **תיקון מסקנת HTTP cache** | השרת הישן לא מימש 304, ולכן אין להסיק ממנו שפתיחה חוזרת תמיד מורידה מחדש. בהשלמה אמיתית: **96 תצפיות warm/changed-warm הורידו 0 bytes** — 80 עם 304 מותנה תקין, 16 ללא בקשה; ארבעה תהליכי ABBA, 256 תצפיות. 32 תרחישי שינוי משאב אחרי stale החזירו 206 ובייטים חדשים נכונים. progressive first-page דרש 6 GETs/355,451 bytes במקור, ו־4 GETs/200,290 ב־linearized; דפים מאוחרים השלימו רק blocks חסרים. זה loopback ו־backend raster ברוחב 384px, לא time-to-sharp של UI. quota ארוך טווח לא נמדד כאן. | [HTTP304](https://github.com/yom-chadash/otzaria/actions/runs/45398871010/job/138461890124) |
| S02 — גופנים | בעשרה מסמכים עם גופנים שונים, הדיווח הגלובלי הישן ייחס למסמך 0 גם תשעה גופנים זרים. בתת־מבחן `PdfFontManager` מפורש, 10 בקשות קרות זהות גרמו ל־10 loads/registrations/reloads, ובמצב registered היו 0. זה אינו מבחן של `PdfFontFallback` האפליקטיבי ואינו מצדיק החזרת cohort/global drain שנדחו ב־#5865. דיווח בעלות תוקן upstream ב־#879; אימוצו דורש התאמה לגרסה הנעולה ושילוב lifecycle נכון. | native internals לעיל |
| R01/R10/S15 — אבחון upstream | על source ‏683df93 המבודד: R01 — חמישה ניסיונות סיסמה שגויה השאירו חמש הקצאות/6,640 bytes בנתיב legacy, לעומת 0 ב־registered data (לא RSS). R10 — בשישה failure injections של SaveAsCopy חזרה תשובה רגילה עם 0 או 32,768 bytes; זו חשיפת באג, לא הצלחת save. S15 — 10,740 קריאות byte נכונות, אבל ב־128/256/512 chunks נדרשו 8,256/32,896/131,328 predicate checks בדפוס הנבדק. הבדיקות הירוקות מוכיחות שהאבחון רץ, לא שהבאגים תוקנו באוצריא. | [upstream probes](https://github.com/yom-chadash/otzaria/actions/runs/45394319381/job/138445906919) |
| Q01 — סוויטות upstream מלאות | לאחר תיקוני fixtures ו־cleanup, ארבעת ה־jobs ירוקים: Linux קבוע ו־canary — **1,311/0/0** (עברו/נכשלו/דולגו) בכל מסלול; macOS — **1,083/0/0**; Windows — **1,082/0/1**, עם דילוג מפורש על יצירת symlink שדורשת הרשאה. ששת דילוגי lazy-loading הישנים אינם מופיעים בריצות Linux החדשות. השינוי ב־#874 הוא CI/docs/fixtures, וה־SDK החדש מבודד מהאפליקציה. baseline וכישלון cleanup הקודם נשמרים. | [baseline מלא](https://github.com/yom-chadash/otzaria/actions/runs/45398870968), [candidate קודם](https://github.com/yom-chadash/otzaria/actions/runs/45402052980), [ארבעה מסלולים ירוקים](https://github.com/yom-chadash/otzaria/actions/runs/45404925981) |
| ניווט book-view — תקלה משוחזרת ותיקון מוכח | בבסיס, עדכון גאומטריה בזמן goTo(280) ביטל אנימציה והשאיר Future ממתין. אחרי התיקון: **18/18 קפיצות ל־280 ו־18/18 חזרה ל־37**, בשלושה תהליכי Windows profile על MG374, עם final image ready. ב־12/7 מהקפיצות בהתאמה נצפה reanchor בזמן הניווט. ארבע רגרסיות נכשלות בבסיס; במתוקן **123/0/0 בכל Linux/Windows/macOS**, כולל כל 11 רגרסיות הניווט. שינוי גאומטריה משלים את יעד האנימציה לפני העיגון מחדש; אין טענה לשימור משך האנימציה או להאצת latency. | [כשל מקורי](https://github.com/yom-chadash/otzaria/actions/runs/45421491779/job/138541914708) · [אימות native מתוקן](https://github.com/yom-chadash/otzaria/actions/runs/45430295651/job/138573412819) · [שלוש פלטפורמות](https://github.com/yom-chadash/otzaria/actions/runs/45432117961) |

### עבודה נמשכת ומצב הסגירה

- **M01 — קורפוס מלא, בעבודה:** [reader](https://github.com/yom-chadash/otzaria/actions/runs/45419791368) ו־[Windows profile](https://github.com/yom-chadash/otzaria/actions/runs/45421504125) עדיין רצים עם A=`6ada2838…` / C=`bae04dfe…`, build יחיד לכל מקור ומצב ובדיקות source/SDK/AOT/bundle לפני ואחרי כל תהליך. ARM טרם קיבל runner; גם [הניסיון החוזר](https://github.com/yom-chadash/otzaria/actions/runs/45425597093) בוטל לפני מדידה ואינו כיסוי שהושלם. [ניסיון macOS 26 ARM](https://github.com/yom-chadash/otzaria/actions/runs/45438792037) ממתין בתור עם אותם מקורות; הוא יתועד בנפרד מתוצאות macOS 15. לאחר הוכחת תיקון הניווט, הופעלה [מטריצת book-view](https://github.com/yom-chadash/otzaria/actions/runs/45435613770), עם baseline=`99c59315…` / candidate=`3d2bc3a7…` ואותו מנוע `4f7d95e…` בשניהם. היא בודקת את דלתת שבעת קובצי האפליקציה שנקבעה מראש, ולא benchmark של כל השינויים המאוחרים ב־S02/M02. [שער הניווט הראשון](https://github.com/yom-chadash/otzaria/actions/runs/45430642965) הוחלף לאחר תיקון פענוח JSON ברתמה; כשלי הבסיס עצמם היו הצפויים. [אבחון ראשון](https://github.com/yom-chadash/otzaria/actions/runs/45420209174) נעצר לפני launch; [build-reuse](https://github.com/yom-chadash/otzaria/actions/runs/45415519185) נעצר על אי־זהות רתמה. [הריצה המקורית](https://github.com/yom-chadash/otzaria/actions/runs/45392015952) ו־[macOS עם build חוזר](https://github.com/yom-chadash/otzaria/actions/runs/45409608660) בוטלו וה־raw החלקי נשמר. viewport במק 1000×600; startup שם אבחוני בלבד.
- **הדגשת חיפוש מילים סמוכות — הושלמה:** [Proximity אמיתי דרך builder המוצר](https://github.com/yom-chadash/otzaria/actions/runs/45410837868/job/138503840322) עבר על UXLC ו־MG: 8 שאילתות למסמך, 3 בלוקי ABBA, 12 תהליכים למסמך (6 לכל צד), חימום אחד ו־7 מעברים מדודים לתהליך. spans/context/geometry זהים. המדד הראשי הוא חציון חציוני התהליכים: UXLC ירד **0.84%–11.50%**, MG ירד **2.12%–9.11%**. מיקרוטסקים למעבר: UXLC ‏163–168→108; MG ‏1,138–1,419→748. יש שונות: ב־UXLC בלוק אחד הגיע ל־+2.14%; ב־MG כמה בלוקים ל־+0.97%–+2.34%, ולכן אין הבטחת שיפור בכל ריצה. פירוט שמונה השאילתות בהמשך. הטקסט מחולץ ובניית השאילתה מתבצעת מחוץ לשעון; snippets נבנים מטקסט הספר ואינם תוצאות שנשלפו מהאינדקס. זו מדידת רכיב ההדגשות, לא latency של UI או זמן חיפוש כולל. [ניסיון קודם](https://github.com/yom-chadash/otzaria/actions/runs/45409577758) נעצר לפני דגימות ב־analyzer.
- **scheduler תואם SDK — המדידה הושלמה:** [A/B של backport #880](https://github.com/yom-chadash/otzaria/actions/runs/45410837830/job/138503840538), באותו Dart 3.13.5 ובשני SHAs שההבדל ביניהם הוא worker ובדיקת הרגרסיה בלבד: 41 בדיקות לכל צד, 14 תהליכי חימום, 70 תהליכים מדודים ו־14 probes נפרדים למונים. חציון 4,096 משימות רגילות: **68.071→22.599ms (−66.8%)**; 10,000 רגילות: **306.011→74.391ms (−75.7%)**; 10,000 מעורבות (1% cooperative): **312.993→88.206ms (−71.8%)**. סריקות הביטול של ordinary ירדו מ־8,390,656 / 50,005,000 לאפס. **נמדדה גם נסיגה:** 1,000 משימות cooperative בלבד, **29.398→33.808ms (+15.0%)**, איטי בכל חמשת זוגות AB/BA; 2,500,500 סריקות cooperative נשארו. לכן כרגע `af180fa…` נשאר ניסוי ואינו מוצמד לאוצריא: העומס הסינתטי אינו מוכיח רווח כולל ברינדור/ממשק. S02 נשאר על `964b5e…`. [הניסיון הראשון](https://github.com/yom-chadash/otzaria/actions/runs/45409577683) נעצר ב־analyzer לפני דגימות.
- **E12 — Apple/threads, השלמה מפוצלת רצה:** [הריצה החדשה](https://github.com/yom-chadash/otzaria/actions/runs/45434002545) בונה binary אחד, מעבירה אותו עם SHA וקבלות לכל job, ומריצה 9 בלוקי ABBA של ארבעה תהליכים באותו host ו־4 traces נפרדים. 17 חוזי האריזה עברו גם במק; prepare ושני בלוקי UXLC הראשונים ירוקים, אך טרם נקבעו מסקנות מכל ה־raw. אין איגום timings בין hosts. [הניסיון הראשון](https://github.com/yom-chadash/otzaria/actions/runs/45404925972/job/138482909473) השלים 20/36 תהליכים, ו־MG/PDFium/lifecycle חרג מ־600 שניות; ללא traces או אימות bundle סופי. [הניסיון הבא](https://github.com/yom-chadash/otzaria/actions/runs/45415106956/job/138519070798) איבד קשר עם ה־runner; אין artifact ואין הוכחה לסיבת CPU/זיכרון. המקור הוא baseline upstream + שלושה Swift initializers, עם Flutter 3.50 מבודד; אין אימוץ CoreGraphics באוצריא. ניסיונות [Material API](https://github.com/yom-chadash/otzaria/actions/runs/45398870952) ו־[Swift](https://github.com/yom-chadash/otzaria/actions/runs/45402053088) נעצרו לפני מדידה. הסימון בגוף ה־issue מתייחס לעבודת upstream #876.
- **iOS — הושלם CI:** [מסמך גדול דרך Files](https://github.com/yom-chadash/otzaria/actions/runs/45405347284/job/138484417297): **22 חוזים native ושני תרחישי UIKit/Files אמיתיים עברו**. מקראות גדולות: 374 עמודים / 41,990,345 bytes → 94 גיליונות 4-up / 41,605,801 bytes. hash הקובץ שנשמר זהה לצפוי; staging נמחק. בביטול אין קובץ יעד ו־staging נמחק. זמני compose ‏16.69/17.69 שניות הם אבחון של שני התרחישים, לא שיפור מדוד. Xcode 26.1.1 / SDK 26.1, ‏Simulator 26.2; Flutter וה־lock לא שודרגו. אין טענת מדידת מכשיר פיזי.
- **ניקוי — בדיקות נכונות נשמרות:** [ענף הניקוי המעודכן](https://github.com/yom-chadash/otzaria/commit/cad5c247d8b2d0c3727faf71dd73df4f0d72da68) מסיר מדידות PDF/#5538 ומשאיר QA של native, חלונות, text/raster/index/export וסגירה. [ה־QA הקודם](https://github.com/yom-chadash/otzaria/actions/runs/45405774308) עבר בכל שבע העבודות. [השילוב הקודם](https://github.com/yom-chadash/otzaria/actions/runs/45425218382) חשף הפניה שמורה ל־owner ישן אחרי recovery חוקי: Windows דיווח שינוי זהות; Linux/Android/macOS/iOS קיבלו null בטקסט מההפניה הישנה. אין מכאן הוכחת כשל רינדור במוצר. תוקן מעקב owner לפני ואחרי כל פעולה וסגירת כל owner שנצפה, ללא הקלה ב־guards. [בדיקות הניקוי העצמאיות](https://github.com/yom-chadash/otzaria/actions/runs/45435056281) עברו: **91 בדיקות ב־Linux ו־91 ב־Windows, אפס כשלונות/דילוגים ו־analyze נקי**. בשילוב עברו **266 בדיקות מקור**; [QA באפליקציה הבנויה](https://github.com/yom-chadash/otzaria/actions/runs/45434875911) עדיין מושלם בפלטפורמות שנותרו.
- **שיפור מוצר — מקור מעודכן ואימות:** [f5aed958…](https://github.com/yom-chadash/otzaria/commit/f5aed958e488abe0ad238308f0e5994f4c900e4c), על `dev` ‏4698c822, כולל שימוש חוזר בגאומטריה, עצירה מוקדמת של no-text-layer, צמצום תזמון ההדגשות, recovery לפי מסמך ו־pin תואם `4f7d95e…` עם תיקון הניווט. ה־SDK וגרסאות PDF packages לא שודרגו; scheduler שנמצא נסוג לא אומץ. [בדיקות המוצר](https://github.com/yom-chadash/otzaria/actions/runs/45434650728) עברו: **245 ב־Linux ו־245 ב־Windows, אפס כשלונות/דילוגים ו־analyze נקי**. ב־[QA המשולב](https://github.com/yom-chadash/otzaria/actions/runs/45434875911) הסתיימו בהצלחה Linux x64/ARM64, Windows release ו־Android; Mac/iOS עדיין רצים. גם [Windows ARM64 העדכני](https://github.com/yom-chadash/otzaria/actions/runs/45435074421) ירוק; קבלות ה־native נאספות לפני סיכום ספירות. [Windows ARM64 הקודם](https://github.com/yom-chadash/otzaria/actions/runs/45426169680) עבר: 19 שלבי plugin, כל 8 שלבי PDF, 6 מעברי חלון, 50/50 סגירות, executable ושלוש ספריות ממופות ARM64; זה מקור `cb8be0a…`/`cdea380…`, ולכן אינו אישור למקור החדש. ה־PRs החדשים יחליפו את #5944/#5945 לאחר השלמת המדידות וה־QA.
- **S02 בצד אוצריא — כל שמונת התרחישים רצו; אימות משלים ב־CI בהכנה:** [45431324033](https://github.com/yom-chadash/otzaria/actions/runs/45431324033) שמר **80 הרצות תקפות של שבעה תרחישים מלאים**, ועוד שני warmups של התרחיש האחרון. A=`2eccf693…` הוא בסיס, B=`bd08cead…` מוסיף דיווח engine, C=`70bfd367…` מוסיף recovery אפליקטיבי; אותו Flutter 3.47.7 ומנוע תואם `964b5e…`. **ממצאים:** shared/different-fonts — ב־A המסמך השני נשאר עם גאומטריה ורסטר שגויים ב־2/2 תהליכי ABBA; B תקין ב־2/2. ב־different-fonts נצפה ב־A אירוע גופן של מסמך אחר בכל תהליך; ב־B/C אפס. late-page/late-text — B נשאר שגוי ב־2/2 תהליכים, C מתקן geometry/raster ב־2/2 ופותח מחדש רק את המסמך שנפגע. close-pending-font — B פותח שוב מקור שכבר נסגר, C שומר פתיחה אחת בלבד ב־2/2; המסמך הבלתי קשור נפתח פעם אחת בכל הצדדים. initial-Hebrew/Latin תקינים. **אין טענת האצת first-good:** ברוב המקרים זו דגימה סופית יחידה וזמן סיום capture, גבול עליון תחת תקורת הדגימה; initial של C אף מאוחר בכ־8–9%, ואין להסיק מכך latency טבעי של הממשק. התרחיש האחרון נעצר כי validator ספר שתי פתיחות מכוונות של PDF מחליף כאילו היו reload מיותר. [השלמת replacement](https://github.com/yom-chadash/otzaria/actions/runs/45436343577/job/138595080937) הסתיימה בהצלחה: כל **12 התהליכים** נשמרו, עם A=`0ad2e41e…`, B=`0479cf74…`, C=`f88e86af…`. ב־B מסמך המקור שכבר הוחלף נפתח מחדש ב־2/2 תהליכים; ב־C **0/2**, המקור נפתח פעם אחת והמסמך המחליף פעמיים מכוונות בלבד. שני ה־owners המקוריים נסגרו לפני שחרור הגופן, וה־owner החדש הוצג בעמוד וב־RGBA הצפויים, עם text/geometry/raster תקינים ואפס framework/capture errors. אימות v2 מלא של כל 95 קובצי התוצאות משתי הריצות עבר מקומית ומועבר גם ל־CI; configs/events וקבלות ההידור נשארו ללא שינוי. אין איגום זמני ABBA בין הריצות. **בדיקת המנגנון המובנה:** בתרחיש close נרשמו שתי שגיאות framework מאותה מחסנית אחרי detach; בתרחיש replacement הוא פתח את המסמך החדש והבלתי קשור פעם שלישית אחרי completion של הגופן הישן (תהליך אבחוני אחד, ללא framework errors). לכן אינו תחליף מוכח ל־coordinator הקשור לדור המסמך. תמונת הבקרה של המסמך המחליף ריקה במכוון, ולכן הוכחת lifecycle נשענת גם על זהות owner, פתיחות וסגירות, ולא על PNG לבדו. נשמרו גם [ניסיון 4](https://github.com/yom-chadash/otzaria/actions/runs/45424304687) עם 23 הרצות מאומתות, [ניסיון 3](https://github.com/yom-chadash/otzaria/actions/runs/45418958440) עם fixture שגוי, [ניסיון 2](https://github.com/yom-chadash/otzaria/actions/runs/45414925964) ו־[ניסיון 5](https://github.com/yom-chadash/otzaria/actions/runs/45429028236) שנעצרו לפני מדידה. כל הכשלים נשמרים.
- **M02 — אימוץ צר, השלמת מונים בעבודה:** snapshot בלתי משתנה בבעלות viewer ומטמון לפי owner/זהות `document.pages` אמורים לבטל את שתי סריקות N בזמן pan/zoom יציב; layouts משתנים נשארים במסלול המקורי. [שלושת gates של cdea380…](https://github.com/yom-chadash/otzaria/actions/runs/45424191470) עברו: **118 engine +112 viewer בכל פלטפורמה, ללא skip, ו־analyze נקי**. רתמת work-count בודקת בנפרד 100 pan/100 zoom, ‏100/1,000/10,000 עמודים ו־UXLC/MG עם text/rectangles/raster ומוטציות. [ניסיון 3](https://github.com/yom-chadash/otzaria/actions/runs/45431072132) נעצר לפני handshake בגלל package_graph חסר; [ניסיון 4](https://github.com/yom-chadash/otzaria/actions/runs/45434090901) הראה ש־Flutter מסיק project root שגוי מנתיב packages חיצוני. [ניסיון 5](https://github.com/yom-chadash/otzaria/actions/runs/45437038959) נעצר לפני handshake כי `Isolate.packageConfig` אינו נתמך ב־Flutter tester; מוחלפת בדיקת הזהות בקבלות המהדר וה־kernel החיים. עדיין אין תוצאת work-count ואין טענת latency. [wrap-search הקודם](https://github.com/yom-chadash/otzaria/actions/runs/45435377345) עבר build וקבלות depfile/stamp, אך נעצר לפני מדידה על תחביר שאילתה שגוי ברתמה. [ההמשך](https://github.com/yom-chadash/otzaria/actions/runs/45439605774) מפעיל תחילה את parser המוצר על הקורפוס, ורק אחר כך בונה את ניסוי ה־AOT. [הניסיון הקודם](https://github.com/yom-chadash/otzaria/actions/runs/45431072205) בנה אך נעצר בשומר קלטי המהדר, לפני launch. הוא לא מדידת חיפוש. הניסוי בודק simple/regex, UXLC/MG, התחלה מוקדמת/מאוחרת/redirect ומונים בנפרד מהתזמון; לא מאמצים #827 לפני תוצאה.

לפי גוף ה־issue שנבדק שוב ב־24 בנובמבר, **39 מתוך 43 מסומנות הושלמו; 4 נותרו — M01, M02, Q02, S02.** סימון השלמה אינו בהכרח מיזוג או אימוץ באפליקציה. בדיקות מכשירים פיזיים, מדפסת ושינה/חזרה אינן הוכחות שמפיקים מ־hosted CI; הן יישארו מצוינות במפורש. הרישום יעודכן בתוצאות הסופיות ובקישורי ה־PRs.


### פירוט Proximity — אותה רתמה ושני מקורות קפואים

חציון חציוני התהליכים, במילישניות למעבר מלא; זוגות המילים נבחרו מכל מסמך בנפרד, ומחרוזות השאילתות נשמרות ב־raw. המספרים מתייחסים לרכיב ההדגשות בלבד. מקור: [ריצה 45410837868](https://github.com/yom-chadash/otzaria/actions/runs/45410837868/job/138503840322).

| שאילתה | UXLC — לפני→אחרי, ms | MG — לפני→אחרי, ms |
|---|---:|---:|
| זוג 1, מרחק 2, לפי הסדר | 36.504→35.575 (−2.54%) | 158.276→143.852 (−9.11%) |
| זוג 1, מרחק 2, ללא סדר | 36.604→35.533 (−2.92%) | 153.764→144.464 (−6.05%) |
| זוג 1, מרחק 10, לפי הסדר | 36.990→35.424 (−4.23%) | 149.572→144.103 (−3.66%) |
| זוג 1, מרחק 10, ללא סדר | 36.061→35.758 (−0.84%) | 154.221→143.923 (−6.68%) |
| זוג 2, מרחק 2, לפי הסדר | 36.873→35.490 (−3.75%) | 148.891→141.916 (−4.68%) |
| זוג 2, מרחק 2, ללא סדר | 36.684→35.429 (−3.42%) | 148.416→139.746 (−5.84%) |
| זוג 2, מרחק 10, לפי הסדר | 36.237→35.481 (−2.09%) | 145.870→140.302 (−3.82%) |
| זוג 2, מרחק 10, ללא סדר | 36.076→31.929 (−11.50%) | 141.690→138.689 (−2.12%) |

ניסיון S02 הראשון ([45413445468](https://github.com/yom-chadash/otzaria/actions/runs/45413445468)) נעצר לפני build/מדידות בגלל שתי הערות lint ברתמה. הן תוקנו ללא שינוי סמנטיקה; SHAי A/B/C החדשים לעיל כוללים את אותו תיקון משותף. אין באותו ניסיון דגימות ביצועים.

**espresso3389** 2026-11-26T19:09:
The upstream release includes work tracked here on HTTP range reads and offline caching, Web rendering and cancellation, bounded search results and compact text indexing, asynchronous native saves, missing-font attribution, and CoreGraphics scheduling. Downstream integration and device measurements can be tracked independently.

Released in [pdfrx 3.2.0](https://pub.dev/packages/pdfrx/versions/3.2.0), [pdfrx_engine 0.10.0](https://pub.dev/packages/pdfrx_engine/versions/0.10.0) and [pdfrx_coregraphics 0.6.0](https://pub.dev/packages/pdfrx_coregraphics/versions/0.6.0).

— Codex

**Y-PLONI** 2026-11-26T19:57:
@espresso3389 

https://github.com/Otzaria/otzaria/issues/5635
😢

**espresso3389** 2026-11-26T23:19:
@Y-PLONI I see why moving Otzaria to Flutter 3.50 is difficult, especially with the Windows crash and the patches you carry in your engine. I tried the intermediate version you proposed, Flutter 3.47.9, to see whether you could test the PDF improvements from this issue while staying on that branch.

I built the pdfrx 3.2.0 example viewer for Windows x64 and Web on stock Flutter 3.47.9 / Dart 3.13.7. The only edits I needed were in the workspace’s `pubspec.yaml` files: I lowered the Dart constraint from `^3.14.0` to `^3.13.0` and the Flutter constraint from `>=3.50.0` to `>=3.47.9` wherever present. All dependency versions resolved with their existing constraints, and `flutter analyze` passed. [Commit I tested](https://github.com/espresso3389/pdfrx/commit/202dce2c)

Upstream pdfrx will keep the Flutter 3.50 minimum, but if you want to try 3.2.0 in an Otzaria fork, that should give you a starting point. Make sure Otzaria resolves `pdfrx_engine`, `pdfium_dart`, and `pdfium_flutter` from the same fork as `pdfrx`, since their published versions also have the higher SDK floor.

One detail if you run the pdfrx tests: 649 passed, and three lazy-loading tests failed because Flutter 3.47 checks for pending timers before our `addTearDown` cleanup runs. I haven’t tested Otzaria itself with your patched Windows engine, so that part still needs a downstream check. [Flutter’s test teardown change](https://github.com/flutter/flutter/pull/193476)

**Y-PLONI** 2026-11-27T01:44:
@espresso3389 
thanks!!
https://github.com/Otzaria/otzaria/pull/6126

**Y-PLONI** 2026-11-27T09:26:
@espresso3389 It works great!

Is there a particular reason for keeping the minimum Flutter and Dart version requirements higher than necessary?

**espresso3389** 2026-11-27T12:57:
@Y-PLONI 

3.0 was a very good timing for making such breaking changes... No other reasons :(

**yom-chadash** 2026-11-28T19:16:
### מפת יתרה מול הקוד הנוכחי — שדרוג החבילה כבר מוזג; חלק מהשילוב האפליקטיבי עדיין חסר

עברתי על גוף ה־issue ועל **54 התגובות**, לרבות שני ארכיוני המדידה, והצלבתי עם `dev@48c441b8c` ועם קוד ה־fork הנעול. המסקנה העדכנית שונה מחלק מעדכוני 24 בנובמבר: **אין עוד צורך להמתין לאימוץ pdfrx ‏3.2.0.** [PR #6126 מוזג ב־27 בנובמבר](https://github.com/Otzaria/otzaria/pull/6126), ו[ארבע החבילות נעולות לאותו commit](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/pubspec.lock#L1359-L1394), `0ec79a92…`: ‏pdfrx ‏3.2.0, ‏pdfrx_engine ‏0.10.0 ו־pdfium_dart/pdfium_flutter. האפליקציה נשארת על Flutter ‏3.47.9 עם ההתאמות שלה.

מימושי החבילה ב[רישום השינויים של 3.2.0](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/CHANGELOG.md#L1-L11) וב[מנוע 0.10.0](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/CHANGELOG.md#L1-L10) כבר נמצאים בתלות שנצרכת. לדוגמה, [תור ה־worker סורק ביטול רק בעבודות התומכות בכך](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/native/worker.dart#L414-L433), במקום הסריקה הישנה של כל callback. זהו אימות קוד של אימוץ המנגנון, ולא מדידת האצה חדשה של אוצריא.

גם המסלול הישן של הפריסה אינו תיאור נכון של HEAD: אוצריא משתמשת ב־[`BookViewLayout` כאסטרטגיית פריסה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/utils/pdf_book_layout.dart#L95-L149), והמציג [עוצר לפני `resolve` כשהפריסה נקייה](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2085-L2106). בעת פריסה מחדש עדיין יש בדיקת מידות; אין מכאן טענה שאין סריקה בכל סוג של rebuild או שינוי גאומטריה. [#5944](https://github.com/Otzaria/otzaria/pull/5944) ו־[#5945](https://github.com/Otzaria/otzaria/pull/5945) מוזגו גם הם. מנגד, [#5800](https://github.com/Otzaria/otzaria/pull/5800) ו־[#5865](https://github.com/Otzaria/otzaria/pull/5865) נסגרו ללא מיזוג; תוצאות הניסויים שלהם אינן הוכחה שהמימושים ההם קיימים באפליקציה.

#### 1. S02 — דיווחים מאוחרים על גופנים: קיים פער ממשי בצרכן

במנוע הנעול, הדיווח כבר משויך למסמך ולפעולה: [האירוע כולל את המסמך ועמודים כשאפשר](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1077-L1091), והוא מפורסם גם [אחרי פעולת worker](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1658-L1676) וגם [אחרי רינדור](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L2111-L2119).

אבל [`PdfFontFallback.openFile`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/utils/pdf_font_fallback.dart#L25-L50) מטפל באוסף שנלקח מיד לאחר הפתיחה. [`_reportedMissingFonts` מבטל את המנוי לאחר סבב אירועים אחד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/utils/pdf_font_fallback.dart#L72-L84). בנוסף, [ה־`PdfViewer` של האפליקציה אינו מקבל `fontManager`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/view/pdf_book_screen.dart#L2004-L2013), והחבילה [מתקינה את המאזין המובנה רק כשמנהל כזה סופק](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L737-L748).

לכן **אירוע חדש שמגיע לאחר חלון האיסוף הראשוני אינו מפעיל במסלול הזה טעינת גופן והתאוששות של הקורא**. זו מסקנה ממסלול הקוד המלא במנוע ובאפליקציה; לא הרצתי כאן שוב את ניסויי ה־PDF של הפורק או שחזור Windows, ואיני מייחס אותה לכל PDF שבו מופיעה בעיית עברית. [בדיקת האפליקציה הקיימת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/pdf_book/pdf_font_fallback_test.dart#L95-L114) מכסה גופן חסר בפתיחה הראשונית, ולא אירוע מאוחר, סגירה או החלפת מקור בזמן טעינה.

**הטיפול:** להשלים בעלות על מנוי הגופנים לאורך חיי המסמך הפעיל. רישום הגופן יכול להיות משותף, אבל החלטת פתיחה מחדש צריכה להיות קשורה לזהות המסמך ולדור שלו. אחרי כל `await` יש לוודא שה־owner עוד פעיל, לפתוח מחדש רק את המסמך הנפגע, לשמר את מיקום הקריאה ולבטל את תוצאת ההתאוששות אם המסמך הוחלף או נסגר. יש למנוע לולאת פתיחה של גופן שלא ניתן לפתור. אין להחזיר את ההמתנה הגלובלית למסמכים אחרים שנדחתה ב־#5865.

גם חיבור `fontManager` לבדו אינו מספיק להוכחת תקינות: [callback ההתאוששות המובנה פונה ל־`documentRef` בעת השלמת הטעינה](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L6975-L7004), ולכן צריך לאמת במפורש החלפת מקור וסגירה בזמן המתנה. בדיקות הקבלה המתאימות כבר מתוארות בשרשור: גופן שמתגלה בעמוד מאוחר או בחילוץ טקסט, שני מסמכים עם גופנים שונים, סגירה בזמן טעינה והחלפת המקור. יש להריץ אותן מול **התלות הנעולה הנוכחית**, ולוודא שמסמך שאינו קשור אינו נפתח מחדש ושכל owner מתפנה פעם אחת.

#### 2. E03/E06 — אפשרויות חיפוש שדורשות בחירה ושילוב אפליקטיבי

[`CenteredTextSearchSession`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/utils/centered_text_search_session.dart#L10-L17) אינו מעביר `useCompactText`. [ברירת המחדל בחבילה היא `false`](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_text_searcher.dart#L65-L96). גם [הענף המבצע](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_text_searcher.dart#L422-L450) פונה במצב זה ל־`loadText`, ומחיל תקרה רק כאשר `maxResults` אינו `null`. לכן שדרוג התלות לבדו אינו מפעיל את המטמון הקומפקטי שנמדד ב־E03.

בדומה לכך, העטיפה [כבר מאפשרת להעביר `maxResults`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/utils/centered_text_search_session.dart#L301-L319), אבל [הקריאה של החיפוש הפשוט/regex אינה מוסרת אותו](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/pdf_book/view/pdf_search_screen.dart#L1335-L1348). מדובר במסלול pdfrx של הטקסט בתוך PDF, ולא בתקרת התוצאות של מנוע החיפוש המתקדם. **`maxResults=null` משמר חיפוש של כל התוצאות; עצם היעדר התקרה אינו באג.** זו אפשרות אופטימיזציה הדורשת החלטה מפורשת על חוויית החיפוש, בנפרד מפער ההאזנה לגופנים שתואר לעיל.

**הטיפול:** להחליט על מדיניות אפליקטיבית לשתי האפשרויות ולבדוק אותה על אותו PDF ובאותו build. להפעיל compact רק לאחר בדיקת תאימות הטקסט/ההדגשות וביצועי שאילתה ראשונה צפופה מול חזרות ושאילתות דלילות: החבילה מתעדת שבסריקה הראשונה עמוד מתאים עלול להיחלץ פעמיים. אם בוחרים להוסיף תקרה, יש לסמן בבירור שהסריקה או רשימת התוצאות חלקית ולאפשר המשך מוגדר, בלי להשמיט תוצאות בשקט או להציג מונה חלקי כמספר הכולל; [הגדלת התקרה מתחילה סריקה מחדש, ואינה pagination אוטומטי](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_text_searcher.dart#L240-L247). יש להעביר אותה בעקביות גם במסלולי החיפוש החוזר והחלפת עמוד ההתחלה. אין בסיס לקבוע כאן מספר שרירותי או להבטיח ש־compact מהיר יותר בכל שאילתה.

#### 3. M01/Q02 — המדידה והקבלה נשארות נפרדות מהאימוץ

הארכיונים [45244336970](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7124512839) ו־[45268641522](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7124513475) מכילים שישה זוגות ו־37 סוגי מדדים כל אחד. פענחתי את הנתונים ושמרתי את ההבחנה בין תרחיש חסר לבין מדידה קיימת. הם בודקים דלתה היסטורית של #5800; הם אינם השוואה של האפליקציה הנוכחית אחרי #6126. גם [המדידות המאוחרות על קורפוס אמיתי](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7132997069) מייחסות במפורש כל תוצאה ל־SHA ולמנגנון שנמדדו, וכוללות ניסיונות שלא הגיעו למדידה ונסיגות.

לסגירת המעקב צריך מדידה ממוקדת של היתרה על HEAD הנבחר: גופן מאוחר והתאוששות, חיפוש חוזר וצפוף, פתיחה/ניווט/סגירה וייצוא. את בדיקות המכשירים הפיזיים, המדפסת ושינה/חזרה יש להשאיר כלא־מאומתות עד לביצוען. אין להסיק אפס דליפות מ־image-budget שחזר לאפס, או האצה כוללת ממיקרו־בנצ׳מרק של רכיב. מסלולי Web ו־CoreGraphics הניסיוני אינם הוכחה לביצועי קורא ה־PDF native של אוצריא.

**גבול הבדיקה הזאת:** רועננו מצבי ה־PRים המרכזיים, נקראו כל התגובות וקוד האפליקציה וקוד ה־fork המדויק, ונותחו ארכיוני המדידה הקיימים. לא הורצו מחדש 40 ה־PRים, מטריצת CI או ניסויי חומרה; מספרי הביצועים בשרשור הם ראיות של מחבריהם. הממצאים החדשים כאן הם מצב האימוץ והפערים הקונקרטיים בצרכנים הנוכחיים, עם טיפול ובדיקות קבלה מוגדרים.

<!-- otzaria-issue-audit:2026-11-28:5538 -->

**yom-chadash** 2026-11-28T22:35:
## נספח שחזורים — סבב הבדיקה השלישי

קוד אבחון מלא לקוד שנבדק ב־28 בנובמבר 2026 (UTC). **ה־assertions מאשרים את ההתנהגות הבעייתית הנוכחית; הצלחתם אינה תיקון.** זמני debug ומוני פעולות אינם מדידת ביצועי release/RSS. הבדיקות אינן משנות קוד production.

להציב את הקבצים בשמות המופיעים להלן, לצד שני checkouts:

- `pdfrx_consumed`: `Y-PLONI/pdfrx@0ec79a92f9466c64da902acda8c8ed599bf8b7e3`.
- `otzaria`: `Otzaria/otzaria@af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab`.
- Flutter 3.47.9 / Dart 3.13.7 וכלי בנייה של native assets. כאן הורץ ב־Linux; export משתמש ב־PDFium אמיתי. שאר ה־probes מפרטים בקוד את ה־fakes/doubles שלהם.

אחרי `flutter pub get` בשורש `pdfrx_consumed`, מתוך `pdfrx_consumed/packages/pdfrx`:

```sh
flutter test --no-pub --reporter expanded ../../../viewer_probes
flutter test --no-pub --reporter expanded ../../../io_search_event_queue_probe_test.dart
flutter test --no-pub --reporter expanded ../../../root_export_latency_probe_test.dart
```

מתוך הספרייה המכילה את שני ה־checkouts:

```sh
dart --packages=pdfrx_consumed/.dart_tool/package_config.json io_http_representation_probe.dart
node native_web_round3_probe.cjs pdfrx_consumed
```

הפרמטר המפורש ל־Node בוחר את הקוד הנצרך; אין להסתמך על נתיב ברירת המחדל מסביבת הבדיקה. בקוד ה־export נשמרו מסלול הקובץ האמיתי, ה־control ושכבת התצפית המודיעה על תחילת compute. זמני הפלט ישתנו בין מחשבים.

<details>
<summary>native_web_round3_probe.cjs</summary>

```javascript
// Temporary audit diagnostic for the actual Web worker implementation.
// Native calls / range waits are controlled doubles; no PDF render or RSS claim.
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');
const assert = require('node:assert/strict');
const root = process.argv[2] || '/workspace/scratch/40e91431c79e/audit3/pdfrx';
const worker = fs.readFileSync(path.join(root, 'packages/pdfrx/assets/pdfium_worker.js'), 'utf8');
function context() {
  const ctx = { self: { location: { href: 'audit' } }, console: { log() {}, warn() {}, error() {} },
    TextEncoder, TextDecoder, AbortController, setTimeout, queueMicrotask,
    Uint8Array, Float32Array, ArrayBuffer, onmessage: null, postMessage() {} };
  vm.createContext(ctx);
  vm.runInContext(worker, ctx);
  return ctx;
}
async function fonts() {
  const ctx = context();
  return await vm.runInContext(`(async () => {
    Pdfium.memory = new WebAssembly.Memory({ initial: 2 });
    let pointer = 1024;
    let sameFace = false;
    let blocked = false;
    let resume, started;
    const waiting = new Promise(resolve => started = resolve);
    const gate = new Promise(resolve => resume = resolve);
    Pdfium.wasmExports = {
      malloc(size) { const value = pointer; pointer += (size + 15) & ~7; return value; },
      free() {},
      FPDF_GetPageCount() { return 2; },
      FPDF_LoadPage(doc, index) {
        const face = sameFace ? 'SameMissingFace' : 'D' + doc + '-P' + index;
        const name = StringUtils.allocateUTF8(face);
        pdfFontMapper.mapFont(0, 400, 0, 177, 0, name, 0);
        StringUtils.freeUTF8(name);
        return doc * 100 + index;
      },
      FPDF_ClosePage() {}, FPDF_GetPageBoundingBox() {},
      FPDF_GetPageWidthF() { return 100; }, FPDF_GetPageHeightF() { return 100; },
      FPDFPage_GetRotation() { return 0; }, FPDFText_LoadPage() { return 10; },
      FPDFText_CountChars() { return 0; }, FPDFText_ClosePage() {},
      FPDFAvail_IsPageAvail(_avail, index) { return index === 1 && !blocked ? PDF_DATA_NOTAVAIL : PDF_DATA_AVAIL; },
    };
    pdfFontMapper = new PdfFontMapper();
    const a = new PdfDocumentLifetime(1, 0, 0);
    const b = new PdfDocumentLifetime(2, 0, 0);
    rangeDocumentAvailabilities[1] = {
      avail: 5, downloadHintsPtr: 0,
      takeSegments: () => blocked ? [] : [{ offset: 65536, end: 65537 }],
      cache: { fileSize: 131072, throwIfCancelled() {},
        missingRanges: () => [{ offset: 65536, end: 65537 }],
        async download() { started(); await gate; blocked = true; return true; },
      },
    };
    const loadingA = loadPagesProgressively({ docHandle: 1, documentId: a.documentId,
      pageIndices: [0, 1], loadUnitDuration: 100000 });
    await waiting;
    const textB = await loadText({ docHandle: 2, documentId: b.documentId, pageIndex: 0 });
    resume();
    const resultA = await loadingA;
    const interleaved = {
      documentA: Object.keys(resultA.missingFonts || {}),
      documentB: Object.keys(textB.missingFonts || {}),
    };
    pdfFontMapper.clear();
    lastMissingFonts = {};
    _resetMissingFonts();
    delete rangeDocumentAvailabilities[1];
    const reloaded = await reloadPages({ docHandle: 1, documentId: a.documentId,
      pageIndices: [0], currentPagesCount: 2 });
    const afterReload = await loadText({ docHandle: 2, documentId: b.documentId, pageIndex: 0 });
    const reload = { documentA: Object.keys(reloaded.missingFonts || {}),
      laterDocumentB: Object.keys(afterReload.missingFonts || {}) };
    pdfFontMapper.clear();
    lastMissingFonts = {};
    _resetMissingFonts();
    sameFace = true;
    const first = await loadText({ docHandle: 1, documentId: a.documentId, pageIndex: 0 });
    const second = await loadText({ docHandle: 2, documentId: b.documentId, pageIndex: 0 });
    return { interleaved, reload, repeatedFace: {
      first: Object.keys(first.missingFonts || {}), second: Object.keys(second.missingFonts || {}) } };
  })()`, ctx);
}
function ranges() {
  return vm.runInContext(`(() => {
    return [256, 512, 1024].map(count => {
      const cache = new PdfRangeCache('audit', {}, false);
      let copiedReferences = 0;
      for (let i = 0; i < count; i++) {
        const previous = cache.ranges;
        cache.ranges = new Proxy(previous, { get(target, property) {
          if (property !== Symbol.iterator) return Reflect.get(target, property);
          return function* () { for (const item of target) { copiedReferences++; yield item; } };
        } });
        cache._addRange(i * 131072, i * 131072 + 65536);
      }
      let visitedRanges = 0;
      const entries = cache.ranges;
      cache.ranges = new Proxy(entries, { get(target, property) {
        if (property !== Symbol.iterator) return Reflect.get(target, property);
        return function* () { for (const item of target) { visitedRanges++; yield item; } };
      } });
      for (let i = 0; i < count; i++) {
        const missing = cache.missingRanges(i * 131072 + 65536, 1);
        if (missing.length !== 1 || missing[0].end - missing[0].offset !== 1) throw new Error('Wrong missing range');
      }
      return { count, copiedReferencesDuringInsertion: copiedReferences,
        missingRangeQueries: count, visitedRanges };
    });
  })()`, context());
}
async function metadataScheduling() {
  const ctx = context();
  return await vm.runInContext(`(async () => {
    Pdfium.memory = new WebAssembly.Memory({ initial: 1 });
    let count = 0, clock = 0;
    Date.now = () => clock;
    Pdfium.wasmExports = {
      malloc() { return 1024; }, free() {}, FPDF_GetPageCount() { return 1000; },
      FPDF_LoadPage() { count++; clock += 2; return 100; },
      FPDF_ClosePage() {}, FPDF_GetPageBoundingBox() {},
      FPDF_GetPageWidthF() { return 100; }, FPDF_GetPageHeightF() { return 100; },
      FPDFPage_GetRotation() { return 0; },
    };
    const life = new PdfDocumentLifetime(1, 0, 0);
    const results = {};
    // A timer runs in a later event-loop task, as an incoming Worker message does.
    const message1 = new Promise(resolve => setTimeout(() => resolve(count), 0));
    const progressive = await loadPagesProgressively({ docHandle: 1, documentId: life.documentId,
      pageIndices: Array.from({length: 1000}, (_, i) => i), loadUnitDuration: 250 });
    results.progressive = { pagesInReply: progressive.pages.length,
      pagesMeasuredBeforeQueuedMessage: await message1 };
    count = 0; clock = 0;
    const message2 = new Promise(resolve => setTimeout(() => resolve(count), 0));
    const reloaded = await reloadPages({ docHandle: 1, documentId: life.documentId, currentPagesCount: 1000 });
    results.reload = { pagesInReply: reloaded.pages.length,
      pagesMeasuredBeforeQueuedMessage: await message2 };
    return results;
  })()`, ctx);
}
(async () => {
  const fontResult = await fonts();
  assert.deepEqual(Array.from(fontResult.interleaved.documentA), ['D1-P1']);
  assert.deepEqual(Array.from(fontResult.interleaved.documentB), ['D1-P0', 'D2-P0']);
  assert.equal(fontResult.reload.documentA.length, 0);
  assert.ok(fontResult.reload.laterDocumentB.includes('D1-P0'));
  assert.equal(fontResult.repeatedFace.first.length, 1);
  assert.equal(fontResult.repeatedFace.second.length, 0);
  const rangeResult = ranges();
  for (const row of rangeResult) assert.equal(row.copiedReferencesDuringInsertion, row.count * (row.count - 1) / 2);
  const metadataResult = await metadataScheduling();
  assert.equal(metadataResult.progressive.pagesMeasuredBeforeQueuedMessage, 126);
  assert.equal(metadataResult.reload.pagesMeasuredBeforeQueuedMessage, 1000);
  console.log(JSON.stringify({ root, evidence: 'actual worker code; controlled native/range doubles; operation counts, not performance/RSS',
    fonts: fontResult, sparseRanges: rangeResult,
    metadataSchedulingWithControlled2msPerPageClock: metadataResult }, null, 2));
})().catch(error => { console.error(error); process.exitCode = 1; });
```

</details>

<details>
<summary>io_http_representation_probe.dart</summary>

```dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pdfrx_engine/pdfrx_engine.dart';
import 'package:pdfrx_engine/src/native/pdf_file_cache.dart';

class ProbeDocument implements PdfDocument {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class ProbeBackend implements PdfrxEntryFunctions {
  Uint8List? received;

  @override
  Future<PdfDocument> openCustom({
    required FutureOr<int> Function(Uint8List, int, int) read,
    required int fileSize,
    required String sourceName,
    PdfPasswordProvider? passwordProvider,
    bool firstAttemptByEmptyPassword = true,
    bool useProgressiveLoading = false,
    int? maxSizeToCacheOnMemory,
    void Function()? onDispose,
  }) async {
    received = Uint8List(fileSize);
    await read(received!, 0, fileSize);
    onDispose?.call();
    return ProbeDocument();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<void> main() async {
  final directory = await Directory.systemTemp.createTemp('pdfrx-representation-');
  final cache = await PdfFileCache.fromFile(File('${directory.path}/cache'));
  final requests = <Map<String, String>>[];
  final previous = Pdfrx.createHttpClient;
  final first = ascii.encode('ABCDEFGH');
  final changed = ascii.encode('abcdefgh');
  Pdfrx.createHttpClient = () => MockClient.streaming((request, _) async {
    requests.add(Map.of(request.headers));
    final initial = requests.length == 1;
    final start = initial ? 0 : 4;
    final payload = initial ? first : changed;
    return http.StreamedResponse(
      Stream.value(payload.sublist(start, start + 4)),
      206,
      headers: {
        'content-range': 'bytes $start-${start + 3}/8',
        'cache-control': 'max-age=600',
        'etag': initial ? '"v1"' : '"v2"',
      },
    );
  });
  final backend = ProbeBackend();
  try {
    await pdfDocumentFromUri(
      Uri.parse('https://example.invalid/changing.pdf'),
      cache: cache,
      blockSize: 4,
      entryFunctions: backend,
    );
    final received = ascii.decode(backend.received!);
    print(jsonEncode({
      'evidence': 'Actual pdfrx Dart HTTP/cache code, mocked HTTP and document backend, real temporary disk cache; no PDFium render',
      'requests': requests,
      'oldRepresentation': ascii.decode(first),
      'newRepresentation': ascii.decode(changed),
      'receivedByBackend': received,
      'hybrid': received != ascii.decode(first) && received != ascii.decode(changed),
      'cacheEtag': cache.cacheControlState.etag,
      'fullyCached': cache.isFullyCached,
    }));
  } finally {
    Pdfrx.createHttpClient = previous;
    await cache.close();
    await directory.delete(recursive: true);
  }
}
```

</details>

<details>
<summary>io_search_event_queue_probe_test.dart</summary>

```dart
import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:pdfrx/pdfrx.dart';

class ProbePage extends Fake implements PdfPage {
  @override
  int get pageNumber => 1;
  @override
  bool get isLoaded => true;
}

class ProbeDocument extends Fake implements PdfDocument {
  @override
  final List<PdfPage> pages = [ProbePage()];
  @override
  Stream<PdfDocumentEvent> get events => const Stream.empty();
}

class ProbeController extends PdfViewerController {
  @override
  final document = ProbeDocument();
  @override
  bool get isReady => true;
  @override
  void invalidate() {}
  @override
  void setCurrentPageNumber(int pageNumber) {}
  @override
  FutureOr<T?> useDocument<T>(
    FutureOr<T> Function(PdfDocument document) task, {
    bool ensureLoaded = true,
    Completer<dynamic>? cancelLoading,
  }) async => task(document);
}

class ProbeText extends PdfPageText {
  ProbeText(int count)
    : super(
        pageNumber: 1,
        fullText: 'w ' * count,
        charRects: List.filled(count * 2, const PdfRect(0, 1, 1, 0)),
        fragments: const [],
      );
  int yielded = 0;
  @override
  Stream<PdfPageTextRange> allMatches(Pattern pattern, {bool caseInsensitive = true}) async* {
    await for (final range in super.allMatches(pattern, caseInsensitive: caseInsensitive)) {
      yielded++;
      yield range;
    }
  }
}

class ProbeSession extends PdfTextSearchSession {
  ProbeSession(this.text)
    : super(ProbeController(), contextLength: 0, onNavigateToMatch: (_, _) async {});
  final ProbeText text;
  final timerRan = Completer<void>();
  int? matchesWhenTimerRan;
  bool? searchCompleteWhenTimerRan;
  @override
  Future<PdfPageText?> loadText({required int pageNumber}) async {
    Timer.run(() {
      matchesWhenTimerRan = text.yielded;
      searchCompleteWhenTimerRan = isSearchComplete;
      resetTextSearch();
      timerRan.complete();
    });
    return text;
  }
}

void main() {
  for (final count in [10000, 50000]) {
    test('diagnose dense-page event scheduling: $count matches', () async {
      final session = ProbeSession(ProbeText(count));
      addTearDown(session.dispose);
      final watch = Stopwatch()..start();
      session.startTextSearch('w', searchImmediately: true, goToFirstMatch: false);
      await session.timerRan.future;
      watch.stop();
      print(jsonEncode({
        'evidence': 'Actual PdfTextSearchSession and PdfPageText, fake document/controller and synthetic text; debug Flutter test, not app frame timing',
        'matches': count,
        'matchesBeforeTimerCancellation': session.matchesWhenTimerRan,
        'searchCompleteBeforeTimerCancellation': session.searchCompleteWhenTimerRan,
        'elapsedUntilTimerUs': watch.elapsedMicroseconds,
      }));
      expect(session.matchesWhenTimerRan, isNotNull);
    });
  }
}
```

</details>

<details>
<summary>root_export_latency_probe_test.dart</summary>

```dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:pdfrx/pdfrx.dart';

import 'otzaria/lib/printing/pdf_sheet_composer.dart';
import 'otzaria/lib/printing/print_pdf_source.dart';
import 'pdfrx_consumed/packages/pdfrx_engine/test/utils.dart' show buildBlankPdf;

class _EntryProbe implements PdfrxEntryFunctions {
  _EntryProbe(this.inner, this.started);
  final PdfrxEntryFunctions inner;
  final SendPort started;
  @override
  Future<T> suspendPdfiumWorkerDuringAction<T>(FutureOr<T> Function() action) =>
      inner.suspendPdfiumWorkerDuringAction(action);
  @override
  Future<R> compute<M, R>(FutureOr<R> Function(M) callback, M message) =>
      inner.compute((params) {
        params.started.send(true);
        return params.callback(params.message);
      }, (callback: callback, message: message, started: started));
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('actual Otzaria N-up export delays a newly requested high priority render', () async {
    final directory = await Directory.systemTemp.createTemp('pdf-audit-export-');
    PdfDocument? source;
    PdfDocument? reader;
    final original = PdfrxEntryFunctions.instance;
    final port = ReceivePort();
    try {
      await pdfrxInitialize(tmpPath: directory.path);
      final input = File('${directory.path}/input.pdf');
      await input.writeAsBytes(buildBlankPdf(1000, contentPathSegments: 25));
      source = await PrintPdfSource.file(input.path).open(useProgressiveLoading: true);
      reader = await PdfDocument.openData(buildBlankPdf(1), sourceName: 'visible-audit.pdf');
      final warm = await reader.pages.first.render(width: 300, height: 400);
      expect(warm, isNotNull);
      warm?.dispose();
      final baseline = Stopwatch()..start();
      final control = await reader.pages.first.render(width: 300, height: 400,
          priority: PdfPageRenderPriority.high);
      final controlRenderUs = baseline.elapsedMicroseconds;
      expect(control, isNotNull);
      control?.dispose();
      PdfrxEntryFunctions.instance = _EntryProbe(original, port.sendPort);
      final timer = Stopwatch()..start();
      final order = <String>[];
      final saving = composePdfSheetsToFile(source,
        outputPath: '${directory.path}/out.pdf', firstIndex: 0, lastIndex: 999,
        rows: 1, cols: 2, sheetWidth: 600, sheetHeight: 400,
      ).then((bytes) { order.add('export'); return bytes; });
      await port.first.timeout(const Duration(seconds: 10));
      final requestedAt = timer.elapsedMicroseconds;
      final rendering = reader.pages.first.render(width: 300, height: 400,
          priority: PdfPageRenderPriority.high).then((image) {
        order.add('visible');
        expect(image, isNotNull);
        image?.dispose();
        return timer.elapsedMicroseconds - requestedAt;
      });
      final outputBytes = await saving;
      final visibleWaitUs = await rendering;
      print(jsonEncode({'source': 'actual Otzaria composer; actual PDFium; Flutter test/debug',
        'pages': 1000, 'outputBytes': outputBytes,
        'controlRenderUs': controlRenderUs,
        'requestAfterStartUs': requestedAt, 'visibleWaitUs': visibleWaitUs,
        'completionOrder': order}));
      expect(order, ['export', 'visible']);
    } finally {
      PdfrxEntryFunctions.instance = original;
      port.close();
      await reader?.dispose();
      await source?.dispose();
      await directory.delete(recursive: true);
    }
  }, timeout: const Timeout(Duration(minutes: 2)));
}
```

</details>

<details>
<summary>viewer_probes/parent_layout_probe_test.dart</summary>

```dart
import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdfrx/pdfrx.dart';

const _imageSide = 32;
const _imageBytes = _imageSide * _imageSide * 4;
const _localLimit = 3 * _imageBytes;
final _binding = TestWidgetsFlutterBinding.ensureInitialized();
var _nextDocumentId = 0;

void main() {
  setUp(() => pdfrxInitialize());
  _testWidgets('audit parent rebuild invalidates a 10000-page unchanged layout', (tester) async {
    final document = _Document(10000);
    addTearDown(document.dispose);
    final controller = PdfViewerController();
    final layout = _CountingLayout();
    await tester.pumpWidget(_viewer(document, controller, layoutStrategy: layout));
    await _pumpUntil(tester, () => controller.visibleRenderState.value == PdfVisibleRenderState.ready);
    await _pumpFrames(tester);
    final searcher = PdfTextSearcher(controller);
    addTearDown(searcher.dispose);
    final center = controller.visibleRect.center;
    layout.calls = 0;
    document.dimensionReads = 0;
    for (var i=0; i<20; i++) {
      await controller.goTo(controller.calcMatrixFor(center + Offset(0, i * .5), zoom: controller.value.zoom), duration: Duration.zero);
      await tester.pump();
      await tester.pump();
    }
    print('AUDIT pan layout_resolves=${layout.calls} dimension_reads=${document.dimensionReads}');
    expect(layout.calls, 0);
    layout.calls = 0;
    document.dimensionReads = 0;
    for (var i=0; i<20; i++) {
      searcher.notifyListeners();
      await tester.pump();
      await tester.pump();
    }
    print('AUDIT search_notifications layout_resolves=${layout.calls} dimension_reads=${document.dimensionReads}');
    expect(layout.calls, 20);
    expect(document.dimensionReads, greaterThanOrEqualTo(400000));
    layout.calls = 0;
    document.dimensionReads = 0;
    for (var i=0; i<20; i++) {
      await tester.pumpWidget(_viewer(document, controller, layoutStrategy: layout,
        backgroundColor: Color(i.isEven ? 0xffffffff : 0xffeeeeee)));
      await tester.pump();
    }
    print('AUDIT parent_rebuild layout_resolves=${layout.calls} dimension_reads=${document.dimensionReads}');
    expect(layout.calls, 20);
    expect(document.dimensionReads, greaterThanOrEqualTo(400000));
    await _unmount(tester);
  });
}

class _CountingLayout extends PdfPageLayoutStrategy {
  int calls = 0;
  @override
  PdfPageLayout resolve(PdfPageLayoutContext context) {
    calls++;
    return const SequentialPagesLayout().resolve(context);
  }
}

void _testWidgets(String description, WidgetTesterCallback callback) {
  testWidgets(description, (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    await _binding.setSurfaceSize(const Size(200, 200));
    addTearDown(() => _binding.setSurfaceSize(null));
    await callback(tester);
  });
}

Widget _viewer(
  _Document document,
  PdfViewerController controller, {
  PdfImageCacheBudget? budget,
  int localLimit = _localLimit,
  int initialPage = 1,
  VoidCallback? onLoaded,
  PdfPageLayoutStrategy layoutStrategy = const SequentialPagesLayout(),
  Color backgroundColor = const Color(0xffffffff),
}) => MaterialApp(
  home: PdfViewer(
    PdfDocumentRefDirect(document, autoDispose: false),
    controller: controller,
    initialPageNumber: initialPage,
    params: PdfViewerParams(
      maxImageBytesCachedOnMemory: localLimit,
      layoutStrategy: layoutStrategy,
      backgroundColor: backgroundColor,
      imageCacheBudget: budget,
      horizontalCacheExtent: 0,
      verticalCacheExtent: 0,
      pageDropShadow: null,
      onDocumentLoadFinished: (_, succeeded) {
        if (succeeded) onLoaded?.call();
      },
      behaviorControlParams: const PdfViewerBehaviorControlParams(
        enableLowResolutionPagePreview: false,
        partialImageLoadingDelay: Duration.zero,
        trailingPageLoadingDelay: Duration.zero,
      ),
    ),
  ),
);

Future<void> _pumpUntil(WidgetTester tester, bool Function() condition) async {
  for (var i = 0; i < 100; i++) {
    if (condition()) return;
    await tester.pump(const Duration(milliseconds: 20));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 2)));
  }
  expect(condition(), isTrue, reason: 'condition did not become true');
}

Future<void> _pumpFrames(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 20));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 2)));
  }
}

Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(milliseconds: 100));
}

class _ImageTracker {
  _ImageTracker() {
    ui.Image.onCreate = (image) {
      _previousCreate?.call(image);
      if (image.width == _imageSide && image.height == _imageSide) _live.add(image);
    };
    ui.Image.onDispose = (image) {
      _previousDispose?.call(image);
      if (_live.remove(image) || disposeCounts.containsKey(image)) {
        disposeCounts.update(image, (count) => count + 1, ifAbsent: () => 1);
      }
    };
  }

  final _previousCreate = ui.Image.onCreate;
  final _previousDispose = ui.Image.onDispose;
  final _live = Set<ui.Image>.identity();
  final disposeCounts = Map<ui.Image, int>.identity();
  int get liveCount => _live.length;
  int get liveBytes => liveCount * _imageBytes;

  void restore() {
    ui.Image.onCreate = _previousCreate;
    ui.Image.onDispose = _previousDispose;
  }
}

class _Document extends PdfDocument {
  _Document(int pageCount) : super(sourceName: 'test:partial-cache:${_nextDocumentId++}') {
    _pages = List.generate(pageCount, (index) => _Page(this, index + 1));
  }

  final _events = StreamController<PdfDocumentEvent>.broadcast();
  late List<PdfPage> _pages;
  final calls = <_RenderCall>[];
  final renderedPages = <int>{};
  int dimensionReads = 0;
  bool hold = false;
  bool fail = false;

  void completeAll() {
    for (final call in calls) {
      call.complete();
    }
  }

  void reportLoadComplete() => _events.add(PdfDocumentLoadCompleteEvent(this));

  @override
  Stream<PdfDocumentEvent> get events => _events.stream;
  @override
  bool get isEncrypted => false;
  @override
  PdfPermissions? get permissions => null;
  @override
  List<PdfPage> get pages => _pages;
  @override
  set pages(List<PdfPage> pages) => _pages = pages;
  @override
  Future<void> dispose() => _events.close();
  @override
  Future<void> loadPagesProgressively<T>({
    PdfPageLoadingCallback<T>? onPageLoadProgress,
    T? data,
    Duration loadUnitDuration = const Duration(milliseconds: 250),
    int? startPageNumber,
  }) async {
    await onPageLoadProgress?.call(_pages.length, _pages.length, data);
    reportLoadComplete();
  }

  @override
  Future<void> reloadPages({List<int>? pageNumbersToReload}) async {}
  @override
  Future<List<PdfOutlineNode>> loadOutline() async => const [];
  @override
  bool isIdenticalDocumentHandle(Object? other) => identical(this, other);
  @override
  Future<bool> assemble() async => false;
  @override
  Future<Uint8List> encodePdf({bool incremental = false, bool removeSecurity = false}) async => Uint8List(0);
  @override
  Future<T> useNativeDocumentHandle<T>(FutureOr<T> Function(int nativeDocumentHandle) task) async => task(0);
}

class _Page implements PdfPage {
  _Page(this.document, this.pageNumber);
  @override
  final _Document document;
  @override
  final int pageNumber;
  @override
  double get width { document.dimensionReads++; return 600; }
  @override
  double get height { document.dimensionReads++; return 800; }
  @override
  bool get isLoaded => true;
  @override
  PdfPageRotation get rotation => PdfPageRotation.none;
  @override
  PdfPageRenderCancellationToken createCancellationToken() => _Token();
  @override
  Future<List<PdfLink>> loadLinks({bool compact = false, bool enableAutoLinkDetection = true}) async => const [];
  @override
  Future<List<PdfPageImageObject>> loadImages() async => const [];
  @override
  Future<PdfPageRawText?> loadText() async => null;
  @override
  Future<PdfImage?> render({
    int x = 0,
    int y = 0,
    int? width,
    int? height,
    double? fullWidth,
    double? fullHeight,
    int? backgroundColor,
    PdfPageRotation? rotationOverride,
    PdfAnnotationRenderingMode annotationRenderingMode = PdfAnnotationRenderingMode.annotationAndForms,
    int flags = PdfPageRenderFlags.none,
    PdfPageRenderCancellationToken? cancellationToken,
    PdfPageRenderPriority? priority,
  }) async {
    final call = _RenderCall(pageNumber, cancellationToken!);
    document.calls.add(call);
    if (!document.hold) call.complete();
    await call._completed.future;
    if (document.fail) return null;
    document.renderedPages.add(pageNumber);
    return PdfImage.createFromBgraData(
      Uint8List(_imageBytes)..fillRange(0, _imageBytes, 255),
      width: _imageSide,
      height: _imageSide,
    );
  }
}

class _RenderCall {
  _RenderCall(this.pageNumber, this.token);
  final int pageNumber;
  final PdfPageRenderCancellationToken token;
  final _completed = Completer<void>();
  void complete() {
    if (!_completed.isCompleted) _completed.complete();
  }
}

class _Token implements PdfPageRenderCancellationToken {
  @override
  bool isCanceled = false;
  @override
  void cancel() => isCanceled = true;
}
```

</details>

<details>
<summary>viewer_probes/semantics_geometry_probe_test.dart</summary>

```dart
import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:pdfrx/src/widgets/interactive_viewer.dart' as iv;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => pdfrxInitialize());
  for (final semantics in [false, true]) {
    testWidgets('audit immutable text geometry reads with semantics=$semantics', (tester) async {
      final document = _Document();
      addTearDown(document.dispose);
      final controller = await _mount(tester, document, handles: semantics);
      final counted = await _countedText(document);
      await tester.pump();
      final origin = controller.visibleRect.center;
      counted.counter.visits = 0;
      for (var i=0; i<20; i++) {
        await controller.goTo(controller.calcMatrixFor(origin + Offset(0, (i + 1) * .5), zoom: controller.value.zoom), duration: Duration.zero);
        await tester.pump();
        await tester.pump();
      }
      print('AUDIT semantics=$semantics chars=${counted.text.charRects.length} rect_left_reads=${counted.counter.visits}');
      expect(counted.counter.visits, semantics ? greaterThanOrEqualTo(200000) : 0);
      await _unmount(tester);
    }, semanticsEnabled: false);
  }
}

Future<int> _drag(
  WidgetTester tester,
  PdfViewerController controller,
  _Document document,
  _CountedText counted,
  int startIndex,
  int endIndex,
) async {
  await controller.textSelectionDelegate.clearTextSelection();
  final page = document.pages.first;
  final pageRect = controller.layout.pageLayouts.first;
  final startPoint = counted.text.charRects[startIndex].center;
  final endPoint = counted.text.charRects[endIndex].center;
  final expectedStart = _linearIndex(counted.text, startPoint);
  final expectedEnd = _linearIndex(counted.text, endPoint);
  final start = controller.documentToGlobal(startPoint.toOffsetInDocument(page: page, pageRect: pageRect))!;
  final end = controller.documentToGlobal(endPoint.toOffsetInDocument(page: page, pageRect: pageRect))!;
  final detector = tester
      .widgetList<GestureDetector>(
        find.descendant(of: find.byType(iv.InteractiveViewer), matching: find.byType(GestureDetector)),
      )
      .firstWhere((widget) => widget.onPanStart != null);

  counted.counter.visits = 0;
  detector.onPanStart!(DragStartDetails(globalPosition: start));
  detector.onPanUpdate!(DragUpdateDetails(globalPosition: end, delta: end - start));
  final range = controller.textSelectionDelegate.textSelectionPointRange!;
  expect(range.start.index, expectedStart < expectedEnd ? expectedStart : expectedEnd);
  expect(range.end.index, expectedStart < expectedEnd ? expectedEnd : expectedStart);
  expect(range.start.text, same(counted.text));
  expect(range.end.text, same(counted.text));
  final visits = counted.counter.visits;
  detector.onPanEnd!(DragEndDetails(globalPosition: end));
  return visits;
}

int _linearIndex(PdfPageText text, PdfPoint point) {
  var distance = double.infinity;
  var result = 0;
  for (var i = 0; i < text.charRects.length; i++) {
    final rect = text.charRects[i];
    if (rect.containsPoint(point)) return i;
    final candidate = rect.distanceSquaredTo(point);
    if (candidate < distance) {
      distance = candidate;
      result = i;
    }
  }
  return result;
}

Future<_CountedText> _countedText(_Document document) async {
  final text = await PdfPageTextCache.forDocument(document).load(document.pages.first);
  final counter = _Counter();
  for (var i = 0; i < text.charRects.length; i++) {
    final rect = text.charRects[i];
    text.charRects[i] = _CountedRect(rect.left, rect.top, rect.right, rect.bottom, counter);
  }
  return _CountedText(text, counter);
}

Future<PdfViewerController> _mount(WidgetTester tester, _Document document, {bool handles = false}) async {
  final controller = PdfViewerController();
  var ready = false;
  await tester.pumpWidget(_viewer(document, controller, handles: handles, onReady: () => ready = true));
  await _pumpUntil(tester, () => ready);
  return controller;
}

Widget _viewer(_Document document, PdfViewerController controller, {bool handles = false, void Function()? onReady}) =>
    MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 500,
            height: 400,
            child: PdfViewer(
              PdfDocumentRefDirect(document, autoDispose: false),
              controller: controller,
              params: PdfViewerParams(
                onViewerReady: (_, _) => onReady?.call(),
                forceEnableTextSemantics: handles,
                horizontalCacheExtent: 0,
                verticalCacheExtent: 0,
                textSelectionParams: PdfTextSelectionParams(
                  enableSelectionHandles: handles,
                  showContextMenuAutomatically: false,
                ),
              ),
            ),
          ),
        ),
      ),
    );

Future<void> _pumpUntil(WidgetTester tester, bool Function() condition) async {
  for (var frame = 0; frame < 100 && !condition(); frame++) {
    await tester.pump(const Duration(milliseconds: 20));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 1)));
  }
  expect(condition(), isTrue);
}

Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(milliseconds: 500));
}

class _Counter {
  int visits = 0;
}

class _CountedText {
  _CountedText(this.text, this.counter);
  final PdfPageText text;
  final _Counter counter;
}

class _CountedRect extends PdfRect {
  _CountedRect(super.left, super.top, super.right, super.bottom, this.counter);
  final _Counter counter;

  @override
  double get left { counter.visits++; return super.left; }

  @override
  double distanceSquaredTo(PdfPoint point) {
    counter.visits++;
    return super.distanceSquaredTo(point);
  }
}

class _Document extends PdfDocument {
  _Document({this.character = 'a', this.offsetX = 20}) : super(sourceName: 'test:hit-testing:${_nextId++}') {
    _pages = [_Page(this)];
  }

  static int _nextId = 0;
  String character;
  double offsetX;
  final _events = StreamController<PdfDocumentEvent>.broadcast(sync: true);
  late List<PdfPage> _pages;

  void replacePage({required String character, required double offsetX}) {
    this.character = character;
    this.offsetX = offsetX;
    final page = _Page(this);
    _pages = [page];
    _events.add(PdfDocumentPageStatusChangedEvent(this, changes: {1: PdfPageStatusChange.modified(page: page)}));
  }

  @override
  Stream<PdfDocumentEvent> get events => _events.stream;
  @override
  bool get isEncrypted => false;
  @override
  PdfPermissions? get permissions => null;
  @override
  List<PdfPage> get pages => _pages;
  @override
  set pages(List<PdfPage> value) => _pages = List.of(value);
  @override
  Future<void> dispose() => _events.close();
  @override
  Future<void> loadPagesProgressively<T>({
    PdfPageLoadingCallback<T>? onPageLoadProgress,
    T? data,
    Duration loadUnitDuration = const Duration(milliseconds: 250),
    int? startPageNumber,
  }) async {
    await onPageLoadProgress?.call(1, 1, data);
  }

  @override
  Future<void> reloadPages({List<int>? pageNumbersToReload}) async {}
  @override
  Future<List<PdfOutlineNode>> loadOutline() async => const [];
  @override
  bool isIdenticalDocumentHandle(Object? other) => identical(this, other);
  @override
  Future<bool> assemble() async => false;
  @override
  Future<Uint8List> encodePdf({bool incremental = false, bool removeSecurity = false}) async => Uint8List(0);
  @override
  Future<T> useNativeDocumentHandle<T>(FutureOr<T> Function(int nativeDocumentHandle) task) async => task(0);
}

class _Page implements PdfPage {
  _Page(this.document);
  @override
  final _Document document;
  @override
  int get pageNumber => 1;
  @override
  double get width => 600;
  @override
  double get height => 800;
  @override
  PdfPageRotation get rotation => PdfPageRotation.none;
  @override
  bool get isLoaded => true;

  @override
  Future<List<PdfPageImageObject>> loadImages() async => const [];

  @override
  Future<PdfPageRawText?> loadText() async {
    final text = StringBuffer();
    final rects = <PdfRect>[];
    for (var row = 0; row < 100; row++) {
      final top = 770 - row * 7.0;
      for (var col = 0; col < 100; col++) {
        final left = document.offsetX + col * 5.0;
        text.write(document.character);
        rects.add(PdfRect(left, top, left + 4, top - 5));
      }
      if (row < 99) {
        text.write('\n');
        rects.add(PdfRect(document.offsetX + 500, top, document.offsetX + 500, top - 5));
      }
    }
    return PdfPageRawText(text.toString(), rects);
  }

  @override
  Future<List<PdfLink>> loadLinks({bool compact = false, bool enableAutoLinkDetection = true}) async => const [];
  @override
  PdfPageRenderCancellationToken createCancellationToken() => _CancellationToken();
  @override
  Future<PdfImage?> render({
    int x = 0,
    int y = 0,
    int? width,
    int? height,
    double? fullWidth,
    double? fullHeight,
    int? backgroundColor,
    PdfPageRotation? rotationOverride,
    PdfAnnotationRenderingMode annotationRenderingMode = PdfAnnotationRenderingMode.annotationAndForms,
    int flags = PdfPageRenderFlags.none,
    PdfPageRenderCancellationToken? cancellationToken,
    PdfPageRenderPriority? priority,
  }) async => PdfImage.createFromBgraData(Uint8List.fromList([255, 255, 255, 255]), width: 1, height: 1);
}

class _CancellationToken implements PdfPageRenderCancellationToken {
  @override
  bool isCanceled = false;
  @override
  void cancel() => isCanceled = true;
}
```

</details>

<details>
<summary>viewer_probes/position_reuse_probe_test.dart</summary>

```dart
import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdfrx/pdfrx.dart';

final _binding = TestWidgetsFlutterBinding.ensureInitialized();
var _nextDocument = 0;

void main() {
  setUp(() => pdfrxInitialize());
  for (final viaPosition in [false, true]) {
    _testWidgets('audit E11 small pans using ${viaPosition ? "goToPosition" : "goTo"}', (tester) async {
      final fixture = await _Fixture.open(tester, shared: true);
      await fixture.center(tester);
      final origin = fixture.controller.visibleRect.topLeft;
      for (var i = 1; i <= 20; i++) {
        if (viaPosition) {
          await fixture.controller.goToPosition(
            documentOffset: origin + Offset(i * .5, i * .5),
            zoom: 2,
            duration: Duration.zero,
          );
          await tester.pump();
        } else {
          await fixture.pan(tester, Offset(i * .5, i * .5));
        }
        await _pumpUntil(tester, () => fixture.ready);
      }
      final calls = fixture.document.calls.length;
      final pixels = fixture.document.calls.fold<int>(0, (sum, call) => sum + call.width * call.height);
      print('AUDIT goToPosition=$viaPosition renders=$calls pixels=$pixels');
      expect(calls, viaPosition ? 21 : 1);
      await fixture.close(tester);
    });
  }
}

void _testWidgets(String description, WidgetTesterCallback callback) {
  testWidgets(description, (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    await _binding.setSurfaceSize(const Size(200, 200));
    addTearDown(() => _binding.setSurfaceSize(null));
    await callback(tester);
  });
}

Future<void> _pumpUntil(WidgetTester tester, bool Function() condition) async {
  for (var i = 0; i < 100; i++) {
    if (condition()) return;
    await tester.pump(const Duration(milliseconds: 20));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 2)));
  }
  expect(condition(), isTrue, reason: 'condition did not become true');
}

class _Fixture {
  _Fixture({required this.shared, required this.maximumBytes, required this.freePan, required PdfPageRotation rotation})
    : document = _Document(rotation),
      budget = PdfImageCacheBudget(maximumBytes: maximumBytes);
  final bool shared;
  final int maximumBytes;
  final bool freePan;
  final _Document document;
  final PdfImageCacheBudget budget;
  final controller = PdfViewerController();
  final boundaryKey = GlobalKey();
  Offset get centerPoint => controller.layout.pageLayouts.single.center;
  bool get ready => controller.visibleRenderState.value == PdfVisibleRenderState.ready;

  static Future<_Fixture> open(
    WidgetTester tester, {
    bool shared = false,
    bool freePan = false,
    int maximumBytes = 4 * 1024 * 1024,
    PdfPageRotation rotation = PdfPageRotation.none,
  }) async {
    final result = _Fixture(shared: shared, maximumBytes: maximumBytes, freePan: freePan, rotation: rotation);
    addTearDown(result.document.dispose);
    addTearDown(result.budget.dispose);
    await tester.pumpWidget(result.widget());
    await _pumpUntil(tester, () => result.ready);
    return result;
  }

  Widget widget({bool visible = true}) => MaterialApp(
    home: RepaintBoundary(
      key: boundaryKey,
      child: PdfViewer(
        PdfDocumentRefDirect(document, autoDispose: false),
        controller: controller,
        params: PdfViewerParams(
          isVisible: visible,
          imageCacheBudget: shared ? budget : null,
          maxImageBytesCachedOnMemory: maximumBytes,
          horizontalCacheExtent: 0,
          verticalCacheExtent: 0,
          pageDropShadow: null,
          normalizeMatrix: freePan ? (matrix, viewSize, layout, controller) => matrix : null,
          pagePaintCallbacks: [
            (canvas, rect, page) => canvas.drawRect(
              Rect.fromCenter(center: rect.center, width: 25, height: 25),
              Paint()..color = const Color(0x8055aaff),
            ),
          ],
          behaviorControlParams: const PdfViewerBehaviorControlParams(
            enableLowResolutionPagePreview: false,
            partialImageLoadingDelay: Duration.zero,
            trailingPageLoadingDelay: Duration.zero,
          ),
        ),
      ),
    ),
  );

  Future<void> center(WidgetTester tester, {double zoom = 2, bool wait = true}) async {
    document.calls.clear();
    await controller.goTo(controller.calcMatrixFor(centerPoint, zoom: zoom), duration: Duration.zero);
    await tester.pump();
    if (wait) await _pumpUntil(tester, () => ready);
  }

  Future<void> pan(WidgetTester tester, Offset offset, {double zoom = 2}) async {
    await controller.goTo(controller.calcMatrixFor(centerPoint + offset, zoom: zoom), duration: Duration.zero);
    await tester.pump();
  }

  Future<Uint8List> snapshot(WidgetTester tester) async {
    await tester.pump();
    final boundary = boundaryKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    return (await tester.runAsync(() async {
      final image = await boundary.toImage();
      try {
        return (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!.buffer.asUint8List();
      } finally {
        image.dispose();
      }
    }))!;
  }

  Future<void> close(WidgetTester tester) async {
    document.hold = false;
    for (final call in document.calls) {
      call.complete();
    }
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 100));
    expect(budget.estimatedBytes, 0);
  }
}

class _Document extends PdfDocument {
  _Document(PdfPageRotation rotation) : super(sourceName: 'test:partial-reuse:${_nextDocument++}') {
    _pages = [_Page(this, rotation)];
  }
  final _events = StreamController<PdfDocumentEvent>.broadcast();
  late List<PdfPage> _pages;
  final calls = <_RenderCall>[];
  bool hold = false;
  int colorOffset = 0;

  void changeContent() =>
      _events.add(PdfDocumentPageStatusChangedEvent(this, changes: {1: PdfPageStatusModified(page: pages.single)}));

  @override
  Stream<PdfDocumentEvent> get events => _events.stream;
  @override
  bool get isEncrypted => false;
  @override
  PdfPermissions? get permissions => null;
  @override
  List<PdfPage> get pages => _pages;
  @override
  set pages(List<PdfPage> pages) => _pages = pages;
  @override
  Future<void> dispose() => _events.close();
  @override
  Future<void> loadPagesProgressively<T>({
    PdfPageLoadingCallback<T>? onPageLoadProgress,
    T? data,
    Duration loadUnitDuration = const Duration(milliseconds: 250),
    int? startPageNumber,
  }) async {
    await onPageLoadProgress?.call(1, 1, data);
    _events.add(PdfDocumentLoadCompleteEvent(this));
  }

  @override
  Future<void> reloadPages({List<int>? pageNumbersToReload}) async {}
  @override
  Future<List<PdfOutlineNode>> loadOutline() async => const [];
  @override
  bool isIdenticalDocumentHandle(Object? other) => identical(this, other);
  @override
  Future<bool> assemble() async => false;
  @override
  Future<Uint8List> encodePdf({bool incremental = false, bool removeSecurity = false}) async => Uint8List(0);
  @override
  Future<T> useNativeDocumentHandle<T>(FutureOr<T> Function(int nativeDocumentHandle) task) async => task(0);
}

class _Page implements PdfPage {
  _Page(this.document, this.rotation);
  @override
  final _Document document;
  @override
  int get pageNumber => 1;
  @override
  double get width => rotation == PdfPageRotation.none ? 600 : 800;
  @override
  double get height => rotation == PdfPageRotation.none ? 800 : 600;
  @override
  bool get isLoaded => true;
  @override
  final PdfPageRotation rotation;
  @override
  PdfPageRenderCancellationToken createCancellationToken() => _Token();
  @override
  Future<List<PdfLink>> loadLinks({bool compact = false, bool enableAutoLinkDetection = true}) async => const [];
  @override
  Future<List<PdfPageImageObject>> loadImages() async => const [];
  @override
  Future<PdfPageRawText?> loadText() async => null;
  @override
  Future<PdfImage?> render({
    int x = 0,
    int y = 0,
    int? width,
    int? height,
    double? fullWidth,
    double? fullHeight,
    int? backgroundColor,
    PdfPageRotation? rotationOverride,
    PdfAnnotationRenderingMode annotationRenderingMode = PdfAnnotationRenderingMode.annotationAndForms,
    int flags = PdfPageRenderFlags.none,
    PdfPageRenderCancellationToken? cancellationToken,
    PdfPageRenderPriority? priority,
  }) async {
    final call = _RenderCall(
      x,
      y,
      width!,
      height!,
      fullWidth!,
      fullHeight!,
      cancellationToken!,
      annotationRenderingMode,
    );
    document.calls.add(call);
    if (!document.hold) call.complete();
    await call.completed.future;
    final pixels = Uint8List(width * height * 4);
    for (var row = 0; row < height; row++) {
      for (var column = 0; column < width; column++) {
        final index = (row * width + column) * 4;
        final checker = (((x + column) ~/ 8 + (y + row) ~/ 8) % 2) * 80;
        pixels[index] = 180 + (document.colorOffset % 60);
        pixels[index + 1] = 60 + checker;
        pixels[index + 2] = 40 + checker + (document.colorOffset % 120);
        pixels[index + 3] = 255;
      }
    }
    return PdfImage.createFromBgraData(pixels, width: width, height: height);
  }
}

class _RenderCall {
  _RenderCall(this.x, this.y, this.width, this.height, this.fullWidth, this.fullHeight, this.token, this.annotations);
  final int x, y, width, height;
  final double fullWidth, fullHeight;
  final PdfPageRenderCancellationToken token;
  final PdfAnnotationRenderingMode annotations;
  final completed = Completer<void>();
  void complete() {
    if (!completed.isCompleted) completed.complete();
  }
}

class _Token implements PdfPageRenderCancellationToken {
  @override
  bool isCanceled = false;
  @override
  void cancel() => isCanceled = true;
}
```

</details>

<details>
<summary>viewer_probes/link_hover_probe_test.dart</summary>

```dart
import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdfrx/pdfrx.dart';

import 'package:flutter/gestures.dart';

void main() {
  setUp(() => pdfrxInitialize());
  testWidgets('audit hover across empty area scans every loaded link rectangle', (tester) async {
    final document = _Document(1);
    addTearDown(document.dispose);
    final counter = _Visits();
    final links = [for (var i=0; i<1000; i++) PdfLink([_VisitRect(counter)], url: Uri.parse('https://example.test/$i'))];
    (document.pages.single as _Page).load = (_) async => links;
    final controller = PdfViewerController();
    await tester.pumpWidget(_viewer(document, controller));
    await _pump(tester);
    final region = tester.widgetList<MouseRegion>(find.byType(MouseRegion))
      .singleWhere((widget) => widget.onHover != null && !widget.opaque);
    final local = controller.globalToLocal(controller.documentToGlobal(controller.layout.pageLayouts.single.center)!)!;
    counter.checks = 0;
    for (var i=0; i<120; i++) {
      region.onHover!(PointerHoverEvent(position: local + Offset(i % 5, 0)));
    }
    print('AUDIT hover_events=120 link_rectangles=1000 contains_checks=${counter.checks}');
    expect(counter.checks, 120000);
    await _unmount(tester);
  });
}

class _Visits { int checks=0; }
class _VisitRect extends PdfRect {
  _VisitRect(this.counter) : super(10, 700, 11, 699);
  final _Visits counter;
  @override
  bool containsPoint(PdfPoint point, {double margin=0}) {
    counter.checks++;
    return super.containsPoint(point, margin: margin);
  }
}

Widget _viewer(
  _Document document,
  PdfViewerController controller, {
  bool visible = true,
  bool autoDetect = true,
  void Function(List<PdfLink>)? onPaint,
}) => MaterialApp(
  home: PdfViewer(
    PdfDocumentRefDirect(document, autoDispose: false),
    controller: controller,
    params: PdfViewerParams(
      isVisible: visible,
      verticalCacheExtent: 0,
      horizontalCacheExtent: 0,
      sizeDelegateProvider: PdfViewerSizeDelegateProviderLegacy(calculateInitialZoom: (_, _, _, _) => 1),
      linkHandlerParams: PdfLinkHandlerParams(
        onLinkTap: (_) {},
        linkColor: const Color(0x00000000),
        enableAutoLinkDetection: autoDetect,
        customPainter: onPaint == null ? null : (_, _, _, links) => onPaint(links),
      ),
      behaviorControlParams: const PdfViewerBehaviorControlParams(
        pageImageCachingDelay: Duration.zero,
        partialImageLoadingDelay: Duration.zero,
        trailingPageLoadingDelay: Duration.zero,
      ),
    ),
  ),
);

Future<void> _pump(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
    await tester.pump(const Duration(milliseconds: 30));
  }
}

Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(milliseconds: 100));
}

List<PdfLink> _links(String name) => [
  PdfLink(const [PdfRect(10, 700, 100, 680)], url: Uri.parse('https://example.com/$name')),
];

class _Document extends PdfDocument {
  _Document(int count) : super(sourceName: 'test:links:${_nextId++}') {
    pages = List.generate(count, (index) => _Page(this, index + 1));
  }

  static int _nextId = 0;
  final _events = StreamController<PdfDocumentEvent>.broadcast();

  @override
  late List<PdfPage> pages;

  @override
  bool get isEncrypted => false;

  @override
  PdfPermissions? get permissions => null;

  @override
  Stream<PdfDocumentEvent> get events => _events.stream;

  void replace(PdfPage page) {
    pages[page.pageNumber - 1] = page;
    _events.add(
      PdfDocumentPageStatusChangedEvent(this, changes: {page.pageNumber: PdfPageStatusChange.modified(page: page)}),
    );
  }

  @override
  Future<void> dispose() => _events.close();

  @override
  Future<void> loadPagesProgressively<T>({
    PdfPageLoadingCallback<T>? onPageLoadProgress,
    T? data,
    Duration loadUnitDuration = const Duration(milliseconds: 250),
    int? startPageNumber,
  }) async {}

  @override
  Future<void> reloadPages({List<int>? pageNumbersToReload}) async {}

  @override
  Future<List<PdfOutlineNode>> loadOutline() async => const [];

  @override
  bool isIdenticalDocumentHandle(Object? other) => identical(this, other);

  @override
  Future<bool> assemble() async => false;

  @override
  Future<Uint8List> encodePdf({bool incremental = false, bool removeSecurity = false}) async => Uint8List(0);

  @override
  Future<T> useNativeDocumentHandle<T>(FutureOr<T> Function(int nativeDocumentHandle) task) async => task(0);
}

class _Page extends Fake implements PdfPage {
  _Page(this.document, this.pageNumber);

  @override
  final PdfDocument document;

  @override
  final int pageNumber;

  @override
  bool get isLoaded => true;

  @override
  double get width => 600;

  @override
  double get height => 800;

  @override
  PdfPageRotation get rotation => PdfPageRotation.none;

  final calls = <bool>[];
  Future<List<PdfLink>> Function(bool) load = (_) async => _links('default');

  @override
  Future<List<PdfLink>> loadLinks({bool compact = false, bool enableAutoLinkDetection = true}) {
    calls.add(enableAutoLinkDetection);
    return load(enableAutoLinkDetection);
  }

  @override
  Future<PdfPageRawText?> loadText() async => null;

  @override
  PdfPageRenderCancellationToken createCancellationToken() => _Token();

  @override
  Future<PdfImage?> render({
    int x = 0,
    int y = 0,
    int? width,
    int? height,
    double? fullWidth,
    double? fullHeight,
    int? backgroundColor,
    PdfPageRotation? rotationOverride,
    PdfAnnotationRenderingMode annotationRenderingMode = PdfAnnotationRenderingMode.annotationAndForms,
    int flags = PdfPageRenderFlags.none,
    PdfPageRenderCancellationToken? cancellationToken,
    PdfPageRenderPriority? priority,
  }) async => PdfImage.createFromBgraData(Uint8List.fromList([255, 255, 255, 255]), width: 1, height: 1);
}

class _Token implements PdfPageRenderCancellationToken {
  @override
  bool isCanceled = false;

  @override
  void cancel() => isCanceled = true;
}
```

</details>

<details>
<summary>ארכיון: נספח השחזורים המקורי מ־19 בנובמבר, שהועבר מגוף ה־issue</summary>

**היסטורי בלבד.** הקוד והגרסאות להלן נשמרו כלשונם לתיעוד הסבב הראשון; רבים מהכשלים כבר תוקנו. זה אינו מצב החבילה הנוכחית ואין להחליף בו את השחזורים החדשים לעיל.

## נספח: שחזורים שניתן להריץ

<details>
<summary>קוד אבחון עצמאי ל־R01, R02, R03 ו־R09 — Node, ללא תלות ב־Flutter</summary>

הורץ עם Node v24.22.3 מול שני ה־SHAs המפורטים בראש ה־Issue. הקוד קורא את המקורות ואת ה־WASM המצורף ואינו משנה את ה־checkout. לשמור את הקוד הבא מחוץ לריפו בשם `pdfrx-audit.cjs` ולהעביר אליו את נתיב ה־checkout:

```bash
node /path/to/pdfrx-audit.cjs /path/to/pdfrx
```

בדיקות ה־Node הקיימות, שהורצו בנפרד על upstream והסתיימו ב־12 הצלחות:

```bash
node --test packages/pdfrx/test/pdfium_worker_metadata_test.cjs
```

**ה־assertions בקוד האבחון מאשרים את התנהגות התקלה הנוכחית.** אחרי תיקון הם אמורים להיכשל; יש להפוך אותם לבדיקות רגרסיה עם ציפיות להתנהגות התקינה. שני תרחישים משתמשים ב־WASM אמיתי, ושניים ב־mocks כמפורט בפלט. זו אינה מדידת RSS או בדיקת Flutter Web מלאה.

```javascript
// Temporary audit harness: reads the checked-out source without changing it.
const fs = require('node:fs');
const vm = require('node:vm');
const path = require('node:path');
const assert = require('node:assert/strict');
const root = process.argv[2] || process.cwd();

function workerContext() {
  const context = {
    self: { location: { href: 'audit' } },
    console: { log() {}, warn() {}, error() {} },
    TextEncoder, TextDecoder, Uint8Array, Float32Array, ArrayBuffer,
    onmessage: null, postMessage() {},
    fetch() { throw new Error('Unexpected network access'); },
  };
  vm.createContext(context);
  vm.runInContext(fs.readFileSync(path.join(root, 'packages/pdfrx/assets/pdfium_worker.js'), 'utf8'), context);
  return context;
}

async function failedOpenAllocationTracking() {
  const context = workerContext();
  context.wasmBytes = fs.readFileSync(path.join(root, 'packages/pdfrx/assets/pdfium.wasm'));
  context.encrypted = Uint8Array.from(fs.readFileSync(path.join(root, 'packages/pdfrx_engine/test/assets/encrypted.pdf'))).buffer;
  const attempts = await vm.runInContext(`(async () => {
    const { instance } = await WebAssembly.instantiate(wasmBytes, { env: emEnv, wasi_snapshot_preview1: wasi });
    Pdfium.initWith(instance.exports);
    Pdfium.wasmExports.FPDF_InitLibrary();
    const original = Pdfium.wasmExports;
    const live = new Map();
    Pdfium.wasmExports = {
      ...original,
      malloc(size) { const ptr = original.malloc(size); if (ptr) live.set(ptr, size); return ptr; },
      free(ptr) { live.delete(ptr); original.free(ptr); },
    };
    try {
      const attempts = [];
      for (let i = 0; i < 5; i++) {
        const result = loadDocumentFromData({ data: encrypted, password: 'wrong', useProgressiveLoading: false });
        attempts.push({ errorCode: result.errorCode, liveAllocations: live.size,
          liveBytes: [...live.values()].reduce((a, b) => a + b, 0) });
      }
      return attempts;
    } finally {
      for (const ptr of live.keys()) original.free(ptr);
      original.FPDF_DestroyLibrary();
    }
  })()`, context);
  assert.equal(attempts.length, 5);
  assert.equal(attempts[4].errorCode, 4);
  assert.equal(attempts[4].liveBytes, 5 * context.encrypted.byteLength);
  console.log(JSON.stringify({ test: 'real bundled WASM + encrypted.pdf: wrapper-level malloc/free tracking (not RSS)',
    inputBytes: context.encrypted.byteLength, attempts }, null, 2));
}

async function pendingWorkerError() {
  let worker;
  const context = {
    console: { log() {}, error() {} },
    Worker: class { constructor() { worker = this; } postMessage() {} },
  };
  vm.createContext(context);
  vm.runInContext(fs.readFileSync(path.join(root, 'packages/pdfrx/assets/pdfium_client.js'), 'utf8'), context);
  let state = 'pending';
  context.PdfiumWasmCommunicator.sendCommand('renderPage', {}).then(
    () => state = 'resolved', () => state = 'rejected',
  );
  worker.onerror(new Error('Injected worker error'));
  await new Promise(resolve => setImmediate(resolve));
  assert.equal(state, 'pending');
  console.log(JSON.stringify({ test: 'actual client.js + mock Worker error injection', afterErrorPromiseState: state }, null, 2));
}

async function rangeCloseRace() {
  const context = workerContext();
  const result = await vm.runInContext(`(async () => {
    let resume, started, closed = false, checksAfterClose = 0;
    const startedPromise = new Promise(resolve => started = resolve);
    const pendingDownload = new Promise(resolve => resume = resolve);
    const cache = {
      download: async () => { started(); await pendingDownload; return true; },
      missingRanges: () => [{ offset: 0, end: 1 }],
    };
    rangeDocumentAvailabilities[1] = { avail: 123, cache, downloadHintsPtr: 456,
      takeSegments: () => [{ offset: 0, end: 1 }] };
    disposers[1] = () => { delete rangeDocumentAvailabilities[1]; };
    Pdfium.wasmExports = {
      FPDFAvail_IsPageAvail() {
        if (closed) { checksAfterClose++; throw new Error('native availability accessed after document close'); }
        return PDF_DATA_NOTAVAIL;
      },
      FPDF_CloseDocument() { closed = true; },
      FPDF_ClosePage() {}, FPDFBitmap_Destroy() {}, free() {},
    };
    const rendering = renderPage({ docHandle: 1, pageIndex: 0, width: 1, height: 1 }).catch(error => error.message);
    await startedPromise;
    closeDocument({ docHandle: 1, formHandle: 0, formInfo: 0 });
    resume();
    const outcome = await rendering;
    return { checksAfterClose, outcome };
  })()`, context);
  assert.equal(result.checksAfterClose, 1);
  assert.equal(result.outcome, 'native availability accessed after document close');
  console.log(JSON.stringify({ test: 'actual worker range path + deferred mock download/native exports (not a real crash test)', ...result }, null, 2));
}

async function repeatedAssembly() {
  const context = workerContext();
  context.wasmBytes = fs.readFileSync(path.join(root, 'packages/pdfrx/assets/pdfium.wasm'));
  const objects = [
    '<< /Type /Catalog /Pages 2 0 R >>',
    '<< /Type /Pages /Count 3 /Kids [3 0 R 4 0 R 5 0 R] >>',
    ...[100, 200, 300].map(width => `<< /Type /Page /Parent 2 0 R /MediaBox [0 0 ${width} 400] >>`),
  ];
  let pdf = '%PDF-1.4\n';
  const offsets = [0];
  for (let i = 0; i < objects.length; i++) {
    offsets.push(pdf.length);
    pdf += `${i + 1} 0 obj\n${objects[i]}\nendobj\n`;
  }
  const xref = pdf.length;
  pdf += `xref\n0 ${offsets.length}\n0000000000 65535 f \n`;
  for (const offset of offsets.slice(1)) pdf += `${String(offset).padStart(10, '0')} 00000 n \n`;
  pdf += `trailer\n<< /Size ${offsets.length} /Root 1 0 R >>\nstartxref\n${xref}\n%%EOF`;
  context.pdfBytes = Uint8Array.from(Buffer.from(pdf)).buffer;
  const result = await vm.runInContext(`(async () => {
    const { instance } = await WebAssembly.instantiate(wasmBytes, { env: emEnv, wasi_snapshot_preview1: wasi });
    Pdfium.initWith(instance.exports);
    Pdfium.wasmExports.FPDF_InitLibrary();
    const document = loadDocumentFromData({ data: pdfBytes });
    try {
      const widths = () => [0, 1, 2].map(index => _loadPageMetadata(document.docHandle, index).width);
      const result = { initial: widths() };
      // pdfrx_wasm.dart builds the same indices again after assemble(), because it does not replace its page proxies.
      const command = { docHandle: document.docHandle, pageIndices: [2, 0, 1], rotations: [null, null, null] };
      assemble(command);
      result.afterFirstAssemble = widths();
      assemble(command);
      result.afterSecondAssemble = widths();
      return result;
    } finally {
      closeDocument(document);
      Pdfium.wasmExports.FPDF_DestroyLibrary();
    }
  })()`, context);
  assert.deepEqual(Array.from(result.afterFirstAssemble), [300, 100, 200]);
  assert.deepEqual(Array.from(result.afterSecondAssemble), [200, 300, 100]);
  console.log(JSON.stringify({ test: 'real bundled WASM repeated assembly commands; Dart stale-proxy premise verified by source inspection', ...result }, null, 2));
}

(async () => {
  await failedOpenAllocationTracking();
  await pendingWorkerError();
  await rangeCloseRace();
  await repeatedAssembly();
})().catch(error => { console.error(error); process.exitCode = 1; });
```

</details>


</details>

**yom-chadash** 2026-11-28T22:36:
## סבב שלישי — מה הושלם, מה עדיין חסר, ואילו פערים נוספים שוחזרו

**בדיקה עצמאית של הסוקר הראשי ושלושה סוכני סקירה, 28 בנובמבר 2026 (UTC).** נבדקו הקוד הנוכחי, הגרסה שאוצריא צורכת בפועל, ה־PRים, בדיקות רגרסיה ושחזורים חדשים. זו ביקורת והגדרת עבודת המשך; לא בוצעו בסבב הזה תיקוני production.

### 1. קודם כול: מצב התלות השתנה, והרישום הקודם בראש ה־issue התיישן

| רכיב | גרסה/commit שנבדקו |
|---|---|
| אוצריא, `dev` | [`af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab`](https://github.com/Otzaria/otzaria/commit/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab) |
| התלות הנעולה של אוצריא | [`Y-PLONI/pdfrx@0ec79a92f9466c64da902acda8c8ed599bf8b7e3`](https://github.com/Y-PLONI/pdfrx/commit/0ec79a92f9466c64da902acda8c8ed599bf8b7e3) |
| upstream | [`espresso3389/pdfrx@202dce2c14fe92c2d9103660d535ce92daa8a3d0`](https://github.com/espresso3389/pdfrx/commit/202dce2c14fe92c2d9103660d535ce92daa8a3d0) |
| חבילות PDF באוצריא | `pdfrx 3.2.0`, `pdfrx_engine 0.10.0`, `pdfium_dart/pdfium_flutter 0.4.4`; ארבעתן נעולות לאותו SHA מלא |
| סביבת האפליקציה והבדיקה המקומית | Flutter `3.47.9`, Dart `3.13.7`; אין כאן הצעה להחליף את מנוע Windows המותאם |

**[#6126 מוזג ב־27 בנובמבר](https://github.com/Otzaria/otzaria/pull/6126).** ה־[lockfile הנוכחי](https://github.com/Otzaria/otzaria/blob/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab/pubspec.lock#L1359-L1394) מצביע בפועל ל־fork החדש. השוואת upstream מול ה־pin הנצרך מצאה 11 קבצים שונים של דרישות SDK, CI, תיעוד פקודות ותיקון תזמון בבדיקה; **אין הבדלים בקוד production של החבילות או בנכסי ה־Web**. לכן אין עוד משימה פתוחה של עצם אימוץ עשרת תיקוני upstream האחרונים.

כל עשרת ה־PRים שבראש ה־issue תוארו כ״פתוחים״ **מוזגו ב־26 בנובמבר**, וקוד החבילה שלהם נמצא ב־pin:

| משימה | PR שכבר מוזג | משימה | PR שכבר מוזג |
|---|---|---|---|
| R01 | [#870](https://github.com/espresso3389/pdfrx/pull/870) | S15 | [#871](https://github.com/espresso3389/pdfrx/pull/871) |
| E09 | [#872](https://github.com/espresso3389/pdfrx/pull/872) | E03 | [#873](https://github.com/espresso3389/pdfrx/pull/873) |
| Q01 | [#874](https://github.com/espresso3389/pdfrx/pull/874) | R10 | [#875](https://github.com/espresso3389/pdfrx/pull/875) |
| E12 | [#876](https://github.com/espresso3389/pdfrx/pull/876) | E10 | [#878](https://github.com/espresso3389/pdfrx/pull/878) |
| S02, דיווח native | [#879](https://github.com/espresso3389/pdfrx/pull/879) | M01, scheduler | [#880](https://github.com/espresso3389/pdfrx/pull/880) |

CoreGraphics הוא עדיין backend ניסיוני נפרד: הימצאות קוד E12 במאגר אינה אומרת שאוצריא משתמשת בו. כמו כן, אימוץ הספרייה אינו מפעיל אוטומטית APIs אופציונליים כגון `useCompactText` או מדיניות הגבלת תוצאות.

### 2. בדיקת המשימות הקודמות: 39 מימושים קיימים, ארבע משימות רחבות עדיין חלקיות

הסימון המקורי `[x]` מציין שהמימוש והבדיקות של המשימה הושלמו. הוא אינו אישור שכל תרחיש אפשרי נמדד במכשיר. בדקנו את המנגנונים גם בקוד ה־pin; אין הצדקה להתחיל מחדש את 39 המימושים המסומנים.

| תחום ומשימות | מה קיים בקוד הנוכחי | יתרה מדויקת |
|---|---|---|
| R01–R04 | פינוי קלט בכשל פתיחת Web, lifetime של מסמך, סיום בקשות בכשל worker, deadlines לגוף HTTP וביטול transport | שימור רגרסיות; עקביות גרסאות Range היא T04, לא חזרת בעיית ה־timeout |
| R05 | בעלות על פתיחת מסמך באינדוקס וסגירת late completion; retry אינו מזניק שוב את אותו Future שעדיין פועל | מספר עבודות שונות שממשיכות אחרי timeout עדיין אינו מוגבל — T06 |
| R06–R08 | partial-only מתוקצב, retry/backoff לרינדור ו־generation ב־`PdfPageView` | לא נמצא כשל חדש במנגנונים האלה; אין להסיק spinner באוצריא מכך ש־load-finished מחכה לתמונה |
| R09–R10 | זהות עמודים אחרי assembly ויצוא חוזר ב־Web; בדיקת תוצאת שמירה native והפצת כשל | השהיית עבודה נראית בזמן compose ארוך היא T03 |
| E01, E08 | תעדוף וביטול רינדור, cooperative steps, מסלול display-only ב־Web והמרת alpha מחוץ ל־UI ב־native | metadata ופעולות compute ארוכות זקוקות לכיסוי נוסף — T03/T08 |
| E02, E03, E06 | copy שאינו מחזיק geometry של ספר שלם; מטמון טקסט קומפקטי; `maxResults` עם completeness מפורש | מדיניות אימוץ באוצריא ב־M02; תגובתיות בתוך עמוד צפוף ב־T02 |
| E04, E07 | cache מוגבל לקישורים ו־single-flight; prefetch באוצריא עם generation, ביטול והגנת תקציב | מדידת release של האפליקציה; hover עתיר קישורים הוא מועמד P3 בלבד |
| E05, E10 | freshness/304/no-store, איחוד ranges, single-flight ו־quota למטמון דיסק | T04 מטפל בזהות representation בין בלוקים; אינו מבטל את התיקונים הקיימים |
| E09 | API ל־sink עם backpressure ב־native; באוצריא פלט לקובץ והפחתת עותקים מלאים | Web/custom עדיין כוללים fallback מלא; T03 עוסק בהוגנות תזמון, לא בחזרת עותק הפלט הישן |
| E11 | אינדקס hit testing לטקסט ו־partial overscan/reuse | מסלול `goToPosition` מפנה את ה־partials ללא תנאי — השלמה ממוקדת T10 |
| E12 | תור ותקצוב של backend CoreGraphics, lifecycle ונתיב custom לקובץ | backend ניסיוני; אין מסקנה על עדיפותו או על מכשיר Apple פיזי |
| Q01 | suites אוטומטיים ב־CI ומסלול מדידות נפרד | Q02 ממשיך לכסות אפליקציה ומכשירים |
| S01, S03–S05 | שיתוף payload של פונטים; צמצום העתקת קלט; ownership בפתיחת native; תיקון reloadPages | דיווחי Web ב־T05 ומנות metadata ב־T08 הם כיסוי נוסף |
| S06–S10 | זהות builder, metadata משותף, הפרדת תוכן/geometry, התראות תקציב ממוקדות ונרמול עברית | T01 עוסק ב־invalidation שנותר אחרי migration מוצלח |
| S11–S12, S16 | עדכוני חיפוש לפי עמוד, הדגשות לפי צורך, מדידת עמודי טווח בהדפסה | לא לשכפל את המימוש; `PdfPageHighlights` כבר מפנה זמן כל 128 התאמות |
| S13–S15, S17 | שימוש בתשובת 200 קיימת, איחוד Range ב־Web, חיפוש בלוקים בינארי, פינוי מגדלת | תחזוקת sparse intervals ב־T07 נפרדת מנתיב הקריאה שתוקן ב־S15 |

**ארבע המשימות המקוריות שנותרו פתוחות:**

| ID | מה כבר הושלם | מה עוד נדרש לסגירה |
|---|---|---|
| **M01** | כלי מדידה, probes ומימוש scheduler; מדידות נקודתיות קודמות | baseline והשוואה חוזרת על האפליקציה הנוכחית בקורפוס אמיתי, profile/release, חימום/חזרות ומכשירים זהים. מדידות ניסויי layout ישנים אינן מדידה של #6126 |
| **M02** | שדרוג החבילות, lockfile, מעבר ל־`layoutStrategy`, tree של תוצאות ותקציב תמונות החדש | בחירה ומדידה של `useCompactText`; החלטה על תקרת/דפדוף תוצאות ומצב partial אם מאמצים; אימות השילוב. אין עוד ״ממתינים לאימוץ/backport״. T01 מכסה invalidation מיותר שנותר |
| **Q02** | הרבה בדיקות native, packaging, lifecycle, כמה חלונות וארכיטקטורות ב־CI | QA על release bundle במכשירים פיזיים, מדפסת, שינה/חזרה ולחץ זיכרון. CI ירוק אינו תחליף לבדיקות האלה |
| **S02** | שיתוף טעינת פונטים ודיווח missing-fonts לפי פעולות ב־native; #879 נצרך בפועל | אוצריא מאזינה ל־replay בתחילת פתיחה בלבד ומבטלת את המנוי אחרי event turn; יש לחבר דיווחים מאוחרים מרינדור/חילוץ ולרענן רק את המסמך הרלוונטי. ב־Web קיים גם T05 |

מקורות שילוב: [BookViewLayout החדש](https://github.com/Otzaria/otzaria/blob/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab/lib/pdf_book/utils/pdf_book_layout.dart#L93-L149), [מדיניות הפונטים והמנוי הקצר](https://github.com/Otzaria/otzaria/blob/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab/lib/pdf_book/utils/pdf_font_fallback.dart#L23-L84), [העברת maxResults, ללא הפעלת compact במסלול הזה](https://github.com/Otzaria/otzaria/blob/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab/lib/pdf_book/utils/centered_text_search_session.dart#L301-L319). [#5800](https://github.com/Otzaria/otzaria/pull/5800) ו־[#5865](https://github.com/Otzaria/otzaria/pull/5865) נסגרו ללא מיזוג; אין לספור אותם כתיקון שנכנס. [#5944](https://github.com/Otzaria/otzaria/pull/5944) ו־[#5945](https://github.com/Otzaria/otzaria/pull/5945) כן מוזגו.

### 3. ממצאים ומשימות המשך ממוקדות

הקוד המלא של השחזורים, הוראות ההרצה והבחנה בין PDFium אמיתי ל־test doubles נמצאים ב־[נספח השחזורים של הסבב](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7246848001). תשע משימות מכסות מסלולים נוספים; T10 הוא השלמת כיסוי ל־E11. אין כאן עשר טענות עצמאיות לשיפור ביצועי האפליקציה כולה.

#### T01 — P1: עדכון חיפוש או צבע רקע גורר חישוב פריסה של הספר כולו

**מה שוחזר:** על widget אמיתי עם 10,000 עמודים סינתטיים ומידות קבועות:

| 20 פעולות | קריאות `layout.resolve` | קריאות width/height |
|---|---:|---:|
| pan רגיל | 0 | 190 |
| `searcher.notifyListeners()` | 20 | 800,200 |
| parent rebuild שמשנה רק צבע | 20 | 800,200 |

ה־[searcher קורא ל־controller.invalidate](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_text_searcher.dart#L219-L228), ו־[invalidate מכריח relayout](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L6916-L6919). גם [didUpdateWidget מסמן layout dirty ללא הבחנה](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L392-L396). כך עוקפים את [ה־fast path התקין](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2078-L2114). באוצריא [BookViewLayout סורק את מידות העמודים לפני החזרת layout שמור](https://github.com/Otzaria/otzaria/blob/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab/lib/pdf_book/utils/pdf_book_layout.dart#L107-L141).

**טיפול וקבלה:** להפריד repaint/semantics מ־geometry invalidation; notifications של התקדמות חיפוש או הדגשות לא יכריחו פריסה. לסמן dirty רק בשינוי קלט רלוונטי, ולהשאיר force-relayout מפורש לצרכנים עם layout mutable. ב־100/1,000/10,000 עמודים, אותם 20 עדכונים ללא שינוי geometry לא יסרקו את הספר; שינוי מידות, viewport/strategy רלוונטי, סדר עמודים וכריכה עדיין יעדכנו עיגון ו־RTL נכון. **800,200 נמדד עם SequentialPagesLayout, לא במסך אוצריא**; הקישור לאפליקציה הוא מסלול הקוד, לא מדידת frame-time שלה.

#### T02 — P1: חיפוש בעמוד צפוף אינו מפנה זמן לאירוע הביטול

**מה שוחזר:** `PdfTextSearchSession` ו־`PdfPageText` אמיתיים, עם מסמך/controller מדומים וטקסט סינתטי. `Timer.run` לביטול נקבע בזמן טעינת הטקסט. בעמוד של 10,000 התאמות וגם בעמוד של 50,000 התאמות, הטיימר רץ רק **לאחר שכל ההתאמות נוצרו והסריקה הסתיימה**. `await for` ו־`async*` לבדם אינם מבטיחים מסירת שליטה לתור האירועים.

מקורות: [לולאת התאמות ויצירת תוצאות](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_text_searcher.dart#L439-L455), [הזרם מתוך Pattern.allMatches](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/pdf_text.dart#L104-L124).

**טיפול וקבלה:** לעבד התאמות במנות לפי תקציב זמן/כמות, למסור שליטה לתור האירועים, ולבדוק generation אחרי החזרה. טיימר ביטול צריך לרוץ לפני יצירת כל 50,000 התוצאות, ויצירת תוצאות מהחיפוש הישן תיפסק בתוך המנה המוגדרת. לשמר סדר, completeness ו־maxResults. זה נדרש גם כאשר מחליטים להשאיר חיפוש מלא ללא תקרה; הוא נפרד מהדגשות S12 שכבר מחולקות למנות. regex בודד ארוך עדיין דורש טיפול/מדידה נפרדים — חלוקת התוצאות אינה מבטיחה interrupt בתוך פעולת regex סינכרונית.

#### T03 — P1: compose/ייצוא N-up ארוך תופס את עובד PDFium ומעכב עמוד נראה

**מה שוחזר בפועל:** הסוקר הראשי הריץ את `PrintPdfSource.file(...).open(useProgressiveLoading: true)` ואת `composePdfSheetsToFile` של אוצריא, עם PDFium אמיתי, PDF סינתטי של 1,000 עמודים ו־25 מקטעי path לעמוד, שני עמודים לגיליון. אחרי תחילת compute הוזמן render בעדיפות גבוהה של מסמך אחר שכבר היה פתוח.

בשתי הרצות סופיות סדר ההשלמה היה **export → visible render**. בריצה עם control, רינדור העמוד ללא ייצוא ארך 779µs; הבקשה תחת ייצוא הוגשה 6,723µs אחרי תחילת compute והמתינה 7,097,458µs. בריצה נוספת ההמתנה הייתה 7,532,863µs. הפלט היה 577,057 בתים. **אלה זמני Flutter test/debug על קלט סינתטי; אין להסיק מהם זמן release, יחס האצה או latency טיפוסי של ספר אמיתי.** הראיה המרכזית היא שאין הזדמנות לרינדור להשתחל בתוך ה־batch.

ה־[composer נשלח כ־compute אחד](https://github.com/Otzaria/otzaria/blob/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab/lib/printing/pdf_sheet_composer.dart#L79-L112), ובתוכו [arrange, ImportNPagesToOne, סידור RTL ושמירה](https://github.com/Otzaria/otzaria/blob/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab/lib/printing/pdf_sheet_composer.dart#L209-L245). ה־[worker מפעיל את ה־callback הסינכרוני עד סיומו](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/native/worker.dart#L451-L489). priority משנה סדר בין עבודות; הוא אינו קוטע callback שכבר רץ.

**טיפול וקבלה:** קודם להפריד במדידה import/compose/reorder/save; לחלק שלבים הניתנים לחלוקה למנות עם ownership ו־resource leases ולהעביר אותן למנגנון cooperative, כך שעבודה נראית תוכל לרוץ ביניהן. להימנע מעבודה על טווח שאינו נדרש. ביטול יעצור מנות עתידיות, ושמירת PDF/וקטורים/סדר RTL ו־cleanup תישאר תקינה. `FPDF_SaveAsCopy` וקריאות PDFium אטומיות אינן ניתנות לקטיעה שרירותית; צריך למדוד את המגבלה ולהגדיר יעד בר־מימוש. **לא להסיר process gate ולא להפעיל גישה מקבילית לא מוגנת ל־PDFium.** תיקוני E09 כבר חוסכים זיכרון פלט; הם אינם פותרים את גרעיניות העבודה הזו.

#### T04 — P1, תקינות: native Range cache יכול לערבב שתי גרסאות באותו אורך

**מה שוחזר:** הקוד האמיתי של מטמון HTTP/דיסק, temp directory אמיתי ו־HTTP/backend מדומים: בלוק ראשון `ABCD` מתוך `ABCDEFGH` עם ETag v1; בלוק שני `efgh` מתוך `abcdefgh` עם ETag v2. ה־backend קיבל **`ABCDefgh`**, המטמון סומן מלא, וה־ETag השמור היה v2. לא נשלחו If-Range/If-Match המחייבים את זהות הגרסה. זו הוכחת ערבוב bytes; לא בוצעה כאן בדיקת רינדור של PDF פגום אמיתי.

מקורות: [כותרות הבקשה](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/native/pdf_file_cache.dart#L793-L803), [אימות Content-Range ושמירת validators](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/native/pdf_file_cache.dart#L859-L895). בדיקות freshness/304/no-store/coalescing הקיימות עוברות; הן אינן מכסות החלפת ייצוג בין בלוקים באותו אורך.

**טיפול וקבלה:** לקבע זהות representation לכל מסמך/מטמון פעיל, להשתמש ב־validator מתאים לבקשות המשך ולדחות או להתחיל מחדש בבעלות חדשה כאשר המקור השתנה. לטפל ב־206 עם ETag שונה, בתשובת 200 ל־conditional range ובשרת ללא validator חזק; לא להחליף bytes מתחת למסמך PDFium חי. מבחן זהה לשחזור לא יחזיר hybrid בשום מסלול. זה נוגע ל־URL/native; אין לייחס את הממצא לביצועי פתיחת קבצים מקומיים באוצריא.

#### T05 — P1, תקינות: דיווחי פונטים חסרים ב־Web עוברים למסמך אחר או אובדים

**מה שוחזר:** פונקציות worker וה־font mapper האמיתיות, עם doubles מבוקרים לקריאות native ולהמתנת Range:

1. A מדווח פונט בעמוד ראשון וממתין לרשת; B מתחיל extraction: B מקבל את הפונט של A יחד עם שלו, ו־A מקבל רק דיווח מאוחר יותר.
2. `reloadPages` של A אינו מחזיר את הדיווח שנוצר בו; הפעולה הבאה של B מקבלת אותו.
3. אותו face חסר בשני מסמכים מדווח רק בראשון, בגלל dedup גלובלי.

מקורות: [missingFonts/lastMissingFonts ו־reset](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/assets/pdfium_worker.js#L1721-L1743), [טעינה הדרגתית עם await](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/assets/pdfium_worker.js#L1899-L1936), [reloadPages](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/assets/pdfium_worker.js#L1948-L1980), [dedup ב־mapper](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/assets/pdfium_worker.js#L3142-L3159).

**טיפול וקבלה:** תחימת capture סביב כל פעולה סינכרונית וייחוס למסמך/דור הנכון, גם כשפעולה לוגית מתפצלת סביב await; להפריד cache גלובלי של font payload מן הדיווח הנדרש לכל מסמך. לכסות progressive/loadText/render/reload ושני מסמכים המבקשים אותו face. הסקריפט הנוכחי משתמש ב־doubles; להוסיף בהמשך fixture של PDF עם פונט חסר ב־WASM ובדפדפן. **#879 תיקן native ונצרך בפועל; אין לשכפל אותו.** T05 הוא החלק הנוסף ב־Web, ו־S02 ממשיך לטפל בשילוב האפליקציה.

#### T06 — P2: timeout באינדוקס אינו מגביל עבודות ממתינות של עמודים שונים

**ממצא סטטי, לא מדידת PDFium תקוע:** [extractPageTextsWithRetry](https://github.com/Otzaria/otzaria/blob/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab/lib/indexing/repository/indexing_repository.dart#L1861-L1913) שומר Future שפג זמנו, ממשיך לעמוד הבא, ואז חוזר להמתין לאותן עבודות. זה נכון למניעת retry כפול לאותו עמוד, אך מאפשר להוסיף עבודה חדשה לכל עמוד בעוד ה־worker חסום. [הבדיקה הקיימת של 100 עמודים תקועים](https://github.com/Otzaria/otzaria/blob/af6dab90e8acbf0b7660f1f3dbc5ba54385f93ab/test/indexing/repository/pdf_text_timeout_test.dart#L57-L80) אף מצפה ל־100 עבודות שונות; היא אינה בודקת תקרת pending. [פעולות extraction מחזיקות lifetime](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/native/pdfrx_pdfium.dart#L1653-L1692), ו־[close ממתין לבעלי שימוש פעילים](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/native/resource_lifetime.dart#L48-L63); timeout על Future אינו מבטל עבודה שכבר נשלחה או משחרר לבדו את המסמך.

**טיפול וקבלה:** להוסיף backpressure על מספר עמודים שונים שטרם הסתיימו; להפסיק admission כשה־worker אינו מתקדם; לבטל עבודות שטרם החלו כאשר generation בוטל; לשמור ownership על late completion ועל close. בתרחיש worker חסום, עומק התור והמשאבים יהיו חסומים ולא יגדלו פעם בחמש שניות עד סוף הספר. לבדוק התאוששות והשלמת close בדיוק פעם אחת. אין כאן הבטחה להפסיק `FPDFText_*` סינכרוני שכבר התחיל, ואין לפתוח מחדש את תיקון late-open ב־R05.

#### T07 — P2: תחזוקת sparse ranges ב־Web נשארה ריבועית

נתיב הקריאה הבינארי של S15 קיים ופועל. הממצא החדש הוא במסלול ניהול האינטרוולים: [_addRange מעתיק, ממיין וממזג את הרשימה](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/assets/pdfium_worker.js#L1065-L1077), ו־[missingRanges מתחיל מההתחלה](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/assets/pdfium_worker.js#L968-L988).

בהפעלת `PdfRangeCache` האמיתי על בלוקים לא רציפים של 64KiB וביניהם חורים של 64KiB:

| אינטרוולים | references שהועתקו בהוספה | ביקורים ב־ranges בחישוב חוסרים |
|---:|---:|---:|
| 256 | 32,640 | 33,151 |
| 512 | 130,816 | 131,839 |
| 1,024 | 523,776 | 525,823 |

העמודה הראשונה היא N(N−1)/2. **אלה מוני פעולות על sparse pattern, לא זמן הורדה, bytes שהועתקו ב־payload או RSS.** בגישה רציפה האינטרוולים מתמזגים ומספרם קטן בהרבה.

**טיפול וקבלה:** לאתר gap בעזרת חיפוש בינארי, למזג שכנים בלבד, ולהוסיף append fast path במקום בנייה מחדש של כל הרשימה. לשמור coalescing, ביטול ו־ownership של backing buffers, ולמדוד גם זיכרון אינדקס. בדיקת scale של 256/512/1,024 אינטרוולים לא תצבור העתקה/סריקה ריבועית לאותו דפוס, וה־WASM fixtures הקיימים ישמרו טקסט ופיקסלים.

#### T08 — P2: מדידת metadata ב־Web אינה מפנה זמן להודעות render/cancel

הסקריפט הפעיל את worker האמיתי עם שעון מבוקר של 2ms לעמוד ו־native/range doubles. ב־progressive עם תקציב 250ms נמדדו **126 עמודים לפני שהודעה שכבר המתינה קיבלה זמן לרוץ**; ב־reload של 1,000 עמודים נמדדו **כל 1,000** קודם. await שמסתיים מיד יכול להישאר בתור microtasks.

מקורות: [ברירת המחדל ושליחת מדידות מ־Dart](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/wasm/pdfrx_wasm.dart#L565-L596), [לולאת progressive](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/assets/pdfium_worker.js#L1899-L1917), [reloadPages ללא תקציב מנה](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/assets/pdfium_worker.js#L1948-L1980). שיפור תור הרינדור ב־E01 אינו מספיק אם הודעת רינדור חדשה עוד לא נקראה.

**טיפול וקבלה:** מנות metadata קטנות ומתוקצבות, yield לתור האירועים ובדיקת generation/cancel ביניהן; שימור snapshot, resource leases ואיחוד צרכני המדידה. הודעת render/cancel שמגיעה במהלך מדידת 1,000 עמודים תטופל בתוך מספר מנות מוגדר, לפני מדידת כל הספר. לצמצם גם רשימות אינדקסים גדולות אם profiling מצדיק. **250ms ו־2ms הם קלט לשעון הסינתטי של השחזור; לא מדידת FPS או stall בדפדפן אמיתי.**

#### T09 — P2: גיאומטריית נגישות מחושבת מחדש בכל pan

בעמוד עם 10,000 תווים ועוד 99 מעברי שורה, 20 pans דרך widget אמיתי ביצעו **202,000 קריאות `rect.left` כאשר semantics פעיל**, לעומת אפס כשהוא כבוי. אין כאן סריקת כל הספר; מדובר בעמודים הנראים ובמסלול המופעל כשנגישות פעילה/מאולצת.

מקורות: [בניית semantics לעמודים נראים](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2262-L2303), [פיצול לשורות וחישוב boundingRect מחדש](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2356-L2375), [לולאת מלבני תווים](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx_engine/lib/src/pdf_rect.dart#L158-L177).

**טיפול וקבלה:** cache מוגבל של שורות, bounds וכיווניות לפי זהות/גרסת הטקסט; בזמן pan לעדכן transform בלבד. אותו רצף תנועה לא יסרוק מחדש charRects ללא שינוי תוכן. לפנות cache בהתאם לתקציב ולשמר labels, סדר קריאה, RTL ופוקוס. **אין לכבות נגישות כאופטימיזציה**, ואין להסיר שורות מתהליך קורא המסך בלי בדיקת חוויית השימוש. המונה מוכיח עבודה חוזרת; השפעת CPU/frame-time תימדד ב־M01.

#### T10 — P2, השלמת E11: `goToPosition` מפנה tiles שהיו ניתנים לשימוש חוזר

ה־API [קורא ללא תנאי ל־releasePartialImages לפני המעבר](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L3894-L3913). באותו fixture וב־20 הזזות קטנות שכלולות בכיסוי ה־tile:

| API | רינדורים | פיקסלים שהתבקשו |
|---|---:|---:|
| `goTo(calcMatrixFor(...))` | 1 | 62,500 |
| `goToPosition(...)` | 21 | 1,312,500 |

**טיפול וקבלה:** לאפשר למנגנון reuse הקיים להכריע לפי content/scale/coverage גם ב־API הזה. לבדוק שני מסלולי ניווט באותו test ולשמר invalidation אמיתי בשינוי תוכן, zoom או כיסוי, עם תקציב מקומי ומשותף. זהו חור כיסוי של E11 שבוצע, לא דרישה לכתוב את מנגנון ה־reuse מחדש. **לא נמצא שימוש ב־goToPosition באוצריא הנוכחית**, ולכן אין לייחס את ההפרש לביצועי האפליקציה.

### 4. מועמד נוסף לפרופיילינג, ללא טענת חיסכון גדול עדיין

**P3 — קישורים צפופים בזמן hover:** [חיפוש הקישור במיקום עדיין ליניארי](https://github.com/Y-PLONI/pdfrx/blob/0ec79a92f9466c64da902acda8c8ed599bf8b7e3/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L7457-L7469). fixture של 1,000 מלבני קישורים ו־120 אירועי hover באזור ריק ביצע 120,000 בדיקות contains. E04 כבר פתר retention/single-flight, ואינדקס הטקסט ב־E11 אינו אינדקס קישורים. למדוד PDF אמיתי עתיר קישורים לפני הוספת אינדקס/last-hit cache, ולשמור סדר hit, rotation ותקציב. לא נוספה כאן משימת ״אופטימיזציה משמעותית״ על בסיס מונה בלבד.

### 5. מה הורץ בסבב הזה ומה לא

**584 מקרי בדיקה קיימים, ללא ספירה כפולה של reruns, עברו על הקוד הנצרך:**

| סביבת בדיקה | מספר | תחומים |
|---|---:|---|
| Node/Web | 194 | כל סוויטות `pdfium_*_test.cjs`, כולל בדיקות עם PDFium WASM אמיתי ו־doubles |
| Dart engine | 192 | 136 HTTP/text-cache/נרמול; 19 link-cache; 8 shared progressive metadata; 26 worker/cooperative queue; 3 render-priority עם PDFium |
| Flutter | 198 | 163 viewer/lifecycle/cache/pixels; 35 compact search/result limits/retention |
| **סה״כ** | **584** | חלק מן הבדיקות משתמשות ב־PDFium ובפיקסלים אמיתיים, ואחרות ב־test doubles |

בנפרד עברו **9 מקרי אבחון חדשים ב־Flutter**: שישה viewer probes, שני dense-search probes ומקרה אחד של composer אמיתי. בנוסף הורץ שחזור HTTP ב־Dart ושלוש קבוצות אבחון worker ב־Node; הסוקר הראשי חזר עצמאית על קבוצות ה־Node. **האבחונים מגדירים assertions של ההתנהגות הבעייתית; ״עברו״ כאן פירושו שהבעיה שוחזרה, לא שתוקנה.** קוד השחזורים זמין ב־[נספח](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7246848001).

אימות CI מרוחק, בנפרד מההרצות המקומיות:

- [CI של ה־pin המדויק 0ec79a92](https://github.com/Y-PLONI/pdfrx/actions/runs/45914105411) הסתיים בהצלחה. נבדקו גם jobs/steps של Linux, Windows, Web/browser, ARM64, Android, iOS ו־macOS. build אינו שקול להרצה על כל מכשיר.
- [Flutter Tests של אוצריא על af6dab90](https://github.com/Otzaria/otzaria/actions/runs/46194650993) הסתיים בהצלחה במהלך הבדיקה הזו.
- [ריצת performance של #6126](https://github.com/Otzaria/otzaria/actions/runs/45917917208) הצליחה על head מוקדם יותר של ה־PR; היא אינה מדידת release חדשה של af6dab90.

לא הורצו מקומית בסבב הזה כל סוויטת האפליקציה או `flutter analyze` מלא שלה, בדיקות על מכשירים פיזיים/מדפסת, או השוואת RSS/CPU/FPS מקצה לקצה ב־release. לא נטען שהשיפור הכולל נמדד. ניסיון אבחון מוקדם עם 10,000 עמודים ו־openData הגיע ל־timeout של harness; הוא הוחלף בשחזור מסלול הקובץ האמיתי לעיל, ואינו משמש ראיה ל־deadlock או לבעיה נוספת.

### 6. סדר ביצוע מוצע ותנאי סיום

1. **תגובה בזמן שימוש:** T01, T02 ו־T03 — למנוע סריקות פריסה לא נחוצות, לאפשר ביטול בתוך עמוד צפוף, ולפנות את עובד PDFium בין מנות ייצוא.
2. **תקינות וזהות מסמך:** T04 ו־T05, לצד S02 האפליקטיבי — להבטיח bytes מאותה גרסה ודיווח פונטים למסמך הנכון, כולל דיווחים מאוחרים.
3. **עבודה חסומה וגדלים גדולים:** T06, T07 ו־T08 — backpressure של אינדוקס, תחזוקת sparse ranges וזמן תגובה בזמן metadata.
4. **מסלולים משלימים:** T09 ונגישות, T10/API נוסף של partial reuse; hover צפוף רק אחרי profiling.
5. **סגירת M01/M02/Q02:** קורפוס עם hashes, ספרים סרוקים וטקסטואליים, עברית/RTL ופונטים חסרים, גדלים מעורבים וקבצים גדולים; cold/warm, כמה טאבים, אינדוקס והדפסה בו־זמנית. למדוד זמן לתוכן ראשון ולתמונה חדה בנפרד, queue wait, build/raster, CPU, peak/steady RSS, heap/native/image bytes, cancellations/rendered pixels והיקף רשת. להשוות על release/profile תואם ובאותם מכשירים, עם חימום, חזרות ופיזור.

**הרישום המעודכן שומר 39 משימות מקוריות שהמימוש שלהן קיים, ארבע משימות מקוריות חלקיות ועשר משימות המשך ממוקדות.** זו תוכנית לסגירת פערים עם תנאי קבלה, לא הבטחת ״שלמות״ ולא אחוז האצה שהוסק מספירת checkboxes. פרסום התוצאות והמדידות חשוב באותה מידה כמו סיום הקוד.

<details>
<summary>ארכיון התקדמות: הפתיח ופרטי M01/M02 הקודמים, שנשמרו לפני עדכון גוף ה־issue</summary>

**הטקסט הבא היסטורי ונשמר לצורך עקיבות.** תאריכי המדידות והגרסאות שבו שייכים לסבבים הקודמים. ביטויים כמו ״טרם מוזג״ ו״טרם אומץ״ אינם הסטטוס העדכני; הטבלאות בתחילת תגובה זו וגוף ה־issue המעודכן הם הקובעים.

**הושלם המימוש — 24 בנובמבר 2026, סבב upstream נוסף של @yom-chadash:** הסוכן הראשי ושלושה סוכנים השלימו, לאחר סימון מוקדם למניעת כפילות, עוד שישה PRים: **R10** — [pdfrx#875](https://github.com/espresso3389/pdfrx/pull/875), **E10** — [pdfrx#878](https://github.com/espresso3389/pdfrx/pull/878), **E12** — [pdfrx#876](https://github.com/espresso3389/pdfrx/pull/876), **Q01** — [pdfrx#874](https://github.com/espresso3389/pdfrx/pull/874), **חלק החבילה של S02** — [pdfrx#879](https://github.com/espresso3389/pdfrx/pull/879), ו־**חלק ה־scheduler של M01** — [pdfrx#880](https://github.com/espresso3389/pdfrx/pull/880). יחד עם ארבעת ה־PRים מהסבב הראשון יש **10 PRים פתוחים ומוכנים לסקירה; אין Draft וטרם מוזגו. כל 158 עבודות ה־CI על ראשי הענפים הסופיים עברו.** בדיקת שילוב מקומית של כל עשרת השינויים עברה **1,479 הרצות בדיקה**, עם ניתוח נקי בארבע החבילות; בדיקות Apple והדפדפן אומתו בנפרד ב־CI של ה־PRים. **כעת 39/43 משימות הושלמו, ונותרו 4 פתוחות/חלקיות: M01, M02, Q02, S02.** חלקי המימוש ב־pdfrx מתוך שמונה המשימות שנותרו הושלמו; היתרה היא קורפוס/מדידות מכשירים, אימוץ או backport תואם באוצריא, שילוב דיווחי הפונטים ו־QA של האפליקציה. M01 ו־S02 נשארים לא מסומנים עד השלמת החלקים האלה. [דוח הסיום המלא: PRים, CI, מדידות ובדיקת שילוב](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7132906099).

**הושלם המימוש — 24 בנובמבר 2026, סבב upstream של @yom-chadash:** הסוכן הראשי ושלושה סוכנים השלימו ארבע משימות נפרדות, לאחר סימון מוקדם למניעת כפילות: **R01** ([pdfrx#870](https://github.com/espresso3389/pdfrx/pull/870)), **E03** ([pdfrx#873](https://github.com/espresso3389/pdfrx/pull/873)), **E09** ([pdfrx#872](https://github.com/espresso3389/pdfrx/pull/872)) ו־**S15** ([pdfrx#871](https://github.com/espresso3389/pdfrx/pull/871)). **ארבעת ה־PRים פתוחים ומוכנים לסקירה; טרם מוזגו.** בדיקת שילוב עברה **767 בדיקות: 488 מנוע/native, 188 Node ו־91 Flutter**, ו־analyze בשתי החבילות עבר. ארבעת השינויים משתלבים אוטומטית ללא התנגשויות. הסימון `[x]` מתייחס להשלמת המימוש והבדיקות, לפי המוסכמה כאן; אימוץ באוצריא ומכשירים במעקב M02/Q02. **בסיום הסבב הראשון: 35/43 הושלמו ונותרו 8 פתוחים/חלקיים. בסבב הנוסף הושלמו גם R10, E10, E12 ו־Q01 וחלקי החבילה של M01/S02; כעת 39/43 הושלמו ונותרו 4: M01, M02, Q02, S02.**

**עדכון 24 בנובמבר 2026 — צד אוצריא:** **38 מתוך 40 PRים מהסבב הקודם מוזגו; #5800/#5865 נסגרו ללא מיזוג.** [ממצאים, ריצות, החלטות ויתרה](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7124651994). [ניקוי #5944](https://github.com/Otzaria/otzaria/pull/5944) ו־[שיפורים #5945](https://github.com/Otzaria/otzaria/pull/5945) מוכנים לסקירה, עם `run-ci` וכל ה־CI הרלוונטי עבר. **בתחילת הסבב: 31/43 מסומנים ו־12 פתוחים/חלקיים; לאחר הסבב החדש: 35/43 ו־8 בהתאמה** — S02 נפתח מחדש בעקבות דחיית המימוש האפליקטיבי; upstream הושלם. Flutter **3.47.7**, pdfrx **2.13.1**, engine **0.9.3** נעולים.

**סבבי upstream מ־19–20 בנובמבר — סטטוס שאומת מחדש:** כל 12 ה־PRים **#851–#858 ו־#860–#863 מוזגו**. מדידות, בדיקות ותיאום מפורטים ב־[סבב S09/S03/E06/R02](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7018077189), [סבב R03/R08/R09/E11](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7019493860) ו־[סבב S14/E01/E08/E11](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7036049036). מיזוג ב־pdfrx אינו מעיד שהגרסה הנעולה באוצריא כבר כוללת את השינוי; אימוץ ובדיקות נשארים במעקב M02/Q02.

**משמעות הסימון:** משימה מסומנת `[x]` / **בוצע** כאשר המימוש והבדיקות שלה הושלמו, גם אם ה־PR עדיין לא התקבל או מוזג. סטטוס ה־PR מופיע בנפרד ליד המשימה. אימוץ באוצריא ובדיקות האפליקציה ממשיכים במעקב M02/Q02. סימון **בעבודה** שמור למשימות שהמימוש שלהן עדיין לא הושלם.

**הושלם המימוש — סבב ארבעה PRים, 19 בנובמבר 2026, @yom-chadash:** **R04** ([pdfrx#846](https://github.com/espresso3389/pdfrx/pull/846)), **S01** ([pdfrx#849](https://github.com/espresso3389/pdfrx/pull/849)), **S08** ([pdfrx#847](https://github.com/espresso3389/pdfrx/pull/847)) ו־**S17** ([pdfrx#848](https://github.com/espresso3389/pdfrx/pull/848)) מומשו ונבדקו על בסיס upstream `e8f427e`. **ארבעת ה־PRים מוזגו ל־upstream: #848 בנפרד, ו־#846/#847/#849 במסגרת [#850](https://github.com/espresso3389/pdfrx/pull/850); המימוש והמיזוג הושלמו.** הסוכן הראשי ושלושה סוכנים טיפלו במשימה נפרדת כל אחד, לאחר סימון מוקדם כאן. בדיקת שילוב של ארבעתם עברה **466 בדיקות: 297 מנוע/native, 115 Flutter ו־54 Node**. [חלוקת העבודה, ראיות לפני/אחרי, בדיקות ומגבלות](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7017329329). המימוש והמיזוג ב־pdfrx הושלמו; אימוץ באוצריא ו־M02/Q02 עדיין נדרשים.

**עדכון 19 בנובמבר 2026 — סבב שני:** נוספו 17 משימות לאחר סריקה נוספת של שלושה סוכנים והסוקר הראשי; כעת יש 43 משימות מעקב. [הסקירה השנייה, ראיות, תנאי קבלה וקוד שחזור](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7007904416). הרשימה החדשה מופיעה בסוף גוף ה־Issue.

**עדכון יישום — 19 בנובמבר 2026:** סומנו כהושלמו ארבע משימות המימוש ב־pdfrx: **S10** ([#832](https://github.com/espresso3389/pdfrx/pull/832), מוזג), **S07** ([#833](https://github.com/espresso3389/pdfrx/pull/833), מוזג), **E02** ([#834](https://github.com/espresso3389/pdfrx/pull/834), מוזג), **R07** ([#835](https://github.com/espresso3389/pdfrx/pull/835), מוזג). ארבעת ה־PRים מוזגו. משימות המימוש בוצעו; אימוץ באוצריא ומטריצת M02/Q02 נותרו פתוחים.

**עדכון יישום נוסף — 19 בנובמבר 2026:** מומשו ונבדקו ארבע משימות נוספות: **S04** ([pdfrx#836](https://github.com/espresso3389/pdfrx/pull/836)), **E05** ([pdfrx#837](https://github.com/espresso3389/pdfrx/pull/837)), **S02** ([pdfrx#838](https://github.com/espresso3389/pdfrx/pull/838)), **E04** ([pdfrx#839](https://github.com/espresso3389/pdfrx/pull/839)). **ארבעת ה־PRים מוזגו; המשימות בוצעו ואין להתחיל עבורן מימוש כפול.** כל אחד כולל בדיקות רגרסיה, מדידת לפני/אחרי והוראות שחזור. בדיקה מקומית של ארבעת השינויים יחד עברה: 225 בדיקות מנוע/native ו־16 בדיקות Flutter. המימוש ב־pdfrx והמיזוג upstream הושלמו; אימוץ באוצריא ומטריצת M02/Q02 עדיין נדרשים.

**הושלם המימוש — סבב ארבעה PRים, 19 בנובמבר 2026, @yom-chadash:** **S06** ([pdfrx#840](https://github.com/espresso3389/pdfrx/pull/840)), **S05** ([pdfrx#841](https://github.com/espresso3389/pdfrx/pull/841)), **R06** ([pdfrx#842](https://github.com/espresso3389/pdfrx/pull/842)) ו־**S13** ([pdfrx#843](https://github.com/espresso3389/pdfrx/pull/843)) מומשו ונבדקו. **כל ארבעת ה־PRים מוזגו; המשימות בוצעו ואין להתחיל עבורן מימוש כפול.** המשימות סומנו כאן לפני תחילת העבודה. [חלוקת העבודה, מדידות לפני/אחרי ודוח סיום](https://github.com/Otzaria/otzaria/issues/5538#issuecomment-7010823071). בדיקת שילוב מקומית של כל ארבעת השינויים עברה **244 בדיקות: 136 מנוע/native, 82 Flutter ו־26 Node/Web**. המימוש ב־pdfrx והמיזוג upstream הושלמו; אימוץ באוצריא ובדיקות M02/Q02 עדיין נדרשים.


### M01 — baseline של אוצריא ושל החבילה

- [ ] **להרחיב את כלי המדידה ולשמור תוצאות השוואתיות.** כלי המדידה והפלטפורמות מוזגו; תוצאות #5871/#5872/#5873 נשמרו ומראות מגמה מעורבת. #5944 מסיר את הניסוי הקבוע והרצות כפולות. קורפוס אמיתי, חזרות מבוקרות ומטריצת מכשירים עדיין פתוחים; פירוט ברישום 24 בנובמבר בראש ה־issue. **חלק החבילה/scheduler מומש ונמדד בסבב הנוסף מ־24 בנובמבר:** [pdfrx#880](https://github.com/espresso3389/pdfrx/pull/880), פתוח ומוכן לסקירה; 449 בדיקות מנוע ו־41 בדיקות worker עברו מקומית; בדיקות worker עברו גם ב־Linux, Windows ו־macOS, וכל 15 עבודות ה־CI על הראש הסופי עברו. בתור מדידה של 10,000 עבודות רגילות, 50,005,000 בדיקות ביטול מיותרות ירדו לאפס; נשמרו סדר, תעדוף וביטול העבודות התומכות בכך. קורפוס ומטריצת מכשירים עדיין פתוחים.

כבר קיימים [benchmark לפתיחה/עמודים/קישורים](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/tool/pdf_open_benchmark.dart#L31-L70), [probe של אוצריא](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/tool/perf_probe/pdf_real_file_open_probe.dart#L81-L115) ו־[מדידת פעילות בזמן מנוחה](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/integration_test/pdf_bookview_idle_probe_test.dart#L98-L115). להוסיף זמן לתוכן ראשון **בנפרד** מזמן לתמונה חדה; frame build/raster, CPU time, peak/steady RSS, Dart heap/native allocations, אומדן image/GPU, queue latency, rendered/cancelled pixels, hits/misses/evictions ובקשות/בתים ברשת.

**מדידת scheduler native — P2:** [בחירת עבודה](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx_engine/lib/src/native/worker.dart#L398-L414) מתחילה בסריקת התורים כדי למצוא ביטול. ניקוז N עבודות רגילות שכבר ממתינות עשוי לצבור N+(N−1)+…+1 בדיקות. למדוד queue depth/age, scan count ו־scheduler CPU; אם העלות משמעותית, להוסיף fast path או מעקב canceled/ready בלי לפגוע ב־dependency/resource rules ובמניעת starvation. זו תכונה אלגוריתמית, לא מדידה של עומק התור באוצריא.

**קבלה:** corpus עם hashes וגרסאות, פקודות לשחזור, build מסוג profile/release, מכשירים ותנאים זהים, cold/warm נפרדים, חימום וחזרות; median/p95/p99 ופיזור. המטריצה מפורטת בסוף. לקבוע ספי רגרסיה אחרי מדידת הרעש. אין להמיר בדיקות debug או counters לאומדן האצה של release.


### M02 — להשלים את #5018, כולל migration שמסיר עבודה מיותרת

- [ ] **לבחון אימוץ תואם או backport צר, ללא שדרוג SDK.** #5805 (metadata) ו־#5808 (העתקה ארוכה) מוזגו. #5800 נסגר ללא מיזוג בעקבות מדידות ניווט מעורבות; #5945 מציע רק שימוש במידות שכבר נקראו בבנייה חדשה. מימושי החבילה הושלמו ב־PRים המפורטים בראש ה־issue, לרבות [דיווח גופנים ב־pdfrx#879](https://github.com/espresso3389/pdfrx/pull/879); עשרת ה־PRים החדשים טרם מוזגו. **נותר כאן אימוץ או backport תואם באוצריא, עדכון התלות/lockfile בפועל ואימות ההתנהגות**, תוך שמירת ה־SDK הנעול. שילוב מדיניות הפונטים באפליקציה נשאר ב־S02.

שלושה שיפורים קיימים upstream שאוצריא עדיין יכולה להרוויח מהם:

1. **תצוגת ספר:** ה־fork קורא ל־layoutPages גם כשהפריסה נקייה. BookViewLayoutMemo חוסך יצירת geometry מחדש, אך עדיין סורק את כל מידות העמודים; אחריו PageLayoutIndex.matches משווה את כל המלבנים. אלה שתי סריקות O(N) בעדכוני מציג. ב־3.x יש fast path כשהפריסה לא השתנתה. מקורות: [guard ב־fork](https://github.com/Otzaria/pdfrx/blob/f8f29ee20d8cd895122fccba35439f888a9135e8/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L1441-L1456), [callback באוצריא](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/lib/pdf_book/view/pdf_book_screen.dart#L1295-L1302), [סריקת המידות](https://github.com/Otzaria/otzaria/blob/5f36632113ff87425de525b009f7b1125d75fb2c/lib/pdf_book/utils/pdf_book_layout.dart#L98-L130), [סריקת המלבנים](https://github.com/Otzaria/pdfrx/blob/f8f29ee20d8cd895122fccba35439f888a9135e8/packages/pdfrx/lib/src/widgets/internals/page_layout_index.dart#L14-L20), [fast path ב־3.x](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_viewer.dart#L2041-L2069).
2. **חיפוש מתחיל באמצע הספר וממשיך מתחילתו:** ב־fork הוספת תוצאות לפני תוצאות קיימות מעתיקה buffer שלם שוב ושוב; בנתוני matches צפופים זה יכול לצבור עבודה ריבועית. upstream החליף זאת בעץ persistent של batches לפי עמוד. מקורות: [ההעתקה הישנה](https://github.com/Otzaria/pdfrx/blob/f8f29ee20d8cd895122fccba35439f888a9135e8/packages/pdfrx/lib/src/widgets/pdf_text_searcher.dart#L367-L381), [המבנה החדש](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_text_searcher.dart#L554-L578).
3. **תקציב תמונות:** reservableBytes סרק entries וה־eviction בנה רשימת מועמדים גם כשלא צריך לפנות; upstream מתחזק counters ו־early return. מקורות: [fork](https://github.com/Otzaria/pdfrx/blob/f8f29ee20d8cd895122fccba35439f888a9135e8/packages/pdfrx/lib/src/widgets/pdf_image_cache_budget.dart#L72-L99), [upstream](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/packages/pdfrx/lib/src/widgets/pdf_image_cache_budget.dart#L74-L105).

**קבלה:** לא לבחור מספרי placeholder; lockfile חדש שנוצר ב־pub get אמיתי ו־enforce-lockfile עובר; להתאים layoutPages/margin ל־layoutStrategy לפי [מדריך המעבר](https://github.com/espresso3389/pdfrx/blob/7bc7928882e4f445e21af9860d42f88e68816102/doc/Migrating-to-pdfrx-3.0.md); לבדוק SDK וה־Flutter engine המותאם של Windows. להשוות counters של layout בספרי 100/1,000/10,000 עמודים ולוודא שאין סריקה מלאה ב־pan/zoom ללא שינוי geometry. לשמר RTL, כריכה, גדלים מעורבים, עיגון, zoom ו־selection. לתאם גם עם #5521 ו־#5396 ככל שהם עדיין נוגעים לאותו מסך בזמן המימוש.


</details>

