claim fix-8038g by worker 99-U8
started: 2026-12-23T23:01:39Z
instructions: FIX.md + notes/8038g.md
plan: continue fix/find-ref-reopen-flicker-8038 (ff only): drop cache/skip-dispatch, keep only shown list while refreshing
wip: wip/fix-8038g (none yet)
next: setup flutter, read review notes/in/rev8125.md
--- 2026-12-23T23:11:54Z
wip: wip/fix-8038g ba6d1b6c9 (merge of upstream/dev 4badfe05e on b212c3943 + test commit; 6 new tests fail on b212)
done so far: tests in test/find_ref/find_ref_open_result_test.dart group #8038 (needs apt libgtk-3-dev for native hooks)
plan: dialog always re-dispatches on reopen + seeds _shownRefs from bloc state; dispose -> new CancelSearch event (cancel w/o wiping, _shownNormalizedQuery=null); bloc emits Loading immediately for same-query refresh; remove cache/_retryEmptyExternal/referenceProviders
next: implement fix commit
--- 2026-12-23T23:21:35Z
wip: wip/fix-8038g-2 a05d1cec0 (test + fix commits on merge 9735f0f3d; wip/fix-8038g is an older amended state, ignore)
done so far: find_ref suite passes with fix (1265/6 skipped); new tests: 5 fail on b212, 2 fail on dev
next: test/plugins + importers branch vs dev counts, analyze/format/ui_lint, merge-tree, real-app shots, BODY/VERDICT
--- 2026-12-23T23:37:27Z
done so far: tests branch test/find_ref+test/plugins 6411/23 skip/1 fail (root-only plugin_bridge), base 6405/23/1; importers 138/138 both; analyze/format/ui_lint clean; merge-tree vs 48 open PRs no new conflicts
running: real-app shots (Linux build, library v41) BEFORE=dev 4badfe05e, AFTER=branch HEAD; harness in /tmp only
next: shots -> qa-shots/8038-real2, then BODY/VERDICT, push branch fix/find-ref-reopen-flicker-8038 (ff)
heartbeat: 2026-12-23T23:52:30Z (loop)
--- 2026-12-23T23:53:20Z
done: prbody/8038g-fix 664a887dd (READY); branch fix/find-ref-reopen-flicker-8038 @ a05d1cec0; shots qa-shots/8038-real2 @ 239582090
