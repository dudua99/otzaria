claim: fix-load-reader
started: 2026-12-27T05:53:08Z worker 00-A
instructions: FIX.md + notes/load27.md (section load-reader) + notes/round24.md
wip: wip/fix-load-reader (not yet)
next: read notes/load27.md, set up env
heartbeat: 2026-12-27T05:56:01Z
done so far:
- env: flutter 3.50.1 /home/user/flutter; setup_linux_probe_env.sh done; library v44 /root/.cache/otzaria-real-library/v44-20261218123905 (no index)
- worktree /home/user/lr on upstream/dev 5d32e38bf, branch perf/reader-loads-load-reader (no commits); probe tools uncommitted from perf/action-probe-btn
- prior work NOT redone: btn-reader/2/3 (rebuilds), p24-reader (range reads at edges), btn-nav4; links = load-links (00-D), do not touch _loadInverseSourceRows
next: local SQL counter (sqlite3 pub-cache patch) + bloc harness on real v44: open/scroll 200/next section/tab switch -> LOADS.tsv
