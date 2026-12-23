READY
SUPERSEDES the NOT READY of prbody/lib1589-fix (U9, 1be73289) for דף שב: Sefaria's own text carries Vilna page markers that place 302a/302b; that result did not check them. Its finding for דף קטז stands (confirmed independently below). Full generateSeforimDb + delta NOT run (dl.google.com blocked); the real reader+builder was run on the real Zohar schema/text instead.

lib1589b — otzaria-library#1589 (ספר הזהר כרך ג: חסרים דף קטז ודף שב בתוכן הדפים)

Patch: 0001-zohar-addenda-iii-daf-1589.patch — ONE commit for Otzaria/SeforimLibrary, base otzaria@81d2a2d49b497ce217d9464d8d3334288b63d65b, author dudua99. Files: SefariaAltNodeNameFixes.kt (+ optional `offset` per fix, 3 Zohar fixes), new SefariaZoharAddendaDafTest.kt (3 tests; the main one fails without the fix).

Evidence (SefariaExport 2026-12-17_17-12-50085246524-1, the export of v44):
- דף שב: schema alt "Daf", כרך ג/תוספות: סימן ה, ו, ז offset 600 (301a), סימן ח offset 600 with two refs (301a, 301b), סימן ט 303a. The text (merged.json, also the Sulam and Vocalized versions) has `<i data-overlay="Vilna Pages">` markers: Addenda III 4:2=301a, 6:1=301b, 8:1=302a, 8:21=302b, 9:1=303a. 8:21 is exactly where the schema starts the second ref of סימן ח (global 61). So ו,ז are on 301b and ח on 302a-302b. Fix: offsets 601/601/602 by wholeRef.
- דף קטז: NOT in the source. Schema: בחקותי 112a + 8 refs = 112a..115b, במדבר startingAddress 117a. Text markers: Bechukotai 14:2=115b, next marker Bamidbar 1:1=117a; no 116a/116b marker in volume 3 in any version (116a/b markers exist only in Vayera and Mishpatim = vols 1, 2). The text after 115b (9 segments) is one amud. Left as is.

Check on real data (local, not committed: analysis/LocalZoharRealDataCheck.kt): SefariaBookPayloadReader + SefariaAltTocBuilder on the real Zohar schema/text. Without the fix the Daf TOC is identical to v44 (2267 entries, same labels and order). With the fix exactly 4 labels change: ו 'דף שא.'->'דף שא:', ז 'דף שא.'->'דף שא:', ח 'דף שא.'->'דף שב.', 'דף שא:'->'דף שב:'. Volume 3 then misses only 116a,116b,162a,283b,286b.
Tests: new 3/3, SefariaAltNodeNameFixesTest 5/5; full :sefariasqlite:jvmTest — see the last line.

Other gaps (whole book, v44): כרך א 205b; כרך ב 95a,126b,269b,270a; כרך ג 116a,116b,162a,283b,286b,302a,302b.
- 205b (ויגש), 95a (סבא דמשפטים), 126b (תרומה), 162a (רב מתיבתא): Sefaria HAS them. The node's first ref is a single segment (e.g. 'Vayigash 1:1' = 205a) and the second ref starts on the same segment ('1:1-2:15' = 205b); SefariaAltTocBuilder.addEntry skips a child whose line is already used under the parent (`if (childLineId in used) continue`), so the second amud is dropped. Text marker: Vayigash 1:1 = 205b, Terumah 1:1 = 126b, Sh'lach 12:1 = 162a. NOT changed: a builder rule for every book — MAINTAINER DECISION: keep both labels on the same line, or keep the later one?
- 269b/270a (כרך ב), 283b, 286b (כרך ג): no marker and no schema ref — source lacks, left.
Finding, not fixed: the schema's Daf addresses disagree with the text's own Vilna markers at 283 refs whose first segment carries a marker (long runs one amud/daf apart, e.g. לך לך 12:113 schema 81a, text 82a; פנחס, תרומה, צו). analysis/schema_vs_vilna_markers.py lists them. That is a question for Sefaria / the maintainers, too wide to change here.
Full :sefariasqlite:jvmTest on the patched branch: 1397 tests, 0 failures, 0 errors (JDK 25.0.1, Android targets stripped locally only to configure without dl.google.com; not part of the patch).
