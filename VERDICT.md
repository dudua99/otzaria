NOT READY
MAINTAINER DECISION: the Lieberman commentaries are excluded ON PURPOSE — "שאול ליברמן" is in SeforimLibrary's authors_blacklist.txt (e6c7be40, YOSEFTT, 23.4.2026, "עדכון ה blacklist"); include them only if the maintainers decide to remove him from the list.

# lib1366 — otzaria-library#1366 (99 volumes of תוספתא ליברמן commentaries not in seforim.db)

Bases: Otzaria/SeforimLibrary otzaria 81d2a2d4 (22.12); Otzaria/otzaria-library main 90e972a0 (22.12). Worker 99-U8, 23.12.

## Where they are dropped
- The books are Sefaria books (`Sourcefolder: sefaria` in otzaria-library `all_metadata.json`); no text file of them exists in otzaria-library (nothing under `תוספתא` in the tree), the text comes from the Sefaria export.
- In `all_metadata.json` there are **132** commentary volumes, not 99: 4 works × 33 — תוספתא כפשוטה, מסורת התוספתא, שינויי נוסחאות, and also **פירוש קצר** (category `Brief Commentary`). All 132 have `heAuthors: ["שאול ליברמן"]`. The 33 base volumes (`תוספתא <מסכת> (ליברמן)`) have no author — that is why the base text IS in the DB.
- SeforimLibrary `generator/sefariasqlite/src/jvmMain/resources/authors_blacklist.txt` line 43: `שאול ליברמן`. `loadSefariaBlacklists` (SefariaBlacklists.kt:83) reads it; `filterBlacklistedPayloads` (SefariaBlacklists.kt:103) drops every payload whose author match keys (`authorMatchKeys`, SefariaBookPayloadReader.kt:333 — Hebrew name, slug name forms, author lines) hit the list; `SefariaDirectImporter` logs "Skipped N books by blacklist".
- No other book in the metadata has this author (132 = exactly these four works), so the line affects only them.

## Deliberate or mistake
- Added in e6c7be40 (author YOSEFTT, 2026-04-23, message "עדכון ה blacklist"), together with סוזן הנדלמן, אורה ויסקינד־אלפר, נחמן קרוכמל, דניאל רוז. The file is the list of authors the project does not take from Sefaria (it also holds עדין שטיינזלץ, יונתן זקס, the Safrais, הרב קוק…). It is a policy entry by a maintainer, not a parsing error. No reason is written in the commit; the issue thread has no maintainer answer.
- Therefore no patch. If the maintainers decide to include them: the smallest change is deleting line 43 of authors_blacklist.txt (all 132 volumes come back, under `תוספתא/מהדורת ליברמן/מפרשים/<work>/<סדר>`); their links to the base text then come from Sefaria's links like any Sefaria commentary (not built or checked here). If only some works are wanted (e.g. only שינויי נוסחאות), the author list cannot express that — it would need a book-level exception, i.e. a new mechanism; ask first.

## Commands
- `git clone --filter=blob:none --sparse --no-checkout` otzaria-library, sparse `all_metadata.json`; python count of categories/authors (numbers above).
- `git log -S "שאול ליברמן" -- authors_blacklist.txt` in SeforimLibrary → e6c7be40; `git show e6c7be40`.
- NOT done: no DB download/build (the reporter's "not in seforim.db" was not re-checked on the v44 DB; the code path makes it certain for any build since 23.4.2026).

## Files
- `REPLY-1366.md` — short comment for the issue (only if the coordinator wants to post it).
