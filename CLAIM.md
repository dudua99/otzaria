claim: fix-btn-comm
time: 2026-12-24T09:31:17Z
worker: 99-U1
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-comm) + prbody/btn-harness-fix
wip: none yet
next: read notes, set up flutter, run harness on reader area
wip: wip/fix-btn-comm (not yet)
heartbeat: 2026-12-24T09:32:38Z
done so far:
- worktree from upstream/dev b872addec, probe files from origin/perf/action-probe-btn copied uncommitted
- env setup / flutter 3.50.1 / fetch_real_library --with-index running in background
- reading: target_line_links_service.dart, panel_anchor_links.dart (each panel item prefetches its own target-line links: N queries per line change)
next: ledgers FILES.tsv/ACTIONS.tsv; probe scenario for commentary actions (open panel, line change, choose commentator fix)
