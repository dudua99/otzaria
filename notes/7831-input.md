# #7831 [דיווח מהתוכנה] לאחר עדכון ספריה לא מופיע לי הספר

- Labels: bug, from-app, platform:windows, area:reader, area:library
- Assignees: none
- Milestone: 0.9.99
- Created: 2026-12-19T22:16:47Z · State: OPEN
- Triage input prepared 2026-12-20 from upstream/dev ba5afee600. Verify everything yourself.

## Issue text (description part, verbatim)

### תיאור

ניתן לראות בתמונה שספר חידושי הר"י מיגאש לא נפתח
עדכנתי מגרסה 43 ל44 דרך עדכוני אוצריא

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26300) (x64) |
| מקור | ידני |

### צילומי מסך

(screenshot attached in the issue — not viewed)

## Automated triage block in the issue body (verbatim)

**מה תואר:** אחרי עדכון הספרייה מגרסה 43 ל-44 הספר "חדושי הר"י מיגאש על שבועות" נפתח כלשונית ריקה: הכותרת מוצגת והגוף לבן (צילום המסך).

**מה נמצא:**
- `diagnostics.json`: הספרייה בגרסה 44, עודכנה 2026-12-19 22:11. `recentBookOpens` מראה שהספר (id 2463) נרשם `outcome: loaded`, פעם אחת תוך 1099ms ופעם נוספת תוך 100ms. הקורא שדווח על הלשונית הפעילה: `state: loaded`, `lines: 0`, `partiallyLoaded: true`. כלומר הפתיחה לא נכשלה בגלוי, אבל לא הוחזרו שורות.
- ספר אחר באותה הפעלה ("משנה תורה, הלכות טוען ונטען", id 365) נטען רגיל. אין שגיאות רלוונטיות ב-`records.txt`, וקובץ `errors.txt` לא הגיע.
- לא נמצא issue או PR על ספר שנפתח ריק אחרי עדכון ספרייה בגרסה 44. ב-#2803 הספר הזה הופיע רק בהקשר של חיפוש באיתור (תוקן).
- בעבר ב-#3025 ספר ריק נבע ממסד פגום (SQLite 11/26), ותוקן ב-#3148 עם הצעת הורדה מחדש. כאן ספרים אחרים נטענים, ולכן זה פחות סביר.

**השערות, לא הוכחו:**
1. נתוני הספרייה בגרסה 44: הספר חסר שורות או שהמזהה שלו (2463) מצביע על תוכן ריק או חסר.
2. נפח הספר נקרא בצורה שגויה אחרי מיגרציית העדכון.
3. מסד פגום חלקית.

הדיווח ברור מספיק כדי להתחיל לבדוק. כדאי לבדוק ב-`seforim.db` של גרסה 44 את שורות הספר 2463 (`line`/תוכן/TOC), ולבדוק אם הכשל חל גם על ספרים נוספים, בעיקר ביחד עם חידושי הר"י מיגאש על בבא בתרא ובבא מציעא.

הקוד הרלוונטי: `lib/data/data_providers/database_library_provider.dart` ו-`lib/text_book/bloc/text_book_bloc.dart`. הבדיקה לא הגיעה לקריאת הקוד שלהם לעומק.

---
<sub>בדיקה אוטומטית · דורש בדיקה · ודאות בינונית</sub>

## Comments

None.

## App report (sanitized summary)
- App 0.9.98+99803, Windows 11 Home build 26300 x64, 7.8 GB RAM (only ~0.7 GB available at report time).
- Library v44. Updated in-app from 43 on 2026-12-19 ~22:11 UTC.
- `recentBookOpens`: "חדושי הר\"י מיגאש על שבועות" (id 2463, official source) was opened at 22:11:53Z (1,099 ms) and again at 22:13:57Z (100 ms). Both times `outcome: loaded`. Another book (id 365, משנה תורה הלכות טוען ונטען) opened normally in between.
- Active reader at report time: `state: loaded`, `lines: 0`, `maxLineChars: 0`, `partiallyLoaded: true`. The book "loads" with zero lines, so a blank page is shown with no error.
- errors.txt: no error for this book. Unrelated entries: slow smart search, attached-library offer 404, and the `plugin_correction_paragraph.dart:217` null-check error.

## Classification: LIBRARY (to verify against seforim.db v44)
The most likely cause is data: in library v44 the row for book 2463 exists but has no lines, or the 43→44 delta left it without lines. Other books open fine in the same session, which makes a generally corrupt database (cf. #3025/#3148) unlikely. This can't be decided from app code or the report alone. Someone with library v44 must check `seforim.db` (lines, TOC and links for book id 2463; also the sibling ר"י מיגאש books, e.g. on Bava Batra and Bava Metzia).
- If the v44 release DB has lines for 2463 but the in-app updated DB doesn't, it becomes an app bug in the library delta update (`lib/library_update/`, package `seforim_library_updater`), and a worker should reproduce it with the 43→44 delta.
- If the release DB itself is empty for 2463, it is a library-data issue for the library maintainers (Otzaria/SeforimLibrary pipeline).
- Possible app-side improvement, needing a decision first: a text book that loads with 0 lines shows a blank page with `outcome: loaded` instead of an error or offer.

No duplicate found; #2803 only mentioned this book in a search context. Not assigned; no PR.

## Coordinator check (20.12)
- Release-level v44 seforim.db (db_version 44): book 2463 = 'חידושי הר"י מיגאש על שבועות', source Sefaria, **660 lines**.
- v41 seforim.db: book 2463 = 'חדושי הר"י מיגאש על שבועות' (title spelled חדושי), Sefaria, 660 lines.
- So the full v44 DB has the lines; the reporter's DB after the IN-APP delta update 43→44 has 0. Suspect the delta path: the title changed (חדושי→חידושי) — check whether a renamed book is applied as delete+insert of the book row with its lines dropped (or lines deleted by bookId after re-insert). Decide app bug vs. delta-package bug from the code + the published 43→44 delta (if downloadable). If the delta package itself is wrong → NOT READY with evidence (library repo, not ours).
