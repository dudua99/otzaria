claim fix-7729
claimed: 2026-12-17T22:40:55Z by worker 00-D
instructions: /tmp/FIX.md + notes/7729.md
wip: wip/fix-7729 (none yet)
next: read notes, recheck issue

heartbeat: 2026-12-17T22:43:24Z
wip: wip/fix-7729 623c8fa37
done so far:
- failing test (commentator_links_preview_test.dart, 2 new fail on dev)
- fix 623c8fa37: previousLink on LinkHoverPreviewContent + onOpen only first; reuse commentaryTitleRepeatsPrevious
next: related tests branch vs base, ui_lint, merge-tree, real shots (optional), BODY/VERDICT

heartbeat: 2026-12-17T22:48:36Z
final local branch fix/commentator-preview-single-header-7729 @ fc7308c2b (test 9bc8293e8 + fix) — not yet pushed
tests: branch 505/0, base 502/0 (18 files importing touched code); merge-tree 67 PRs no new conflict
next: real shots (Linux build, worktree /home/user/shots), then BODY/VERDICT

done: prbody/7729-fix a2bdc2d READY (branch fix/commentator-preview-single-header-7729 @ fc7308c2b; shots qa-shots/7729-real 618a1da42; prbody/7729-shots) 2026-12-17T23:02:46Z
