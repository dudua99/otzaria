claim: 2026-12-30T05:55:46Z worker 99-U8
item: readerlinks30 (FIX.md + notes/round29.md perf29 rules + notes/new29d.md section readerlinks30)
heartbeat: 2026-12-30T06:06:12Z
wip: wip/fix-readerlinks30 b4f7b67aa
instructions: FIX.md + notes/round29.md perf29 rules + notes/new29d.md section readerlinks30
done so far:
- failing count test (text_book_toolbar_overflow_test.dart 'חלון קישורים בגלילה...'): dev 3 windows -> 6 TextBookScaffold builds, failed load 2, initial-links settle 1
- guard test simple_text_viewer_menu_entries_test 'commentators of the paragraph show the links loading state' (passes on dev)
- note: flutter test needs apt libgtk-3-dev + rustup 1.99.0 (super_native_extensions native build)
next: fix reader_build_policy.dart (ignore linksLoading/awaitingInitialLinks) + simple_text_viewer menu reads live linksLoading; then related tests vs dev, app measurement
heartbeat: 2026-12-30T06:11:30Z running related tests (test/text_book + importers) on branch and base with flutter test -j 1
heartbeat: 2026-12-30T06:15:32Z
wip: wip/fix-readerlinks30 647453f34 (tests b4f7b67aa+eefeb2e36, fix 647453f34)
done so far:
- fix: reader_build_policy ignores linksLoading/awaitingInitialLinks; checks identity of links/linksByLine (props compare links by count only; linksByLine not in props -> same-count window was only rebuilt thanks to the flag flip); simple_text_viewer commentators submenu reads live linksLoading
- count test after fix: 3 windows -> 3 builds (dev 6), failed load 0 (dev 2), settle 0 (dev 1); lines 9 both
next: related tests running (test/text_book + importers, -j 1, branch+base); then app measure with perf/action-probe-btn tool + scenario /tmp/w/reader_links_scroll_test.dart (to push to wip), library v44 downloading
heartbeat: 2026-12-30T06:17:49Z
wip: wip/fix-readerlinks30 (latest wip commit = squash source); clean local branch perf/reader-links-3012 = 1c7f697b3 (tests) + a1dac6e0c (fix) on bcaafd11b
done so far:
- simple_text_viewer change moved to the commentatorChildrenBuilder call site (live bloc.state) to avoid a new conflict with our open PR #8507; merge-tree vs 10 PRs touching the files: no new conflicts
- library v44 ready in ~/.cache/otzaria-real-library
next: related tests running (-j 2, 376 files, branch + base); then measurement (profile build, weak), scenario in wip measure30/
heartbeat: 2026-12-30T06:38:18Z
done so far:
- related tests (376 files: test/text_book + importers, -j 2): branch +4635 ~1 -0, base(dev bcaafd11b) +4632 ~1 -0 (3 new tests)
- ui_lint: no new; analyze touched files clean
next: profile build + weak measurement in worktree /home/user/meas (dev + perf/action-probe-btn tool + measure30 scenario), --runs 2 --warm 2 --count-builds, dev then branch
heartbeat: 2026-12-30T06:41:18Z profile build + weak run of dev in /home/user/meas (tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reader_links_scroll_test.dart --cpu weak --runs 2 --warm 2 --count-builds); needs tool/perf_probe/setup_linux_probe_env.sh first
heartbeat: 2026-12-30T06:56:00Z dev measured (/tmp/w/m/dev.tsv, to push to wip); branch measuring
done: prbody/readerlinks30-fix 509d703 (NOT READY, report only: no measurable in-app gain)
