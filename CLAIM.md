claim: fix-7994 by worker 99-U8 at 2026-12-21T19:08Z
heartbeat: 2026-12-21T18:30:57Z
instructions: FIX.md + notes/7994.md + notes/in/7994.md
wip: wip/fix-7994 475403dbb
done so far:
- FOUND: f513ca725 (ypl, #5165 "השלוש נקודות כאן מיותרות") removed the dots ON PURPOSE in toc_navigator + test asserting no dots → direction = NO dots everywhere (not the note's "with ...")
- test 135cbf4fb fails on dev (alt_toc_sidebar_search_test); fix 475403dbb: NavPanelSearchDelegate.headingsHint used by 4 tabs
next: suites (42 files) branch vs base, ui_lint, merge-tree, prbody
done: prbody/7994-fix 13ed00638adfab0c128dc2f064459ee84673893c (branch fix/toc-search-hint-ellipsis-7994 @ 475403dbb2879f13dde4d1b38d9c3b488362f8ce) 2026-12-21T18:46:20Z
