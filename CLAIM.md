claim fix-re8027
started: 2026-12-28T15:55:17Z
worker: 00-W3
what: re8027 per notes/new28.md (After the merge of #8306 + re8027) + FIX.md
instructions: FIX.md + notes/new28.md section re8027
wip: wip/re-8027 ae0605f2a (PR #8027 2 commits cherry-picked clean on dev 6e2933a3e)
done so far:
- PR head f854917a4 rebases on dev 6e2933a3e without conflict
next: tests + rework notes rows to CompactListRow/CompactListHeader (add optional body slot to CompactListRow)
heartbeat: 2026-12-28T16:05:49Z
wip: wip/re-8027 f50d2cfa6
done so far:
- commits: test (CompactListRow/CompactListHeader rows) + rework (CompactListRow gets body + trailingTooltip; notes rows on it)
- env: flutter 3.50.1 at /root/sdk/flutter; apt libgtk-3-dev needed for super_native_extensions native assets
next: run test/personal_notes, design_system, widgets/lists on branch + dev; ui_lint; merge-tree; real shots
heartbeat: 2026-12-28T16:11:52Z
wip: wip/re-8027 df8391043
done so far:
- CompactListRow gets only an optional body (+9 lines); notes rows = CompactListRow + CompactListHeader; date chip in body (phone overflow otherwise)
- ui_lint baseline 490->487, CI_ENFORCEMENT.md synced, catalog test ok
running: /tmp/runsuite.sh <worktree> <log> (personal_notes bookmarks history workspaces design_system widgets/lists title_bar_flyout) on branch
next: same suite on dev worktree, merge-tree vs open PRs, real shots (notes/linuxshots/SHOTS.md), prbody/re8027-fix
heartbeat: 2026-12-28T16:15:44Z
- real shots: env ready (WPE+lunar libs+libjpeg62 in /opt/wpe-sdk/lib, library v41 sha ok); harness /root/shots/shots_re8027_test.dart (local); running BEFORE (dev 6e2933a3e) in worktree /home/user/shotwt
next: AFTER run (checkout wip/re-8027 in shotwt), push qa-shots/re8027-real, base suite, merge-tree, prbody/re8027-fix
heartbeat: 2026-12-28T16:32:34Z
wip: wip/re-8027 b8dbcc251
- fixed: body now under the whole row (hover no longer re-wraps preview); contract tests for it
- BEFORE shots done (local /root/shots/out), AFTER rerun + suites branch then base running: /tmp/runsuite.sh <wt> <log>
next: push qa-shots/re8027-real, counts, prbody/re8027-fix
heartbeat: 2026-12-28T16:36:45Z qa-shots/re8027-real @ 11d46021b pushed; suites running
heartbeat: 2026-12-28T16:50:53Z suite branch running
heartbeat: 2026-12-28T16:59:04Z branch suite 4163 pass 3 skip 0 fail; base suite running
heartbeat: 2026-12-28T17:09:22Z base suite running; new tests fail on 415f8a528 (5 + contract compile)
heartbeat: 2026-12-28T17:19:35Z base suite running
done: prbody/re8027-fix 26cb4a1f3 (READY; wip/re-8027 @ b8dbcc251; shots qa-shots/re8027-real @ 11d46021b) 2026-12-28T17:29:43Z
