# btn-nav3 — the rest of the navigation buttons (24.12 20:55, coordinator)

Continues btn-nav and btn-nav2: prbody/btn-nav2-fix FILES.tsv / ACTIONS.tsv are the ledger; copy them and go on, do not start over.
1. Read to the end the 15 files that are marked as read only in part.
2. Probe the actions that were judged by code only: N5, N7, N8, N9, N10 (toc search field, alt structures, parallel editions, back/forward, companion, page-shape nav). N13 waits for #8046.
   Normal and weak; two launches are enough to see whether an action has a cost worth a fix; five interleaved only for a real candidate.
3. A candidate is >=20% AND >=20 ms of a real action on weak, or a very small change that removes a proven needless rebuild/read (then: weak interleaved, not worse).
4. The hunks of #8046 and of perf/side-pane-reader-rebuild-btn-nav2 stay untouched.
Rules notes/round24.md + notes/btn.md section 0. Result prbody/btn-nav3-fix. No PR, no comments.
