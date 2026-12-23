claim: fix-ots12
time: 2026-12-23T11:18:39Z
worker: 99-U9
what: opentype_shaper#12 native scratch retention (patch)
instructions: WORKER.md + notes/ots23.md (general + ots12) + notes/in/opentype_shaper_12.md
wip: wip/fix-ots12 (none yet)
next: clone opentype_shaper, failing test

update 2026-12-23T11:25:01Z:
wip: wip/fix-ots12 25824a3 (base Otzaria/opentype_shaper main e51083c)
done so far:
- flutter 3.50.4 in /tmp/w/flutter; test font = otzaria fonts/NotoSerifHebrew-VariableFont_wdth,wght.ttf (OPENTYPE_SHAPER_TEST_FONT)
- test/shaper_font_scratch_test.dart fails on base (retained 10,500,000 B after 105k-unit run), passes after fix; full suite 82 pass; analyze/format clean
- fix: _shapeUncached wraps _shapeIntoScratch in try/finally _releaseLargeScratch (text cap > 8192 units / out > 16384 records freed)
next: measurements (short-word latency, large-run latency, RSS), then patch + BODY/VERDICT -> prbody/ots12-fix

done: prbody/ots12-fix 5d51bc8 (2026-12-23T11:29:01Z); final commit wip/fix-ots12-final b7a3061
