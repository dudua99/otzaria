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
