claim: speed39 (fix-speed39) by worker 00-B at 2026-12-31T22:23:26Z
instructions: WORKER.md + notes/dec31.md section speed39/speed40 + notes/round29.md perf29 rules
plan: personal notes and highlights: opening the notes tab with 2,000 notes, adding and deleting one; counts of builds/DB reads before/after; branch perf/notes-3112
wip: wip/fix-speed39 cf7cb016d (base upstream/dev 0cb9cc1b4)
done so far (2026-12-31T22:36:50Z):
- f6a837f1b count test test/personal_notes/bloc/personal_notes_own_write_read_test.dart (fails on dev: 1 stored read after add/delete)
- cf7cb016d fix: DB tags lists from loadNotes with revision; bloc skips the compare read when the shown list is current
- measured (harness test/zz_local/notes_scale_test.dart, 2000 notes, taskset -c 0): add 119->74 ms, delete 108->65 ms (median settled)
next: related tests branch vs base, analyze, ui_lint, merge-tree open PRs, then look at opening the notes tab (double read in service.loadNotes)
