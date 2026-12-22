QA 7783c (99-U8, 22.12): cost of optimize after add-only runs. Machine: cloud Linux, 4 cores, 15GB. Index: v41 release (8 segments, 7.93M docs), engine 7.6.2.
Harness qa7783_test.dart (put under test/perf/ of the app checkout): MODE=daily (1 book/run + commit + optimize; NOOPT=1 = dev behaviour), MODE=build (BATCH books x COMMITS commits from the attached DB), MODE=opt (optimize, SEARCH=1 runs a prefix count 300ms after optimize starts), MODE=optkill.
Attached DB = hardlink of seforim.db as /opt/dl/attached-unoff.db; books list att_books.json from wip/7783c.
Scripts: runqa.sh, runqa2.sh (2 cores via taskset -c 0,1; kill -9 8s into optimize). Logs in logs/.
