claim fix-re8014
time: 2026-12-25T07:41:14Z
worker: 00-W3
what: re8014 per QUEUE.md row
instructions: FIX.md + notes for re8014
wip: wip/re8014 7a5d4f7af (branch fix/find-ref-numeral-location-7955-v2 = upstream/dev 5d1510840 + test + fix)
done so far:
- read notes/re8014.md; issue #7955 still open (search API); old branch origin fix/find-ref-numeral-location-7955 @ bf1a9a6ac
- Y-PLONI closure (25.12 00:57Z) lists 2 problems: (1) _singlePlace proves uniqueness from already-filtered results (hierarchical search stops at first match, one line per book, AltToc unchecked) - e.g. עץ חיים שער א / פרק א; (2) 'added' counted before cut -> promoting an in-list location can push out a title match (20 title matches + AltToc target fixture)
- design: _soleNamedLocation reads FULL TOC (queryTokens []) + AltToc of the one exact-named book; adds location only if exactly one maximal TOC entry matches and no AltToc match on another segment; prepended AFTER _rankResults (dev list kept). Source lines (דברים טו ב) out of scope.
- test/find_ref/find_ref_numeral_tail_location_test.dart: branch 7/7, dev 3/7 (4 fail)
next: related tests (test/find_ref + importers) branch vs base with -j 1; analyze/format/ui_lint; merge-tree vs open PRs; BODY/VERDICT
heartbeat: 2026-12-25T07:42:48Z
heartbeat: 2026-12-25T07:52:40Z
done: prbody/re8014-fix f7afc387f (fix branch fix/find-ref-numeral-location-7955-v2 @ 7a5d4f7af, READY) 2026-12-25T08:06:57Z
