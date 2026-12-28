claim: fix-8357
time: 2026-12-28T08:05:18Z
worker: 00-W7
will: fix per FIX.md + notes/new28.md section 8357
instructions: FIX.md + notes/new28.md section 8357
wip: wip/fix-8357 (not yet)
done so far:
- issue open, 0 comments, no open PR; popup = LinkPreviewOverlay.show -> LinkHoverPreviewContent (maxContentLines 4)
- #7500 (854f29fe8) already puts the bar in the panel margin; #4278 settings pixel snap = 20b428f24 (ypl)
next: widget test measuring thumb vs text rect and per-frame physical y of content at DPR 1/1.25/1.5
heartbeat: 2026-12-28T08:09:08Z
wip: wip/fix-8357 1042ac1c4 (final branch fix/commentary-popup-scroll-8357 = d6f782c8d test + de0f3cf2d fix, local; pushed next)
done so far:
- (2) reproduced: test/widgets/misc/link_preview_scroll_pixel_snap_test.dart fails on dev at dpr 1.25/1.5 (lines move {0,1} px in same step); fix = ypl's settings snap (20b428f24) moved to lib/widgets/misc/scroll_pixel_snap.dart and used in LinkHoverPreviewContent + InlineBookNotePreviewContent; 6/6 pass
- (1) NOT reproduced on dev: thumb x 690-698, text right 684 (6px gap) at dpr 1/1.25/1.5 — #7500 854f29fe8 already fixed it
next: base vs branch related tests, ui_lint, merge-tree vs open PRs, BODY/VERDICT
heartbeat: 2026-12-28T08:18:18Z
update 2026-12-28T08:22:22Z: final branch fix/popup-scroll-pixel-snap-8357 @ 33cfd45f6 (pushed). Old fix/commentary-popup-scroll-8357 is OBSOLETE (it moved the settings class -> new conflict with #8046/#8156).
done: merge-tree vs 69 open PRs: no new conflict; ui_lint: 0 new; analyze/format clean
running: /tmp/runtests.sh (47 related test files, branch then base worktree /home/user/base) — re-run: flutter test -j 1 <files> on both
next: BODY.md/VERDICT.md -> prbody/8357-fix
done: prbody/8357-fix 2d1c90757 (READY, branch fix/popup-scroll-pixel-snap-8357 @ 33cfd45f6) 2026-12-28T08:35:18Z
