claim fix-7727
2026-12-17T22:10:35Z worker 00-C: fix #7727 per FIX.md + notes/7727.md -> prbody/7727-fix
instructions: FIX.md + notes/7727.md
wip: wip/fix-7727 (none yet)
next: read notes, reproduce
2026-12-17T22:21:09Z progress
wip: wip/fix-7727 4ed979855 (branch fix/nav-rail-tooltip-beside-icon-7727 on upstream/dev 796a8aa69)
done so far:
- test 1c27acb48 fails on dev (8 fails), fix 4ed979855: tooltip beside rail, one line, all platforms; 19/19 pass
- root cause 7a3f93289 (#7519) centred balloon on item; confinement 6f492a45c unnecessary since #6882 (fork #81 cuts HWND around tooltips)
next: related suite branch vs base, ui_lint, merge-tree vs open PRs, real shots, prbody
