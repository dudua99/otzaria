claim fix-re7915
time: 2026-12-29T05:48:08Z
worker: 00-W6
what: re7915 per FIX.md + notes/new29b.md
instructions: FIX.md + notes/new29b.md section re7915 (+ notes/7625t.md review, prbody/7625t/7625e)
done so far (2026-12-29T05:49:30Z):
- new engine otzaria_search @ a4748615: SeforimLibrary.rows(list, from, count) reads any window of a held ResultList without earlier pages (library.dart:992); the app pages via _hits r.offset (seforim_search_engine_operations.dart ~585).
- NO public API to find the first row of a category in a ResultList (lines held privately in _Held; only rows/marks take a list).
next: check catalog/generations order = sum of per-book counts (app-only offset); measure on a synthetic index; write prbody/re7915-fix
