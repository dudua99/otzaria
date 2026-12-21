claimed: 2026-12-21T20:40:39Z worker U10
item: QA of 7959 (offstage page Matrix4 non-finite)
instructions: FIX.md + notes/7959.md
wip: wip/fix-qa-7959 (none yet)
next: read notes, reproduce on dev
heartbeat: 2026-12-21T20:42:46Z
checkout: /home/user/otzaria branch qa7959 = origin/fix/selection-toolbar-follower-finite-7959 295a6ea81 (no QA commits)
done so far: fail-on-base confirmed (Matrix4 entries must be finite on dev, pass on branch); analyze/format clean; merge-tree vs dev + all open PRs (incl 7998 7999 8003 8004) no new conflict
running: test/navigation test/tabs test/widgets/selection test/text_book/view/selection -j 1 on branch and base (../base worktree)
next: counts, ui_lint, write prbody/7959-qa
done: prbody/7959-qa (READY) 2026-12-21T20:54:52Z
