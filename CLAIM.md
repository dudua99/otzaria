claim fix-7987
worker: 99-U9
started: 2026-12-22T04:58:11Z
instructions: FIX.md + notes/7987.md (research)
wip: wip/fix-7987 (none yet)
done so far:
- claimed
next: regression suite running (129 files, -j 1, logs /tmp/reg_branch.log + /tmp/reg_base.log on base worktree); then push feat/text-book-location-shortcuts-7987 + prbody/7987-fix
heartbeat: 2026-12-22T05:17:32Z
wip: wip/fix-7987 5eb4b6022 (branch feat/text-book-location-shortcuts-7987: test 2f11d7ad3, fix 5eb4b6022 on upstream/dev f25feaa3b)
NOTE: wip/fix-7987 was pushed once with -f by mistake (rewrote wip-only history 3559d8980 -> 5eb4b6022, same content)
done so far:
- research: PDF has previousPdfLocationKey alt+arrowleft + nextPdfLocationKey (no default); text books had NO back/forward shortcut
- fix: KeyboardShortcuts late handler runs lines.goBack/goForward on TextBookTab for those same keys; passSegmentArrowsToGlobalShortcuts passes Alt+←/→; labels without (PDF)
- new tests 11 fail on dev, all 141 in 3 files pass on branch
next: regression suite running (129 files, -j 1, logs /tmp/reg_branch.log + /tmp/reg_base.log on base worktree); then push feat/text-book-location-shortcuts-7987 + prbody/7987-fix
heartbeat: 2026-12-22T05:32:51Z (conflicts checked: no NEW conflicts vs open PRs >=7500)
done: prbody/7987-fix a8384d9 (branch feat/text-book-location-shortcuts-7987 @ 5eb4b6022) 2026-12-22T05:52:44Z
