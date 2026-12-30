claim fix-all8440
time: 2026-12-30T14:31:10Z
worker: 99-U7
what: measure cost of showing all results for PR #8440 (notes/pal30.md section all8440)
instructions: WORKER.md + notes/pal30.md all8440
---
2026-12-30T14:36:29Z progress
wip: wip/fix-all8440 (measurement branch on PR #8440 head 6415911fa)
done so far: library v44 seforim.db downloaded+verified (~/.cache/otzaria-real-library, fetch_real_library.sh of perf/action-probe-btn); Flutter 3.50.1; index download running.
next: A = hit distribution over all books (Dart test, app cleanLineForSearch + buildLiteralPattern, substring = default in-book whole-word false); B = real TextBookSearchView widget test with limits via --dart-define INBOOK_LIMIT.
---
2026-12-30T14:56:35Z progress
wip: wip/fix-all8440 680895441
done so far: A finished (test/all8440/data/s?.tsv.gz + analyze.py; 168,914 pairs). Index of v44 built for the new engine with test/all8440/idx_build_test.dart (IDX_DB IDX_DIR) into /root/a8440/index/library (~12 min).
next: B = flutter test test/all8440/cost_test.dart --dart-define=INBOOK_LIMIT=<1000|3000|5000|10000|100000000> with A8440_LIBDIR A8440_INDEX=/root/a8440/index A8440_OUT; normal, then taskset -c 0,1 for weak.
