claim: fix-speed74 by worker 00-B, 2027-01-01T11:23:04Z
task: speed74 perf — what is read from the disk or the database twice while a book opens. Branch perf/bookreads-0101.
instructions: notes/jan01.md sections speed43/44/45 rules + 11:10Z + speed72/73/74; FIX.md; notes/round29.md perf29 rules
2027-01-01T11:27:28Z heartbeat
base: perf/bookreads-0101 from #8678 head f56d59296 (not merged)
done so far: read speed35 (db log of real app v44: per open 3x bookRead byTitleAndCategory via findBookInRepository with includeRelations=true, 2x linksRange, isTanachBook+supportsContinuousReadingMode both call findBookCategoryPath), speed65, speed39 rejected candidate
next: exploration test with fixture db (test/helpers/seforim_fixture_db.dart) logging DbReadWorker.batched per open; then count test
