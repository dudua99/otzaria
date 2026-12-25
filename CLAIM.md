claim: 2026-12-25T08:26:21Z worker 00-B
will do: fix 8141 per FIX.md + notes/in/8141.md
instructions: FIX.md + notes/in/8141.md
wip: wip/fix-8141 85efbc2026
done so far:
- v44: בעלי הנפש (3921) heading "שער תיקון הוסתות"; repro test test/find_ref/find_ref_heading_definite_article_test.dart (2 fail on dev) commit d7b2b512e5
- fix 85efbc2026: _searchTocHierarchically fallback "ה"+token after all other matches fail (not numbers/structure words); test green
next: end-to-end findRefs on real v44 dev vs branch (regression query set), related suites test/find_ref branch+base, analyze/format/ui_lint, merge-tree; VERDICT will be NOT READY MAINTAINER DECISION (suggestion label) with branch ready
heartbeat: 2026-12-25T08:28:23Z
