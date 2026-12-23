# olib23 — issues that belong to OTHER repositories (owner 23.12: work on them even without a milestone)
General: upstreams are public: Otzaria/otzaria-library (branch main), Otzaria/SeforimLibrary (branch otzaria), Otzaria/flutter_inappwebview. Your session can push only to dudua99/otzaria, so deliver a fix as a PATCH FILE (`git format-patch` output, one commit, Hebrew message in that repo's style, author dudua99) on the result branch prbody/<K>-fix together with VERDICT.md, BODY.md (plain Hebrew PR text: what was wrong, why this is the right place, what changed, what was checked, what was NOT checked) and the upstream base sha. State the exact commands you ran. No PR, no comments, no attribution lines.
otzaria-library is ~4 GB: use a partial clone + sparse checkout (`git clone --filter=blob:none --sparse --no-checkout`), only the paths you need. The library DB: release assets of Otzaria/SeforimLibrary (newest release); read sizes first and keep free disk.
Never invent text, letters or links. When the source does not decide a place, leave it as it is and list it. PRIVATE REPOS rule in LIB_BUILD.md applies (nothing from Otzaria/book-sources or books_db in this public fork, not even an excerpt).
Before you start: look for an open or merged PR in that repository that already does it (git log on the file; `https://github.com/<repo>/pulls`).

## lib2492 — otzaria-library#2492, addressed to us by the maintainer: «דפ» became «דף » in "יד יצחק - ב.txt"
Read notes/in/otzaria-library_2492.md. File: DictaToOtzaria/ערוך/ספרים/אוצריא/תלמוד בבלי/אחרונים/יד יצחק - ב.txt.
1. List EVERY occurrence of «דף » (and with prefixes: ודף, כדף, בדף, הדף, מדף, לדף, שדף) with its context. Decide each one: broken word (דף ליגי → דפליגי, דף שיטא → דפשיטא, דף סח → דפסח, דף סול → דפסול...) or a real page reference. Use the word that results: it must be a real word that appears elsewhere in the library AND fit the sentence; a page reference is followed by a page number in letters (note: «דף סח» may be either; read the context).
2. Compare with the source (Dicta) if it is reachable; say if it was not.
3. Check the sibling file "יד יצחק - א" and the other Dicta books for the same damage with a statistical test (files with zero «דפ» although they are long). Report the list; fix only this book.
4. Same class of damage in this book with other final letters: ך ם ן ץ followed by a space in the middle of a word («מן» excluded). Report counts; fix only what is certain.
Deliver: the patch, a table with every changed place (line, before, after) and a list of places left untouched because of doubt. A line count identical before and after (links are by line!).

## lib8042 — #8042 + otzaria-library#1560: commentaries on שולחן ערוך linked to several סעיפים
Read notes/in/8042.md and notes/in/otzaria-library_1560.md. Example: ט"ז book 3855 line index 7458 is linked also to סעיף כד. #1560: יו"ד סימן סט סעיפים כ, כא are linked to ש"ך ס"ק לא instead of after ס"ק עח.
1. On the newest DB: for each commentary on the four parts of שו"ע that carries סעיף headings (TOC) inside its text, count commentary lines linked to more than one סעיף, and lines linked to a סעיף different from the heading above them. Table per book. Separate legitimate cases (a comment that really covers several סעיפים, headings like "סעיף א-ג", shifted numbering, comments under a סימן heading only).
2. Where do the wrong links come from: Sefaria link export (which file, which category, ranges like 1:20-24?), our importer (range expansion?), or manual link files? Quote the source rows for the two examples.
3. Is the heading of the commentary reliable? Check a random sample of 60 mismatches by reading both texts (דיבור המתחיל against the סעיף). Report the precision for "keep only the link that equals the heading".
4. If the precision is high: a minimal fix at the right point of SeforimLibrary + unit tests + counts before/after (how many links removed, how many lines would remain with NO link — must be 0 new ones). If not: the plan with numbers and the exact doubtful group.
Result prbody/lib8042-fix.

## lib8043 — #8043: missing {לד}-style markers of חוות דעת inside שו"ע
Read notes/in/8043.md (related: #7317 that added the markers, #7850). Find the code/data that creates the markers (search SeforimLibrary and otzaria-library history around 10–20.12 for #7317), reproduce the example (book 7919 line index 1307: "אינה אסורה" against "אינה אסור'").
Count all ס"ק of חוות דעת without a marker in the newest DB and group them by reason (abbreviation with geresh, spelling מלא/חסר, ראשי תיבות, no דיבור המתחיל, really not found). Improve the matcher only in ways that cannot create a wrong marker: abbreviation X' equals a word that starts with X, כתיב מלא/חסר, common ראשי תיבות; order of the ס"ק must stay monotonic inside a סימן. Check a random sample of 60 new markers by reading. Unit tests + counts. Result prbody/lib8043-fix.

## lib1589 — otzaria-library#1589: ספר הזהר כרך ג lacks דף קטז and דף שב in the daf TOC
Read notes/in/otzaria-library_1589.md. Is the text of these pages in the book? Where does the daf TOC come from (Sefaria alt structure / generator)? Compare with the Sefaria schema of Zohar (alt "Daf"), and check the sequence of ALL pages in the three volumes for more gaps, duplicates and wrong order. If only the mark is missing and the place is certain from the source: fix at the right place + test. If the source itself lacks it: say so with evidence. Result prbody/lib1589-fix.

## lib146 — SeforimLibrary#146: no way to remove a wrong author from a Sefaria book
Read notes/in/SeforimLibrary_146.md. Check that it is still needed on the newest DB (five סידורים/מחזורים with «אברהם דיוויס»). Implement the proposal exactly as written there (a row `שם המחבר,-` in sefaria_author_changes.csv means: no author), with validation errors for malformed rows as the file has today, tests, README/doc line if the file is documented. List which books change. Result prbody/lib146-fix.

## iaw74 — flutter_inappwebview#74 (Linux): Hebrew typed in a WebView comes out as Arabic
Read notes/in/flutter_inappwebview_74.md. Root cause is given: getX11Keysym() returns the raw code point instead of 0x01000000 + code point above Latin-1. Use the branch that Otzaria/otzaria pubspec.yaml points to as base (say which). Fix both places (the range and the keyLabel fallback), keep the legacy named keys (function keys, numpad) as they are, unit tests for Hebrew, Latin-1, Cyrillic, euro sign, Backspace. Check with git log whether another open PR touches it (#90 is about WPEBuffer). Result prbody/iaw74-fix (patch file).

## lib8077 — #8077: general search returns nothing from תלמוד בבלי; facts first
Read notes/in/8077.md. Reporter: 0.9.98+99803, library 44, Bavli opens as PDF. Check: (a) the search index/DB released with library 44: are the Bavli books in it (count documents per category), compared with 43; (b) in the app code of 0.9.98.3 and of dev: which path indexes/searches the Bavli when the open format is PDF, when the PDF files were removed (76d7a24c, "support for Bavli PDF ended", #7837, #8002), when the library was updated from 43 to 44 by the updater; (c) can a book of the DB be missing from the index although "indexing finished 2281/2281"?
If there is a real hole: failing test + fix (say in which repository). If not: what exactly to ask the reporter (one short question). Result prbody/lib8077-fix.

## lib2514 — otzaria-library#2514: 1,580 suspected OCR errors in 18 books (CSV by the maintainer)
Read notes/in/otzaria-library_2514.md; the CSV is at https://gist.github.com/Y-PLONI/9b158adcb6ac081d7d981d11c085b17f (raw: gist.githubusercontent.com). START WITH שו"ת ושב הכהן (889 places, נ in place of ל) only.
For each place: the line still contains the written word (the file may have changed since 90e972a0), the corrected word fits the sentence when you read it, and the correction is one letter. Accept / leave / doubtful. Read every accepted place in context (batches of 40), no blind replace: a word that is a quote, a name or an acronym is doubtful. No other changes in the lines; the line count stays.
Deliver one patch per book, a table of all places with the decision, and a random re-check of 60 accepted places by a second reading. Then the next books in the order of the table in the issue if time is left. Result prbody/lib2514-fix.

## plug8016 — #8016: plugins shown as "installed" but missing from the tools list and the settings
Read notes/in/8016.md. The store is itself a plugin (otzaria.plugins_directory 2.16.1); find its public source (Otzaria org). How does it decide "installed" — its own storage, or the host API? Note: on Windows all plugins share one storage origin (file://, #6809). Reproduce in the store code: install started and failed / plugin removed from the app / plugin id changed between versions / the shared storage was written by another plugin. Fix in the store repository as a patch file, or in the app if the host API returns stale data. Result prbody/plug8016-fix.

## lib7989b — #7989 (0.9.99): missing/misplaced יכין letters; the patch of prbody/lib7989-fix to PR quality (owner 23.12: library items may go ahead)
Read prbody/lib7989-fix (VERDICT, patch). Rebase it on the current head of Otzaria/SeforimLibrary branch `otzaria`. What was NOT done and is needed before a PR:
1. The full test suite of the repository (all modules CI runs; read .github/workflows). Say exactly which ran.
2. DibburMatcher also serves ביאור הלכה and מנחת חינוך: run the matcher before/after on their real data from the newest DB; report added / removed / moved letters per book, and read by hand every removed or moved one plus a random 40 of the added ones.
3. The 10 letters that disappear and the 4 that move in משניות: list each with the text and why the new result is right. A letter that was right and disappears = not acceptable.
4. If the rules can add a wrong letter anywhere, narrow them.
Deliver: patch file (one commit), BODY.md with `Refs Otzaria/otzaria#7989`, the table, base sha. Result prbody/lib7989b-fix.

## lib7997 — #7997: books on several tractates should appear in the order of the tractates; what is still out of order in library 44?
Read notes/in/7997.md. SeforimLibrary#229 (merged 16.12) orders a shelf of one work split into parts. On the newest DB: for every category whose books are one work over tractates (משנה, בבלי, ירושלמי, תוספתא, רי"ף and their commentaries), compare the order the app shows (orderIndex, then title) with the order of the tractates. List the shelves that are still wrong with the reason (999, partly ordered, title not recognised). The reporter had "מרדכי על ברכות" open and used library 43.
All fine → VERDICT: ALREADY FIXED since library 44 + numbers + REPLY.md. Something left → the smallest fix at the right place (the rule of #229, or rows in ForDB/book_order.csv of otzaria-library) as a patch with before/after. Result prbody/lib7997-fix.

## lib2514b — otzaria-library#2514: the other 16 books of the list (485 places)
Same method as lib2514 (prbody/lib2514-fix: BODY.md, scripts/, tables). The first two books are in PR otzaria-library#2533. Now all the other books of the CSV, in the order of the table in notes/in/otzaria-library_2514.md.
What the review of the first two books changed — do it this way from the start:
- A name that is clear from the context (שמואל, אלעזר, עולא, מלובלין, האלקים in a quote) IS corrected.
- When the right word needs two letters of the same confusion types and the context leaves no doubt (בנעינת ידים → בנטילת, נקבנ גט → לקבל), correct it to the right word and list it in a separate table «תוקן אחרת מההצעה ברשימה».
- Check that the written word is not right as it stands (במיסר אותו ביסורים = במייסר was wrongly changed to במוסר) and that the new word fits the grammar (ימתקיים → ומתקיים was wrong).
- Before the patch: list the open PRs of otzaria-library that touch the same files (github.com/Otzaria/otzaria-library/pulls, refs pull/N/head) and leave out a line that is the same as, or next to, a line of an open PR; list those lines.
- One commit per book, base = current main, only the marked word changes, line count and line length checked by a script. Deliver one mbox `0001-0016.patch` (git format-patch --stdout), one table per book, and a second reading of ALL accepted places (485 is small).
Result prbody/lib2514b-fix (READY / PARTIAL: which books). No PR, no comments.

## lib2199 — otzaria-library#2199: קונטרס ההתפעלות (Kuntres HaHitpa'alut) is on Sefaria and never entered Otzaria
Read notes/in/otzaria-library_2199.md. Questions: which step drops it? Follow the import code in `sefariaToOtzaria/סקריפטים/from_export/` (author white list, category rules, black list, language/licence filter, missing Hebrew version, schema type) and the newest export the pipeline uses (Sefaria export files are on storage.googleapis.com, reachable from the session; sefaria.org may be blocked). Is it in the export at all, with a Hebrew text version? Which exact rule or missing row removes it? How many OTHER books of white-listed authors are dropped by the same rule (list them)? If a rule/list row is wrong → smallest patch + a test/dry run that shows the book now passes. If it only waits for a newer export → say from which date and what has to be run. A licence question → no patch, the facts only. Result prbody/lib2199-fix.

## lib1366 — otzaria-library#1366: 99 volumes of commentaries on תוספתא ליברמן are in all_metadata.json but not in seforim.db
Read notes/in/otzaria-library_1366.md. תוספתא כפשוטה, מסורת התוספתא, שינויי נוסחאות (33 each) under `תוספתא/מהדורת ליברמן/מפרשים`. Find where they are dropped: are the text files in the repository / in the Sefaria export? an exclusion list (category, title) in otzaria-library or in SeforimLibrary (Otzaria/SeforimLibrary, public)? Who added the exclusion, when, why (git log -S)? Deliberate (copyright of the Lieberman commentaries! size, quality) → no patch, give the commit and the reason. By mistake → smallest patch + what is needed for links to the base text. Result prbody/lib1366-fix.

## lib1559 — otzaria-library#1559: שיר השירים in סידור עדות המזרח: verses run together, קרי/כתיב hard to read
Read notes/in/otzaria-library_1559.md. Which file, which lines, where does the text come from (Sefaria → overwritten on the next sync? our own → can be edited)? How are the same verses written in the Tanakh book of the library and in the other siddurim (ספרד/אשכנז)? If ours: a patch that separates the verses and marks קרי/כתיב exactly the way the library's Tanakh does; line count: check whether links or the TOC point to these lines before adding/removing lines. If from Sefaria: where such corrections are kept in this repo (overrides) and a patch there, or the facts if there is no such place. Not one letter of the text may change besides spacing/punctuation/marking: prove it with a comparison without punctuation. Result prbody/lib1559-fix.
