# btn-search3 WIP (99-U9)
Section C finding (code): the search engine (otzaria_search_engine 7.6.2, rust/src) never lowers the priority of its indexing threads
(no setpriority/SetThreadPriority/nice anywhere); economy mode (automatic on <=4 cores) only cuts preparation to 1 book worker / 1 cpu thread
and smaller buffers. lib/indexing yields to the UI only by awaiting endOfFrame between books (indexing_yield.dart).
Experiment: weak probe, scroll ברכות 800 lines (harness/s3_scroll_test.dart), A = with the prebuilt index (no indexing),
B = without index (startup indexing runs), C = B with the engine's threads reniced to 19 (simulates low priority).
