# #6029 [דיווח מהתוכנה] חלוקת סוג הקשרים
filed: 2026-11-25 by app/otzaria-bot | labels: from-app,suggestion,platform:windows | assigned: yom-chadash | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

נראה, שהראוי הוא לחלק בין סוג הקשרים - ובפרט במפרשים הנסמכים על ספר אחר ומרחיבים דבריו.
וראוי לחלק לג' חלקים:
1. הספר שעליו המחבר (כגון: הקטע בטור שאותו מבסביר כעת הבית יוסף).
2. המובאות והמקורות שהוא מביא בדבריו (וכגון: הגמרות והראשונים שמביא הבית יוסף)
3. אותם המקומות שמביאים מדברי הספר הנוכחי (ובכגון דא: אותם המביאים את דברי הבית יוסף)
סוג החלוקה יכול להיות בקו עבה יותר ואפילו ללא כותרת חדשה. וכדוגמת החלוקה של הראשונים מהאחרנים - בתפריט בחירת הפרשנים שבלחצן הימני בתוכנת בר אילן.

| פרט | ערך |
|---|---|
| סוג | הצעה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26200) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/c35570b7-07eb-42af-ad4f-4b5cfaa6c055)

<!-- app-report: c35570b7-07eb-42af-ad4f-4b5cfaa6c055 -->
<!-- app-labels: from-app, suggestion, platform:windows -->

## Comments
**palmoni5** 2026-11-25T15:11:
@Y-PLONI 
מה אתה אומר?

**Y-PLONI** 2026-11-25T18:56:
1 = מפרשים.
2 = לינקר.
3 = קישורים.

מה הבעיה? זה כבר כך, כיום!

**mmichaelush** 2026-11-26T08:49:
> 1 = מפרשים. 2 = לינקר. 3 = קישורים.
> 
> מה הבעיה? זה כבר כך, כיום!

תראה בתמונה השניה שהוא העלה מבר אילן כנראה הוא התכוון שיופיע פס בין הסוגים אבל תכלס אצלינו מופיע רק המפרשים בתפריט מקש ימני ולא הקישורים כך שאם הבנתי נכון את כוונתו אז זה לא רלונטי

**yom-chadash** 2026-11-28T16:53:
### אבחון מתוקן — קבוצות בתפריט לפי הקשרים שנמצאו בפועל

