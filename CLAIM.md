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
progress 2026-12-28T18:12:32Z:
wip: wip/re-8384 bb5176611 (merge dev 5e30d4d3f + test 68b48a03d + fix bb5176611: ContentDirectionality around flyout content in title_bar_flyout_dock.dart)
done so far:
- test fails on 5e30d4d3f (colon 270.9 > 256.6), passes with fix; title_bar_flyout+workspaces_view+chrome_direction 48/48
- test/navigation+history+bookmarks+workspaces: branch +1270 ~1 -1, base +1269 ~1 -1 (same root-only checkLibraryIsEmpty #1483)
- flutter analyze clean, format clean, ui_lint 0 new; merge-tree of the other 15 PRs vs wip/re-8384 clean
- 8349 + 8079 l10n regen on merge: identical
next: real shots per notes/linuxshots/SHOTS.md (English UI, history flyout, dev vs wip/re-8384) -> qa-shots/re8384-real; then prbody/merge8306-qa
done: prbody/merge8306-qa 85d1aa9a7 (2026-12-28T18:24:37Z); wip/re-8384 bb5176611; qa-shots/re8384-real 77d467de7
