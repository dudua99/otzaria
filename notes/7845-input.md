# #7845 [דיווח מהתוכנה] החיפוש החכם הישן לא נמחק

- Labels: bug, search, from-app, platform:windows, area:install
- Assignees: none
- Milestone: 0.9.99
- Created: 2026-12-20T09:31:05Z · State: OPEN
- Triage input prepared 2026-12-20 from upstream/dev ba5afee600. Verify everything yourself.

## Issue text (description part, verbatim)

### תיאור

אני לא יודע אם הבעיה בתוכנה או בכלי העדכון אופליין.
עדכנתי דרך תוכנת החיפוש את החיפוש החכם מגירסא 43 ל44, ונשאר לי החיפוש החכם הישן, במקביל לחיפוש החכם החדש, דבר שתופס הרבה שטח בדיסק.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

### צילומי מסך

(screenshot attached in the issue — not viewed)

## Automated triage block in the issue body (verbatim)

**מה תואר (0.9.98+99803, Windows):** אחרי עדכון נתוני החיפוש החכם מגרסת ספרייה 43 ל-44 דרך תוכנת העדכון אופליין, נשארו על הדיסק גם הנתונים הישנים וגם החדשים, ויש כפל שטח. המדווח לא יודע אם התקלה באפליקציה או בכלי האופליין. אין צילום ואין שגיאות.

**מה נבדק:**
- לא נמצא issue או PR קודם על שאריות נתוני חיפוש חכם ישנים אחרי עדכון. הקרובים הם #5135 (חיפוש חכם לא מתעדכן באופליין, נסגר בהפניה לעדכון תוכנת העדכונים) ו-#7774 (מחיקת lexical, נסגר NOT_PLANNED). אף אחד מהם לא עוסק בנושא הזה, ולכן אין כפילות ואין החלטת צוות.
- ב-dev, `lib/semantic_search/repository/semantic_staged_import.dart` מקבל קבצים שהכלי האופליין הכין בתיקיית `semantic-import` (`_adopt`, `stagedFile`). `semantic_search_repository.dart` מנקה הורדות זרות ב-`_removeForeignDownloads`, ו-`semantic_mirror_update.dart` מנקה את תיקיית ההורדות.
- לא מצאתי קוד שמוחק את ההתקנה או את הוקטורים של הגרסה הקודמת אחרי החלפה לגרסה חדשה, ולא מסלול שמנקה את `semantic-import` מקבצים שלא אומצו. ייתכן שזה הכלי האופליין (מאגר נפרד, לא זמין לי) ולא האפליקציה.
- לא ידוע איזו תיקייה נשארה, ולכן אי אפשר לקבוע אם זו שארית שהאפליקציה אחראית לה.

**מה לעשות:** מפתח צריך לברר איזו תיקייה נשארה כפולה: `semantic-import`, תיקיית ההורדות או תיקיית הוקטורים הישנה. משם אפשר להחליט אם התיקון באפליקציה (ניקוי נתונים ישנים אחרי התקנה מוצלחת) או בכלי האופליין. הדוח לא כולל מידע על גדלי התיקיות. הדיווח מובן מספיק כדי להתחיל, לכן אין שאלות למדווח. מי שיטפל יכול לפנות אליו בעצמו.

---
<sub>בדיקה אוטומטית · דורש בדיקה · ודאות בינונית</sub>

## Comments

None.

## App report (sanitized summary)
- App 0.9.98+99803, Windows 11 Pro build 26300 x64, per-machine install, offline mode.
- Library v44 (last updated 2026-12-19 21:53Z), DB 5.07 GB, ~108 GB free.
- Search engine build 7.6.1 with the `semantic` / `semantic-onnx` features. Earlier smart searches ran in `semanticOnly` mode.
- The report has no folder or size information about the smart-search data.
- errors.txt: unrelated (app hang while reading a PDF, slow smart search, PDF load timeout).
- Has an image (screenshot not viewed here); it may show which folders remained.

## Classification: NEEDS-REPORTER
The report says the old smart-search (semantic) data remained next to the new one after updating 43→44 with the offline update tool. It doesn't say which folder doubled, and the reporter isn't sure whether the cause is the app or the separate offline tool. On dev (`lib/semantic_search/models/semantic_paths.dart`), the semantic data lives under `<root>/vectors`, downloads under `<root>/vectors-download`, and offline-tool staged files under `<root>/semantic-import`.
- `SemanticStagedImport._adopt` moves (renames) a matching staged file into place, falling back to copy+delete. Only the manifest is meant to stay.
- `_removeForeignDownloads` cleans the download directory.

So nothing obvious in the app keeps a second full copy, and without knowing the exact leftover folder (or its size) a worker can't tell an app cleanup gap from offline-tool behaviour. The screenshot might answer this; it needs a human who can view it, or a question to the reporter: which folder and what size remained.

No duplicate: #5135 and #7774 are different, and #7686 is about search modes. Not assigned; no PR.
