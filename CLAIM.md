claim: fix-winsem30
started: 2026-12-30T23:12:12Z
worker: U1
what: winsem30 (notes/pal30.md qa3012b) three semantics branches: switch row state, commentaries handle, nav toggle name
instructions: FIX.md + notes/pal30.md section qa3012b + prbody/winreader30-fix
--- 2026-12-30T23:23:33Z
wip: wip/fix-winsem30 bc9605225 (branch a fix/switch-row-state-screen-reader: test 9d553ba6f + fix bc9605225, 7/7 pass, fails 6 on dev)
next: related suites for a; then b (PanelOpenHandle container) on wip/fix-winsem30-b, c (NavPanelToggleButton name + resize corners) on wip/fix-winsem30-c; then one Windows MSAA run before/after
--- 2026-12-30T23:27:58Z
wip: a wip/fix-winsem30 bc9605225; b wip/fix-winsem30-b bac98b690; c wip/fix-winsem30-c 4c1a68e16 (each: failing test commit + fix commit, tests pass)
next: related suites (a running), then Windows MSAA before/after run (tmp/winsem30-*) using harness from wip/fix-winreader30
