claim: qa-merge8306
time: 2026-12-28T17:54:09Z
worker: 00-F
instructions: WORKER.md 2a + QA.md + notes/new28.md section merge8306
plan: independent re-check of prbody/merge8306-fix: merge-tree of the 16 PRs on dev 6e2933a3e, analyze, semantic review of each PR diff vs what #8306 moved (behaviour the new panels should also get)
wip: none yet
next: setup flutter
progress 2026-12-28T18:03:01Z:
done so far:
- 16 PRs merge-tree clean on dev 6e2933a3e (dev unchanged)
- 8382: the new page-size book preview (#8306) uses LinkHoverPreviewContent -> gets ScrollPixelSnap of 8382 automatically
- FOUND: #8306 moved history/bookmarks/workspaces from RTL dialogs to TitleBarFlyoutDock, which sits under ChromeDirectionality (main_window_screen ~3895) WITHOUT ContentDirectionality (side panels have it, side_panel_host.dart:43-49). English UI: flyout rows are LTR, final colon of a Hebrew title jumps (probe test on dev+pr/8384: colon 270.9 > letters max 256.6). 8384 BODY says those dialogs stay RTL -> stale.
next: wip/re-8384 = merge dev into pr/8384 + failing test in title_bar_flyout_test (English) + ContentDirectionality around flyout content; then rest of semantic review
