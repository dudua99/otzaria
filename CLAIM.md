claim: qa-8357
time: 2026-12-28T08:38:45Z
worker: 00-D
instructions: WORKER.md 2a + QA.md + notes/new28.md section 8357
target: prbody/8357-fix, branch fix/popup-scroll-pixel-snap-8357 @ 33cfd45f6
next: setup flutter, read QA.md, check branch
progress 2026-12-28T08:46:34Z:
- new test: branch 6/6 pass; base (upstream/dev 68c5cad04 + test) +2 -4 (dpr 1.25/1.5, moves {1,0})
- diff = exact copy of settings _SettingsScrollPixelSnap (20b428f24) as lib/widgets/misc/scroll_pixel_snap.dart; 3 popup scroll areas + note popup
- env note: needs apt libgtk-3-dev for super_native_extensions build hook in flutter test
next: related tests branch vs base (/home/user/base worktree), analyze/format/ui_lint, merge-tree vs open PRs, scrollbar gap check
done: prbody/8357-qa 8c6808f0c 2026-12-28T08:52:06Z (READY, no commits added to fix/popup-scroll-pixel-snap-8357)
