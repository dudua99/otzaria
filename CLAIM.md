claim: fix-engcheck108 (worker 99-U7)
time: 2026-12-31T00:44:34Z
instructions: notes/pal30.md section engcheck108 + prbody/idxsize8533-fix recipe
next: read idxsize8533 recipe, build engine v0.3.5 + 6ff4dc32, measure rows 1-4
heartbeat: 2026-12-31T00:46:16Z
done so far: recipe = wip/fix-idxsize8533 (idxsize.dart, corpus.py, orphans.py); engine cloned, worktrees v0.3.5 + 6ff4dc32 building (cargo build --release -p seforim-engine); seforim.db v41 downloading
next: corpus 10000 pages, v0.3.5 orphan index (FLUSH_MB=4, close+reopen without wait), then rows 2-4 with 6ff4dc32, 20 queries, many rounds (>=20 orphan segments)

takeover: 2026-12-31T07:53:45Z from 63323aa (worker 00-A)
instructions: notes/pal30.md section engcheck108 + prbody/idxsize8533-fix recipe (wip/fix-idxsize8533)
next: no wip of previous run; start from scratch: build engine v0.3.5 + 6ff4dc32, corpus, rows 1-4
progress 2026-12-31T07:59:36Z (00-A):
wip: wip/fix-engcheck108 cd65b33 (scripts + NOTES.md)
done so far: corpus 10000 pages from v41; engine worktrees v0.3.5 + 6ff4dc32 building with --no-default-features --features onnx
next: mk108.dart with v0.3.5 (25 rounds, FLUSH_MB=4) -> row 1; copy folder 4x; rows108 search / writer / merge with 6ff; clean index with 6ff (1 round, clean) for query comparison
heartbeat: 2026-12-31T08:11:49Z (loop, 00-A)
progress 2026-12-31T08:16:11Z (00-A): wip 0e38aa7
done: both engines built; finding: orphans accumulate only across PROCESS restarts (one process per round, rounds.sh); in one process each round cleans the previous ones. Row-1 folder being made: /tmp/w/r2 by rounds.sh 25 (log mk2.log in wip)
next: copy r2 x3, rows108 merge/writer/search with 6ff native; clean index (6ff, mk108 1 round clean) + query comparison
