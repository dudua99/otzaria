claim fix-7727b — worker 00-D
2026-12-17T23:38:32Z claimed: round 2 of #7727 (balloon ABOVE the hovered rail button) on top of fix/nav-rail-tooltip-beside-icon-7727
instructions: FIX.md + notes/7727.md ROUND 2
next: setup, read round-1 branch + prbody/7727-qa
2026-12-17T23:48:10Z progress: wip: wip/fix-7727b-v2 2b00259a5 (wip/fix-7727b = superseded first test commit)
done so far: test 26911603d fails on round-1 4ed979855 (0/9), fix 2b00259a5 = preferBelow:false + verticalOffset 20 (Flutter default placement), overlap test 9/9
key numbers: upper neighbour icon clear by 3.6px (compact Windows) / 7.6px; upper LABEL fully covered (16px) while hovering
next: related suites branch vs 4ed979855, analyze/ui_lint, merge-tree, push to fix/nav-rail-tooltip-beside-icon-7727, shots, prbody/7727b-fix
2026-12-17T23:55:27Z progress: PR branch fix/nav-rail-tooltip-beside-icon-7727 fast-forwarded to 2b00259a5 (pushed). Suites: 7 related files branch 230/0, round-1 head 227/0; new overlap test on dev 796a8aa69 = 6 pass / 3 fail (Windows only); merge-tree clean vs dev + 70 open PRs; ui_lint 0 new.
running: real-app shots (Linux build, Xvfb, library v41, platform override windows), test file kept in this claim as shots_7727b_test.dart; BEFORE=4ed979855 AFTER=2b00259a5
next: capture before/after, side-by-side, push qa-shots/7727-real2, then prbody/7727b-fix
2026-12-18T00:03:58Z done: prbody/7727b-fix e8432d3b2807cc22d958f59adf1400969f51d847 (branch fix/nav-rail-tooltip-beside-icon-7727 @ 2b00259a5, shots qa-shots/7727-real2 @ a0c75ce21)
