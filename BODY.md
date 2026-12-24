## הסרת שלושה אינדקסים כפולים של tocText/tocEntry (‎-55MB בדיסק)

ב-seforim.db יש שלושה אינדקסים שאף שאילתה לא צריכה, כי אינדקס אחר עם אותו מפתח כבר קיים:

| אינדקס | גודל ב-v44 | למה הוא מיותר |
|---|---|---|
| `idx_toc_text ON tocText(text)` | 17.7MB | זהה בדיוק ל-`sqlite_autoindex_tocText_1` שנוצר מ-`text TEXT NOT NULL UNIQUE` |
| `idx_toctext_text_length ON tocText(text, length(text))` | 18.2MB | אותו מפתח ועוד `length(text)`, שאף שאילתה (באפליקציה, ב-SeforimLibrary, בזית) לא משתמשת בו |
| `idx_toc_text_id ON tocEntry(textId)` | 19.4MB | קידומת של `idx_tocentry_text_level (textId, level)`; המתכנן לא בחר בו אף פעם גם כשהוא קיים |

השינוי: שלוש שורות `CREATE INDEX` יוצאות מ-Database.sq, והשמות נוספים ל-`RetiredIndexesTest` — בדיוק כמו ב-idx_link_type, idx_line_heref ו-idx_link_source_line. הפאצ' השבועי הבא מוחק אותם אצל המשתמשים ב-`DROP INDEX IF EXISTS` (נמדד: 171ms על v44 המלא).

### מספרים (v44-20261218123905 המלא, `seforim-schema7.db.zst`)
| | לפני | אחרי |
|---|---|---|
| seforim.db בדיסק (אחרי VACUUM, כמו בבנייה) | 4,441,571,328 | 4,386,324,480 (‎-55.2MB, ‎-1.2%) |
| ההורדה (`zstd -19`, כמו בשחרור) | 2,168,657,753 | 2,155,033,644 (‎-13.6MB) |

אצל משתמש קיים הקובץ לא קטן מיד (אין VACUUM במכשיר): 3,371 הדפים המשתחררים נכנסים לרשימת הדפים הפנויים ומשמשים את הפאצ'ים הבאים במקום להגדיל את הקובץ.

### למה שום דבר אחר לא משתנה
- תוכניות השאילתות זהות לפני ואחרי לכל צורות השאילתה על tocText/tocEntry.textId (מהאפליקציה, מ-TocTextQueries.sq/TocQueries.sq, ומחיקת כותרות יתומות). ההבדל היחיד: סריקת `ORDER BY text` עוברת מ-`idx_toctext_text_length` ל-`sqlite_autoindex_tocText_1` — אותו מפתח, אינדקס מכסה בגודל זהה.
- זמנים (חציון של 7 הרצות, ליבה אחת `taskset -c 0`): סריקת ORDER BY text ‏14.2 → 14.3ms; ‏2,000 חיפושי `text = ?` ‏12.0 → 11.5ms; ‏2,000 חיפושי `tocEntry.textId = ?` ‏24.3 → 22.9ms.
- אף קורא לא מזכיר את שמות האינדקסים (`INDEXED BY`): נבדק ב-Otzaria/otzaria (dev), ב-SeforimLibrary, ב-kdroidFilter/Zayit וב-KleiKodesh. האפליקציה פותחת את seforim.db לקריאה בלבד, כך שה-DDL שלה (שיוצר את השמות האלה ב-user_books.db) לא מחזיר אותם.
- אין שינוי סכמה ואין הורדה מלאה למשתמשים.

## בדיקות
- `RetiredIndexesTest` (שני המקרים): הסכמה לא יוצרת את שלושת האינדקסים, ופאצ' מ-DB שעדיין מכיל אותם מוחק בדיוק אותם. (לא הורץ בענן: בניית Gradle של SeforimLibrary צריכה את תוסף האנדרואיד מ-dl.google.com, שחסום שם; להריץ: `./gradlew :generator-common:jvmTest --tests '*RetiredIndexesTest*'`)
- על v44 המלא: `plans_toc_before.txt` מול `plans_toc_after.txt`, `timing_toc.txt`, וגודל אחרי VACUUM — הפקודות ב-README.md.
<!-- SUITE -->
