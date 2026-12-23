# ots23 — Otzaria/opentype_shaper (the text shaping package Otzaria uses); owner 23.12: issues of other repositories also without a milestone
General: upstream is public, base = Otzaria/opentype_shaper main (e51083ca7 on 23.12, version 0.3.4). Your session can push only to dudua99/otzaria, so deliver a PATCH FILE (`git format-patch`, one commit per issue, message in the repo's own style — see git log, English — author dudua99 <99@9900.co.il>, no attribution lines) on the result branch prbody/<K>-fix together with VERDICT.md, BODY.md (PR text, short, English like the issue, ends with `Fixes #N`: what was wrong, what changed, what was checked, what was NOT checked). State the exact commands. No PR, no comments.
Before you start: `git log` of the files and the pull requests page, so that nothing already merged (#7–#10) is done again. Check that Otzaria itself (pubspec.yaml of Otzaria/otzaria) still uses this package and how it calls the code you change; a stricter check must not reject a font that Otzaria uses today (list the fonts under fonts/ and assets/, run them all through the changed code, before and after must give byte-identical output).
Run: dart format, dart analyze, dart test (whole package), cargo fmt/clippy/test if rust is touched. Do not change version, ABI or CI. CHANGELOG: only if the last PRs added a line themselves.

## ots11 — opentype_shaper#11: fonts without outlines and truncated hmtx pass the validation
Read notes/in/opentype_shaper_11.md. File lib/src/font_subset.dart, tests test/font_subset_malformed_test.dart.
1. Failing tests first, exactly the two synthetic fonts of the issue (no external font), expecting FormatException.
2. Smallest validation at the place where the tables are already checked: no glyf+loca pair and no CFF/CFF2 → FormatException; for TrueType: 1 <= numberOfHMetrics <= numGlyphs and hmtx.length >= numberOfHMetrics*4 + (numGlyphs-numberOfHMetrics)*2. A longer hmtx is legal (padding).
3. Real fonts in the wild sometimes have numberOfHMetrics or hmtx slightly off: report what Otzaria does when this function throws (does PDF export/print fail, or fall back to the full font?). If it would now fail where it worked before → say so clearly, that is a decision for the maintainer.
Result prbody/ots11-fix.

## ots12 — opentype_shaper#12: big one-off shaping run keeps ~95 MB of native scratch per font
Read notes/in/opentype_shaper_12.md. File lib/src/shaper_font.dart (_textBuffer, _outBuffer, _ensureTextCapacity, _ensureOutCapacity).
1. Failing test first: large run → short run → large run with cacheByteCapacity=0 and with a positive limit; assert the retained capacity after the large run (through an existing @visibleForTesting style of the package, or a minimal one).
2. Smallest fix: after a run whose buffers are above a clear limit, free them (or use one-off buffers) and keep the normal short-word path without extra allocations. NeedsCapacity retry, error paths and dispose() stay correct (no double free, no leak when shaping throws).
3. Numbers before/after: latency of many short words (must not get slower), latency of the large run, RSS on Linux after the large run. Real measurements, with the command; say what was not measured.
Result prbody/ots12-fix.
