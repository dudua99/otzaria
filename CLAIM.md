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
