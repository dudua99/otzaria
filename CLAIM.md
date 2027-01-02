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
heartbeat: 2027-01-01T23:36:50Z
done so far: probes on wip/fix-cnttwo0101 (cnttwo0101/). dev: index built by idx_time_test in id order gives 0 in searchTextsStreamWithCounts (count() works: שלום 59452) -> rebuilding via SeforimBackend.buildLibraryIndex (CNT_BUILD=1) now. old engine 7.0.1 cargo-built; v41 Tantivy index extracted.
next: dev timings, then old timings (CNT_INDEX=<extracted index>), BODY with table + issue text
heartbeat: 2027-01-01T23:55:04Z
wip: wip/fix-cnttwo0101 a4fe30b
done so far: v41, repository level (SearchRepository.searchTextsStreamWithCounts, request = default SearchState as SearchBloc builds it): dev d568bacbf two-word counts 0.07-0.2 s, 0.9.98.3 (engine 7.0.1, index built by its own ReleaseIndexBuilderCli) 0.04-0.22 s. No minute. Restart (cancel after 30 ms / 2 s, as speed93 probe double-sent) also fast. NOTE: test/flutter_test_config sets SearchRepository.debugEngine to a fake -> probe sets it null.
next: same on v44 (download running), then real app if v44 is also fast
done: prbody/cnttwo0101-fix d75c8b7 (2027-01-02T00:08:55Z)
