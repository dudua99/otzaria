claim: fix-speed74 by worker 00-B, 2027-01-01T11:23:04Z
task: speed74 perf — what is read from the disk or the database twice while a book opens. Branch perf/bookreads-0101.
instructions: notes/jan01.md sections speed43/44/45 rules + 11:10Z + speed72/73/74; FIX.md; notes/round29.md perf29 rules
2027-01-01T11:27:28Z heartbeat
base: perf/bookreads-0101 from #8678 head f56d59296 (not merged)
done so far: read speed35 (db log of real app v44: per open 3x bookRead byTitleAndCategory via findBookInRepository with includeRelations=true, 2x linksRange, isTanachBook+supportsContinuousReadingMode both call findBookCategoryPath), speed65, speed39 rejected candidate
next: exploration test with fixture db (test/helpers/seforim_fixture_db.dart) logging DbReadWorker.batched per open; then count test
2027-01-01T11:36:41Z heartbeat
findings: resolveBook (book_database_resolver.dart) loads ALL candidate repos up front; for an official book the user_books candidate runs AppPaths._writableDatabasesDirectory -> isDirectoryWritable = mkdir + write probe file with flush + delete, + exists(user_books.db). Per open: 2 probes in the real app (getBookToc, enrichHeCategories), 4 in test (also isTanachBook/supportsContinuousReadingMode without title cache). ~0.4ms each on ext4.
done so far: test commit 81e380a95 (book_database_resolver_test: databases dir not created; fails on base); fix in progress (lazy candidates in resolveBook)
next: commit fix, push wip/fix-speed74, related tests branch vs base, analyze, merge-tree, prbody
2027-01-01T11:38:03Z running: related tests (461 files importing users of book_database_resolver, list /tmp/w/rel_tests.txt = grep of test/ for package imports of the 23 lib files that import book_database_resolver.dart) on branch bbcd34db7 and on base worktree ../base74 (f56d59296): flutter test -j 2 -r expanded $(cat list) > log. ~30-60 min.
heartbeat: 2027-01-01T11:52:57Z (loop)
heartbeat: 2027-01-01T12:07:59Z (loop)
done: prbody/speed74-fix 08e385624 (2027-01-01T12:09:38Z); branch perf/bookreads-0101 @ bbcd34db7
heartbeat: 2027-01-01T12:23:02Z (loop)
