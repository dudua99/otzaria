claim fix-7730
worker: 00-W9
started: 2026-12-17T22:41:09Z
instructions: FIX.md + notes/7730.md
wip: wip/fix-7730 (none yet)
next: read notes, failing test
heartbeat: 2026-12-17T22:44:00Z
wip: wip/fix-7730 d1cb52246
done so far:
- test commit + fix commit (about divider -> OtzariaIcons.book_24_regular; tour card + settings tour tile -> FluentIcons.lightbulb_24_regular); new test fails on dev (sparkle found), passes on fix
next: ui_lint, suites test/settings test/tour branch vs base, merge-tree vs open PRs, real shots (About tab, tour card)
heartbeat: 2026-12-17T22:51:56Z
- branch suite test/settings test/tour: +1481 ~2 -2 (2 root-permission tests); base running in /home/user/base7730 -> /tmp/cw/base7730.log
next: base counts, merge-tree, real shots
heartbeat: 2026-12-17T22:55:31Z
- shots: env ready (apt+WPE+compat libs), library v42 at ~/.local/share/otzaria/books; BEFORE build running: /root/shots/run.sh before (worktree /root/shots/app @ upstream/dev, test integration_test/shots_7730_test.dart = /root/shots/t). AFTER = cherry-pick 3918b9516 53444a19a onto it.
- base suite running /tmp/cw/base7730.log
next: after shots, prbody
heartbeat: 2026-12-17T23:10:34Z (loop)
done: prbody/7730-fix 5b126237dc3021d260db850335769ffd5cf174b3 (READY; branch fix/neutral-icon-about-tour-7730 @ 53444a19a; shots qa-shots/7730-real 92eab373c)
2026-12-17T23:21:09Z
