claim fix-8367b
started: 2026-12-28T08:53:58Z
worker: 00-W1
instructions: WORKER.md + FIX.md + notes/new28.md section 8367b (+ prbody/8367-fix)
wip: wip/fix-8367b (not yet)
next: read prbody/8367-fix, set up Flutter + v44 index + unofficial DB, measure user index size/files

2026-12-28T09:14:33Z progress
wip: wip/fix-8367b 2fe26ff
done so far:
- exact report DB fetched: Otzarya-Unofficial-Books db-v58 (3,378 books, 1.65 GB), dumped to text (3.48 GB), see NOTES.md on wip
- probe_8367b_test.dart drives SeforimBackend.indexWriter (real user index writer) with IndexCommitPolicy; 40-book smoke ok
running: full run PROBE_OPTIMIZE=0 PROBE_CHANGE=20 (log ~/runs/u_noopt.log)
next: OPT=1 run, economy run, Windows unlink-of-mapped-file simulation (LD_PRELOAD), removeForeignIndex path
heartbeat: 2026-12-28T09:36:45Z (loop)
heartbeat: 2026-12-28T09:51:49Z (loop)

done: prbody/8367b-fix dfbab8f (NOT READY, NEEDS REPORT); wip/fix-8367b 7ff458a
