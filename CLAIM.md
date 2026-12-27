claim: fix-load-pageshape
time: 2026-12-27T14:52:52Z
worker: 00-F
plan: measure page-shape view loads (open, page turn, commentary change, font change, back to regular, 2 tabs one hidden); fix best 1-2 over threshold
instructions: FIX.md + notes/round24.md + notes/load27.md + QUEUE row load-pageshape
wip: wip/fix-load-pageshape (not yet)
next: read notes/load27.md, btn-* VERDICTs of page-shape area
heartbeat: 2026-12-27T14:57:50Z
done so far:
- read load27.md, round24.md, prbody/btn-comm2-fix (column change E1-E3, D), 8176/re8253b/re8253c (opening = covered, do NOT redo)
- env: flutter 3.50.1 /opt/flutter, v44 db at /root/.local/share/otzaria/books/seforim.db (indexes ok), action probe harness from origin/perf/action-probe-btn copied untracked
- scope left for this unit: page turn/scroll sync of panes, font change, back to regular view, two page-shape tabs one hidden, reads for commentaries not shown
next: setup_linux_probe_env.sh running, then build profile probe with page-shape scenario
