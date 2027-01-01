claim: 2027-01-01T23:13:12Z
worker: 00-B
what: cnttwo0101 scout (count of two-word search, compare 0.9.98.3, engine issues)
instructions: FIX.md + notes/jan01.md section cnttwo0101
wip: -
done so far: -
next: read speed93 wip tools, check engine issues
heartbeat: 2027-01-01T23:25:10Z
done so far: engine issues checked (Otzaria/SeforimSearchEngine via search API; KleiKodesh repo not reachable): no issue on two-word count time (#72,#89,#106,#110 read). Library v41 at /work/lib; dev d568bacbf worktree /work/new (flutter 3.50.4); libzstandard_linux_plugin.so -> system libzstd via LD_LIBRARY_PATH; full new index build via prbody/idxtime0101-fix idx_time_test.dart running.
next: timing probe (SearchRepository.searchTextsStreamWithCounts, default request) on dev new index and on 0.9.98.3 with the v41 release Tantivy index