נבדקו צילומי המסך, [מסד הספרייה v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443), ה-CSV והטקסט מן [הייצוא המדויק](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1), שתי רשומות ה-LINKER המקוריות, הגנרטור וצרכן הקישורים ב-`dev@48c441b`. [נתוני הבנייה](https://github.com/Otzaria/SeforimLibrary/releases/download/v41-20261126162443/build_provenance.json) מזהים את המקורות המדויקים; ארכיוני המקור אומתו מול SHA-256.

#### הדוגמה מהצילום קיימת בנתונים

הפסקה שבה מופיעה קבוצת היעדים מהצילום היא **בית יוסף, אורח חיים ח:ו:א**, הפותחת ״ומכסה ראשו שלא יהא בגילוי הראש״: `bookId=3900`, `lineIndex=158` מאפס, `line.id=10712548`. הכותרת ח:ה הנראית מעליה בצילום שייכת לפסקה הקודמת; הבדיקה נעשתה לפי הטקסט והיעדים, ולא לפי הכותרת בראש אזור הקריאה בלבד.

| יעד בתפריט | הרשומה ב-v41 | מה אפשר להסיק ממנה |
|---|---|---|
| טור או״ח ח:א | `13728088`, שמור טור→בית יוסף כ-`COMMENTARY` | בהצגה מתוך בית יוסף הוא הופך ל-`SOURCE`, ספר הבסיס |
| קידושין כט: | `13738652`, בית יוסף→קידושין, `LINKER` | הפניה מפורשת בתוך הפסקה; העוגן הוא ״בשלהי פ״ק דקידושין (כט:)״ |
| שבת קנו: | `13738653`, בית יוסף→שבת, `LINKER` | הפניה מפורשת נוספת בתוך הפסקה |
| שבת קנו:, קשר נוסף | `13728091`, שמור שבת→בית יוסף כ-`RELATED` | אותה הפסקה בבית יוסף היא המצטטת את שבת; הכיוון השמור לבדו אינו כיוון הציטוט |
| בן איש חי, שנה א, נח ט:א | `13728090`, בית יוסף→בן איש חי, `OTHER` | המקור מספק זיקה, ללא שדה הקובע מי מצטט את מי |

יש גם קישור `COMMENTARY` מבית יוסף לדרכי משה (`13728089`), המיועד לקבוצת המפרשים. חמשת הקשרים האחרים תואמים לקבוצת היעדים הנראית בתפריט שבצילום.

#### מעקב מן המקור אל התפריט

ב-`links/links2.csv` מן הייצוא המדויק, שורות 181594–181597 הן ארבע הרשומות של הפסקה: טור ודרכי משה מסומנים `commentary`; בן איש חי ושבת מגיעים עם סוג ריק. בנתוני ספריא של בית יוסף אין `base_text_titles`. הקישור לשבת עובר דרך כללי הסקת בסיס: ב-`links_by_book.csv` יש 788 קשרים בין בית יוסף לשבת, מעל סף 50 של [הסקת בסיס לחיבור תלוי שאין לו רשימת בסיס](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaLinkDensityChaining.kt#L78-L131). [הסקת סוג לקשר ריק](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaLinksImporter.kt#L1358-L1456) ו[נרמול הכיוון](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaLinksImporter.kt#L563-L615) יכולים אפוא ליצור כיוון בסיס→פירוש; לאחר מכן [הורדת קשר בין קורפוסים לא תואמים ל-RELATED](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaLinksImporter.kt#L1018-L1049) משמרת את הכיוון שכבר נכתב. התוצר המופץ הוא אכן שבת→בית יוסף. **אין לפרש זאת כאילו הגמרא מצטטת את הבית יוסף.**

לעומת זאת, שתי רשומות `artifacts/Sefaria/בית יוסף.jsonl` עבור `line_index=158` מציינות במפורש יעד `Kiddushin 29b` ו-`Shabbat 156b`, עם מיקום הציטוט בטקסט. [יבואן ה-LINKER](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/GenerateLinkerLinks.kt#L367-L405) בודק את hash הטקסט ושומר את השורה המצטטת בצד המקור ואת עוגן הציטוט בצד 0. שני העוגנים נמצאו במסד ובטקסט האמיתי.

בצרכן, [השאילתה ההפוכה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/database_library_provider.dart#L454-L575) הופכת קשר תלוי ל-`SOURCE` ושומרת סוגי הפניה כמו `RELATED`. היא אינה הופכת אותם לסימון ״מצטט״/״מצוטט״. [מודל הקישור שנבנה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/database_library_provider.dart#L811-L842) אינו מקבל שדה עצמאי של כיוון ציטוט. [רשימת התפריט](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/utils/commentators_context_menu.dart#L122-L154) מסננת מפרשים וממיינת לפי דורות; [בניית פריטי התפריט](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/utils/reader_menu_entries.dart#L226-L258) מציגה אותם ברצף, ללא חלוקה לפי התפקיד המבוקש. לכן ההפרדה החזותית המבוקשת אינה כבר קיימת בתפריט הזה.

#### בדיקת הצד ההפוך

אותם שני קשרי LINKER נבדקו גם מתוך קידושין (`bookId=121`, אינדקס900) ומתוך שבת (`bookId=104`, אינדקס4063). בשאילתה ההפוכה הרגילה של תפריט הפסקה שניהם אינם מוחזרים: [`inverseQueryTypes`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/models/link_types.dart#L81-L110) אינו כולל LINKER. במסד יש לשניהם עוגן רק ב־`side=0`, שורת בית יוסף המצטטת.

עם זאת, [מסלול הקישורים הנכנסים של ה־SDK](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/database_library_provider.dart#L603-L698) יכול להחזיר אותו סוג LINKER מהצד השני, בלי לבחור עמודות עוגן. מודל `Link` אינו משמר שדה נפרד של כיוון הציטוט. לכן התנאי לקבוצת ההפניות בטקסט יהיה **`connectionType == LINKER` וגם עוגן מקומי: `anchorStart != null` או `anchorSpans.isNotEmpty`**. `linkedAnchorStart` לבדו מתאר עוגן בצד המקושר ואינו מוכיח שהשורה הפתוחה היא המצטטת. LINKER בלי עוגן מקומי יישאר בקישורים נוספים; אין להניח שמסלול SDK מתנהג כמו שאילתת תפריט הפסקה.

#### השינוי הקטן שניתן לבצע

לבנות קבוצות לפני רינדור התפריט: **ספר הבסיס (`SOURCE`)**, **הפניות מזוהות בטקסט (`LINKER` עם עוגן מקומי)**, ו**קישורים נוספים**. להשתמש במפריד רק בין קבוצות שאינן ריקות, ולשמר בתוך כל קבוצה את סדר התצוגה ואת התנהגות הפתיחה. ההבחנה השנייה כבר נתמכת ברשומות ובעוגנים קיימים, ואינה דורשת הסקת ציטוטים מחדש.

אם רוצים לקרוא לקבוצה השלישית דווקא **״ספרים המביאים את דברי הספר״**, נדרשת ראיית כיוון נוספת לכל קשר. אין לסווג לשם אוטומטית `OTHER` או `RELATED`: הדוגמה של שבת מוכיחה זאת, וגם הטקסט המקושר בבן איש חי אינו מציין בפסקה הזאת ציטוט מפורש בשם בית יוסף. אין בכך שלילה של תלות עקיפה, אלא היעדר הוכחה לסיווג המסוים. פיתוח מערכת רחבה להסקת כל כיווני הציטוט חורג מהשיפור הקטן שנבדק כאן.

**רגרסיה לאחר שינוי:** הפסקה המדויקת לעיל; ספר ללא בסיס; קבוצה ריקה; שני הקשרים הנפרדים לשבת; קשר שסומן מוסתר בצד אחד; אותו LINKER מתוך השורה המצטטת ומתוך יעדו, לרבות מסלול SDK ללא עוגן מקומי; מיון בתוך קבוצות; תפעול מקלדת ו-RTL. אין לשנות את סוגי הקשר או את מסכות ההסתרה רק כדי להוסיף מפרידים.

**רמת הוכחה ומגבלות:** גבוהה למבנה הנתונים ולמקום החסר בקוד התפריט. הושוו המקור המדויק, רשומות SQLite והעוגנים, ונקרא מסלול הצרכן; לא הורץ תפריט Flutter מלא ולא הוכחה חלוקת ציטוטים מלאה לכל הספרייה.

<!-- otzaria-issue-audit:2026-11-28:6029 -->

