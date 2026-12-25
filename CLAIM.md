claim: 2026-12-25T08:26:21Z worker 00-B
will do: fix 8141 per FIX.md + notes/in/8141.md
instructions: FIX.md + notes/in/8141.md
wip: wip/fix-8141 85efbc2026
done so far:
- v44: בעלי הנפש (3921) heading "שער תיקון הוסתות"; repro test test/find_ref/find_ref_heading_definite_article_test.dart (2 fail on dev) commit d7b2b512e5
- fix 85efbc2026: _searchTocHierarchically fallback "ה"+token after all other matches fail (not numbers/structure words); test green
next: end-to-end findRefs on real v44 dev vs branch (regression query set), related suites test/find_ref branch+base, analyze/format/ui_lint, merge-tree; VERDICT will be NOT READY MAINTAINER DECISION (suggestion label) with branch ready
heartbeat: 2026-12-25T08:28:23Z
progress 2026-12-25T08:33:29Z: approach changed -> fix in _tocSpellingVariants (retry only when exact query incomplete). wip: wip/fix-8141-b 7f24719447 (test 5746fc32a + fix 7f2471944; old wip/fix-8141 obsolete)
- real v44 probe 503 queries dev vs branch: 143 empty->found, 4 changed (other-book/synthetic, none worse), probe test in /tmp (test/zz_probe/probe_8141_test.dart, queries from python over v44)
- running: flutter test -j 1 test/find_ref branch (/home/user/otzaria) and base (/home/user/base8141)
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, prbody NOT READY MAINTAINER DECISION (suggestion) with branch ready
done: prbody/8141-fix f50ad038b665139b5f25fd667fd8a3980a548239 (NOT READY: MAINTAINER DECISION; branch fix/find-ref-heading-definite-article-8141 @7f2471944 ready)
