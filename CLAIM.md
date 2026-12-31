claim: fix-split31a
time: 2026-12-31T12:40:57Z
worker: 00-A
what: split lib/migration/database/repository/seforim_repository.dart (4237 lines) by subject, move only
instructions: notes/dec31.md section split31 + notes/round29.md split29 rules
wip: wip/fix-split31a (not yet)
next: read the file, plan subjects
progress 2026-12-31T12:44:56Z: wip: wip/fix-split31a ddc7a7977 (5 commits, one per new part file: toc_cache_entries, alt_toc_lookup, toc_book_cache, commentators_for_reference, toc_reference_lookup). main file 4237 -> 2364; class body left as is (public methods overridden by test subclasses/Fakes; extension = static dispatch). analyze of the folder clean after each commit.
running: full flutter test -j 2 on branch (/home/user/otzaria -> /tmp/full_b.log) and dev aa70ad07f (/home/user/base -> /tmp/full_a.log)
next: split_check.py, name counts, flutter analyze whole, ui_lint, Xvfb start, open-PR check, TABLE.tsv, prbody
progress 2026-12-31T12:57:46Z: proofs 1-3 done: split_check OK (MISSING 0, ADDED code 0, names 17->17), ref counts equal (22 names), flutter analyze whole clean, format clean, ui_lint exit 0. TABLE.tsv drafted. Linux env ready (apt+WPE+lunar libs+libjpeg62, library v41 hashes ok). App start harness /home/user/app/integration_test/start_split31a_test.dart (local only: app.main + findRefs on 7 queries).
running: full suites (/tmp/full_b.log, /tmp/full_a.log), app build+run (/tmp/claude-0/env/run.log)
next: compare suite counts, check run log (0 FLUTTER ERROR), open PR conflict re-check, write prbody/split31a-fix
heartbeat: 2026-12-31T12:59:59Z (loop)
heartbeat: 2026-12-31T13:15:01Z (loop)
progress 2026-12-31T13:15:56Z: app start proof DONE (Linux Xvfb, library v41): branch ddc7a7977 and dev aa70ad07f same 7 find-ref results (ברכות ב 96, רמב"ם שבת פרק א 1, שו"ע או"ח סימן א 100, בראשית א א 21, רש"י ברכות ב. 3, משנה ברורה סימן א 100, שו"ת רעק"א סימן א 2), exit 0, 0 exceptions (first branch run had only post-teardown index-build errors, gone on rerun).
full suite: parallel runs were too slow; first 513 files done on both with identical 7 failures (root/env). Running the remaining 2587 files on branch only: /tmp/chunk_0[0-3] -> /tmp/chunk_*.log, summary /tmp/chunks_summary.txt (script /tmp/claude-0/env/chunks.sh); then run the branch-failing files on dev.
heartbeat: 2026-12-31T13:30:04Z (loop)
progress 2026-12-31T13:38:43Z: chunk_00 done (+9837 ~56 -6, all permission/root). Failing files (9) on dev vs branch -j1: both 333/3/13, same names. open PRs (64): none touches lib/migration/database/repository, no new conflict. BODY drafted (/tmp/claude-0/out).
next: chunks 01-03, then their failing files on dev, then push prbody/split31a-fix (BODY, VERDICT, TABLE.tsv)
heartbeat: 2026-12-31T13:45:06Z (loop)
heartbeat: 2026-12-31T14:00:09Z (loop)
done: prbody/split31a-fix 4fb9c5d (branch refactor/split31-a @ ddc7a7977) 2026-12-31T14:09:12Z
