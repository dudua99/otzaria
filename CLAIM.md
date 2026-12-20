2026-12-19T20:33:29Z worker 00-D: fix of #7824 (double marker letter in שער הציון commentary items) per FIX.md + notes/7824.md -> prbody/7824-fix
instructions: FIX.md + notes/7824.md
wip: wip/fix-7824 (none yet)
next: verify on upstream/dev, root cause in commentary_list_items.dart
2026-12-19T20:48:07Z progress: wip: wip/fix-7824 304078034ce9fc9ce3be290084d3baed41d9b2a5 (= local fix/shaar-hatziyun-double-marker-7824 @ 6dddcd152: test 4cd897231 + fix)
done so far:
- v41 DB verified: all שער הציון targets start with "(letter)" = link_anchor label; side=1 anchor 0-3 on target
- tests fail on dev bebdeb97c (2 text-panel + 1 pdf), pass on branch
next: related suites branch vs base, analyze/format/ui_lint, merge-tree vs open PRs + #7669, real shots, BODY/VERDICT
2026-12-20T09:14:08Z takeover: worker 99-U9 from 3a7c8e735b44c75165a081ca49367e541b053ad8 (no commit for 12h)
next: continue from wip/fix-7824 304078034: related suites, analyze/format/ui_lint, merge-tree vs open PRs + #7669, shots, BODY/VERDICT

2026-12-20T09:14:13Z takeover: 2026-12-20T09:14:13Z from 71fef8c2db11c57f16ee1e5630c3a98a3a7ded2f (worker 99-U8; previous worker silent 12h)
next: continue from wip/fix-7824 304078034: related suites, analyze/format/ui_lint, merge-tree, shots, BODY/VERDICT
2026-12-20T09:18:06Z progress: rebased on upstream/dev 7658a5566 -> branch head 7e9955b2f; wip: wip/fix-7824 7e9955b2f99908ee15707b99bdf6e3677b042ca5
next: related suites -j1 branch vs base, analyze/format/ui_lint, merge-tree, shots, BODY/VERDICT
2026-12-20T09:20:42Z heartbeat: related suites (49+ files, flutter test -j 1 --no-pub $(list)) running branch then base; apt deps (libgtk-3-dev etc) were needed for super_native_extensions native asset build
2026-12-20T09:24:29Z heartbeat: suites still running (branch); real-app shots BEFORE build running in /home/user/shots7824 (integration_test/shots_7824_test.dart: משנה ברורה line 36 split view, שער הציון)
2026-12-20T09:36:46Z done: prbody/7824-fix 136a6c7b5cc3619af9a3db984ea7134bddfa0ffc (READY; branch fix/shaar-hatziyun-double-marker-7824 @ 7e9955b2f; shots qa-shots/7824-real @ 4831d481f)
