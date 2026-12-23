claim: fix-8012y
time: 2026-12-23T16:26:43Z
worker: 99-U10
instructions: FIX.md + notes/8012y.md (+ prbody/lib8012-fix, PR #8118 branch fix/sibling-commentators-by-year-8012)
wip: none yet
next: read prbody/lib8012-fix, biography.dart gregorianYear, BookChronologyRepository; failing test

update 2026-12-23T16:29:37Z (99-U10): wip: wip/fix-8012y a963042a8 (base dev 4ba95a19d; test 0eb0edfcf fails on dev 1/28, fix a963042a8 28/28). LifeEvent.mainGregorianYear (split at ' (או: '), knownDeathYear uses it, yearsAgo unchanged. NOTE: ypl's test in 1bc4cb606 (#6002) asserted '70 (או: 69)' -> null ('הכרעה שמרנית') -> plan VERDICT NOT READY / MAINTAINER DECISION with the fix ready. item 2 (קובץ שיטות קמאי): Book has no generation in BookChronologyRepository -> left for maintainers.
next: download DB v44 (SeforimLibrary v44-20261218123905), counts per generation before/after, picker order ברכות/שו"ע או"ח, related tests, analyze/ui_lint/merge-tree, prbody

interrupted: 2026-12-23T16:52:51Z usage limit, the session is over (coordinator)
next: measure on library 44 how many books move (55 names, 535 books), run the related suites + analyze/format/ui_lint, then write prbody/8012y-fix. VERDICT: READY, but put under 'להחלטת המתחזקים' that the test of 1bc4cb606 (#6002) deliberately gave no year for a value with alternatives. Item 2 (קובץ שיטות קמאי) stays out.

takeover: 2026-12-23T16:53:35Z from cc2443c (99-U10 new run)
next: measure on DB v44, related suites, analyze, prbody

takeover: 2026-12-23T16:53:46Z from cc2443c19 (99-U1)
next: same as above

update 2026-12-23T16:55:14Z (99-U1): wip unchanged a963042a8 (verified applies on dev 4ba95a19d = current). Bundle v0.6.1 + author_biographies main: exactly 55 mapped names gain a year (450 -> 505 of 523), 7 approximate stay null. merge-tree clean vs #8118 and #7801. DB v44 asset name not listable (api/expanded_assets blocked) -> book counts cited from prbody/lib8012-fix TABLES (same 55 names).
next: flutter SDK at /opt/fl/flutter; run related suites (test/book_common test/tools test/find_ref) + analyze/format/ui_lint; write prbody/8012y-fix

note 2026-12-23T16:56:28Z (99-U10): yields 8012y to 99-U1 (both took over within 11 s); 99-U10 stops work on it.

done: 2026-12-23T17:10:16Z prbody/8012y-fix ed5425706 (branch fix/primary-death-year-8012 a963042a8) (99-U1)
