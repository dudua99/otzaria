claim: qa-load-pageshape
time: 2026-12-27T17:13:07Z
worker: 00-B
task: independent QA of prbody/load-pageshape-fix (perf/page-shape-config-links-load-pageshape @ edcb6d546)
instructions: WORKER.md + QA.md + notes/round24.md + notes/load27.md
wip: wip/qa-load-pageshape (not yet)
next: setup flutter, read diff, fail-on-base check
heartbeat: 2026-12-27T17:23:34Z
- flutter 3.50.1 /root/sdk/flutter (+ apt libgtk-3-dev); worktrees /home/user/otzaria (qa @ edcb6d546), /home/user/base (upstream/dev 2eb9b4caa)
- fail-on-base: base + test = compile error (force param); base + test + event.dart only = test 'טעינת ההגדרה אחרי טעינה...' fails (2 calls); branch 11/11 coalescing pass
next: related suites branch vs base (test/text_book/bloc + test/text_book/view/page_shape), own race tests (pending force downgrade, shared config change)
heartbeat: 2026-12-27T17:32:33Z
- suites (test/text_book/bloc + view/page_shape + page_shape_toggle) -j1: branch +769 ~0 -0, base +767 ~0 -0
- analyze/format clean, ui_lint --check 0 new; merge-tree vs dev clean; PRs touching the files (#3036 #6220 #6319 #7528 #7939 #8156 #8320 #8322 #8323 #8335 #8337): same conflicts with/without branch (6220:23, 6319:31)
- own race tests (not committed, /tmp only): in-flight same targets 1 call (also on dev), in-flight other targets refetch, failed forced + config -> links kept: all pass
next: real-app re-measure (tool/perf_probe/run_action_probe.sh from perf/action-probe-btn + wip/fix-load-pageshape/load-pageshape/pageshape_test.dart, weak, --only 'ps back to columns'), then prbody/load-pageshape-qa
heartbeat: 2026-12-27T17:34:58Z
- real lib v44 at ~/.cache/otzaria-real-library; probe files of perf/action-probe-btn overlaid untracked in /home/user/otzaria; scenario = wip/fix-load-pageshape:load-pageshape/pageshape_test.dart
- running: after = dev + instrumentation-final.patch (fix + counters), before = dev + instrumentation.patch: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/pageshape_test.dart --cpu weak --data real --runs 3 --warm 3 --only "ps back to columns" --out X.tsv
heartbeat: 2026-12-27T17:50:54Z
- after weak done (3 runs x 4): main-window linksRange from the bloc = 1 per switch; numbers in the container only so far
- running before weak (dev + counters only; NOTE wip instrumentation.patch also contains the older no-force bloc change, revert text_book_bloc.dart to dev after applying it)
done: prbody/load-pageshape-qa e73e468bb (READY) 2026-12-27T18:02:56Z
