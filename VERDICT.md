READY
NOT RUN: full generateSeforimDb + delta (the root build needs the Android plugin from dl.google.com, blocked here). The counts below are computed on the released v44 DB together with the same Sefaria export it was built from (2026-12-17_17-12-50085246524-1). Unit tests: :sefariasqlite:jvmTest 1399/1399.

lib8042 — #8042 + otzaria-library#1560 (שו"ע: מפרש מקושר לכמה סעיפים)

Patch: 0001-sefaria-sa-blank-citation-8042.patch — ONE commit for Otzaria/SeforimLibrary, base otzaria@81d2a2d49b497ce217d9464d8d3334288b63d65b (author dudua99). Apply: git am. Files: SefariaLinksImporter.kt (+63/-12), new SefariaShulchanArukhSeifCitationTest.kt (5 tests).

Cause (proved): Sefaria ships the real place of a ס"ק as a typed `commentary` row, and the seifim the ס"ק only CITES ("כדלקמן סכ"ה") as BLANK rows. SefariaLinksImporter.inferBlankConnectionType promotes every blank row inside the comment's own siman to COMMENTARY (baseProvenance 2). Example: SA YD 189:18 <-> Siftei Kohen 189:50:1 `commentary`; 189:25 <-> same ס"ק blank (text: "כדלקמן סכ"ה"). #1560: 69:20 <-> Shach 69:31:1 blank, while 69:31:1 is typed on 69:8.
Not the linker, not manual links, not range expansion.

Fix: the typed-row pre-scan also collects the typed homes of comments on the four parts of שו"ע; a blank row inside the siman to a se'if outside the typed homes becomes REFERENCE (same check as the Mishnah gate, isSameChapterMishnahCitation). A comment with no typed row is left as it is. Different part (EH comment -> CM row) untouched.

Numbers (v44 + export): 4079 commentary lines linked to >1 se'if of the same part. The fix demotes 4332 COMMENTARY links (58 books) to REFERENCE; 4238 of them (97.8%) are cited by se'if number in the comment's own text (baseline for real homes: 9.7%). Lines left with no COMMENTARY link: 0. Multi-se'if lines: 4079 -> 150. #8042 example (book 3855 idx 7458): only 189:18 stays. #1560: seif כ starts at ש"ך ס"ק עט (was לא); seif כא has no Shach link and follows seif כ.
Reading: random 60 itag-decided lines: 24 read in full, 24/24 right; 12 conflict cases: 2 itag wrong, 1 doubtful. 25 of the 94 demoted links without an automatic citation hit read: 17 clearly right, 8 doubtful, none proved to be the real place (READING.md).

Important for the app: page shape (CommentarySyncIndex) uses every COMMENTARY link and ignores baseProvenance, so the #7315 narrowing (1a6a7cba..3fd65e14, merged after the v44 source commit 3850004d) that only lowers provenance 2->0 would NOT fix the page-shape symptom; this patch changes the type and does.
Remaining 150 lines: rows typed by Sefaria to several seifim, or comments with no typed row (פתחי תשובה, אליה רבה, הגהות אמרי ברוך...) — left untouched, listed per book in TABLE.md.
NOT checked: full DB build/delta, app run on a rebuilt DB.
