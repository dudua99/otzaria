# btn-search3 WIP (99-U9)
Section C finding (code): the search engine (otzaria_search_engine 7.6.2, rust/src) never lowers the priority of its indexing threads
(no setpriority/SetThreadPriority/nice anywhere); economy mode (automatic on <=4 cores) only cuts preparation to 1 book worker / 1 cpu thread
and smaller buffers. lib/indexing yields to the UI only by awaiting endOfFrame between books (indexing_yield.dart).
Experiment: weak probe, scroll ברכות 800 lines (harness/s3_scroll_test.dart), A = with the prebuilt index (no indexing),
B = without index (startup indexing runs), C = B with the engine's threads reniced to 19 (simulates low priority).

## First numbers (weak, 1 launch each, 800 lines of ברכות, probe 68c650bb3, dev 321f6da86)
A (index present): content (scroll duration) 20,228 ms, ui_cpu 5,737, max_build 196
B (startup indexing running, 4->105 of 8,372 books during the scroll): content 36,093 / 36,892 ms (+79%), ui_cpu 4,879 / 5,122
Threads in 81 s of B (CPU s): thrd-tantivy-in 8.8, otzaria (UI+platform) 8.4, otzaria-prepare 3.3, DartWorker 0.7 (llvmpipe outside the quota).
=> the engine's indexing threads take more of the weak core than the UI. All at nice 0 (Mesa's otzaria:disk$N are nice 19).
Series running: bin/series.sh (B/C interleaved x5, A x3; C = renice.sh sets the engine threads to nice 19).
