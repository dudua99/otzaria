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
