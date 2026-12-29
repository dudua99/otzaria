claim: fix-split29f
time: 2026-12-29T17:20:12Z
worker: 99-U9
what: split29f refactor per notes/round29.md (split29 rules), branch refactor/split-f-2912
instructions: notes/round29.md + FIX.md
wip: wip/fix-split29f (none yet)
next: read round29.md, start splitting
heartbeat: 2026-12-29T17:29:57Z
wip: wip/fix-split29f 11d72e077
done so far: 5 extraction commits (dictionary_entries, keyed_semantic_host, alt_toc_flat_match, find_ref_db_worker part, section_title_link). dev full suite running in worktree (flutter test -j 2 -r expanded > full_base.log)
next: providers (decide), split_check, ref counts, full suite on branch, Xvfb run, TABLE.tsv
heartbeat: 2026-12-29T17:31:59Z — full suites running: dev in /home/user/base (full_base.log), branch in checkout (full_branch.log); re-run: flutter test -j 2 -r expanded
done: split_check (only show-list reflow + rename), ref counts equal, flutter analyze clean, ui_lint ok
heartbeat: 2026-12-29T17:38:07Z — local full suites too slow (3040 files at ~13 files/min) -> killed; full suite on fork Actions: run 52576215425 branch tmp/split29f-suite-1798565690 (workflow tmp_split29f.yml, dev+branch x 5 shards). Xvfb smoke build running locally (integration_test/smoke_split29f_test.dart, not committed).
branch pushed: refactor/split-f-2912 11d72e077
done: prbody/split29f-fix 8c7b6bc (2026-12-29T18:00:16Z); branch refactor/split-f-2912 ba0d7811e
