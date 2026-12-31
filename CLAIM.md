claim hang8566
time: 2026-12-31T07:59:30Z
worker: 00-G
instructions: FIX.md + notes/pal30.md section qa3012c/hang8566 + notes/resume-hang8566.md
previous: 99-U9 investigated 30.12 21:31-21:39Z without a claim branch (notes/resume-hang8566.md); nothing pushed
next: replay 100 fuzzy 6-word results through the real result pipeline on dev, measure per stage
heartbeat: 2026-12-31T08:08:52Z
done so far:
- env: flutter 3.50.1 at ~/flutter, apt libgtk-3-dev needed for flutter test
- probe (test/tmp_h/probe_test.dart, local): se.generateIndexFuzzyHighlightPattern, 6 tokens x N random terms: N=1k 110ms, 5k 659ms, 20k 12.6s, 50k 72s -> quadratic; called on main isolate from SeforimHighlightPrime.pattern (warmUp after every fuzzy search with results)
next: isolate which function is quadratic (_plainTerms List.contains suspected), count real fuzzy term counts, decide app-side vs engine fix
heartbeat: 2026-12-31T08:12:27Z
- with _plainTerms deduped by a Set (local engine copy): 20k 392ms, 50k 1.1s -> root = _plainTerms List.contains in otzaria_search otzaria_text.dart (engine repo Otzaria/SeforimSearchEngine); the app sets maxExpandedTerms=_maxForms=50000 (seforim_search_engine_operations.dart:186) so one fuzzy word can bring tens of thousands of terms
- running: real index build of library v41 (/root/lib41/seforim.db -> /root/idx41) + term counts for 4 six-word fuzzy queries: test/tmp_h/real_terms_test.dart (flutter test, log /root/build.log)
next: read counts + longest main stall; fix (engine dedupe -> NEEDS LIBRARY MERGE, or app-side) + test
heartbeat: 2026-12-31T08:27:29Z (loop)
heartbeat: 2026-12-31T08:32:16Z
wip: wip/fix-hang8566 d228d5d25 (app branch fix/fuzzy-results-hang-8566: commit 1 = test/search/seforim/fuzzy_highlight_many_terms_test.dart; real path ops.primeReaderHighlightPattern, 6 words x ~16k terms; pinger isolate measures UI stall: dev 6.6-8.0 s FAIL, with patched engine PASS)
- ENGINE fix pushed: dudua99/SeforimSearchEngine fix/plain-terms-linear-8566 @ 2113379b (on Otzaria master 75acf807): test commit 7a36783a (demo/test/index_highlight_many_terms_test.dart, 37.8 s on master -> fails) + fix (_plainTerms as a set, same order). goldens on v0.3.5 + fix: 61/61 (59/59 before).
- note: a Timer in the same isolate does NOT see the stall unless you wait after the await (queued tick)
next: real index sample (1036 books, /root/idx41, running) counts; app tests related vs dev; BODY/VERDICT NOT READY + NEEDS LIBRARY MERGE: 2113379b
heartbeat: 2026-12-31T08:42:32Z (loop)
heartbeat: 2026-12-31T08:57:35Z (loop)
