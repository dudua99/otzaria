claim: fix-btn-links4
time: 2026-12-27T04:50:34Z
worker: 00-W3
what: btn-links4 perf per QUEUE.md row (perf/links-submenu-window-btn-links4 on current upstream/dev, content of a1da2dc3c without the !semanticsEnabled condition, semantics tests, Linux real-app measurement, prbody/btn-links4-fix)
instructions: WORKER.md + FIX.md + notes/win-hidden.md + notes/round24.md + QUEUE row btn-links4
wip: wip/fix-btn-links4 (not yet)
next: read notes, prbody/btn-links3-qa, branch from upstream/dev

heartbeat: 2026-12-27T05:03:05Z
wip: wip/fix-btn-links4 f37603cb2 (9 cherry-picks of btn-links3 a1da2dc3c onto upstream/dev 5d32e38bf + bd3888efa failing semantics tests + f37603cb2 removes !semanticsEnabled, test switch debugBuildAllMenuRows)
done so far:
- package tests 216/216 with semantics ON (default)
- semantics tests: scroll actions reach+tap last row (same positions as full build), keyboard last row, showOnScreen walk, a11y focus + window move no error, template out of tree
- finding: scrollChildCount/scrollIndex cannot be set on Flutter's SubmenuButton panel (SingleChildScrollView, Semantics(explicitChildNodes) inside _ScrollSemantics); Windows/Linux engines copy scroll_child_count/scroll_index but never map them to UIA/ATK (accessibility_bridge.cc 604-605)
- probe env set up (/opt/otzaria-probe-env.sh), library v44 at ~/.cache/otzaria-real-library
next: app tests, shrink diff, real-app Linux measurement dev vs branch normal+weak (readerb2 scenario from prbody/btn-links2-fix, worktrees /home/user/probe(dev) /home/user/probe2(branch))

heartbeat: 2026-12-27T05:13:05Z
running: real-app series /home/user/w/series.sh (interleaved dev/branch, normal+weak, 4 launches a side; readerb2 scenario, --count-builds). Re-run: copy series.sh from wip/fix-btn-links4-data; worktrees = upstream/dev or branch + 'git checkout origin/perf/action-probe-btn -- tool/perf_probe integration_test' + readerb2_test.dart.
single tries (normal, 1 launch): links submenu dev 497 ms reaction / 566 block / 72609 widgets; branch 110 / 45 / 7037 (no hack).
heartbeat: 2026-12-27T05:28:07Z (loop)

done: prbody/btn-links4-fix e38dbba (READY) — branch perf/links-submenu-window-btn-links4 @ f37603cb2; data wip/fix-btn-links4-data 1b0a101
time: 2026-12-27T05:38:58Z
