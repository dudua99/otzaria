claim: perf30-mem at 2026-12-30T00:40:48Z by worker 99-U9
what: memory with many tabs (notes/new29d.md section perf30-mem, notes/round29.md perf29 rules)
instructions: WORKER.md + notes/round29.md + notes/new29d.md perf30 + btn-areas.md + perf-avoid-files.md
wip: wip/fix-perf30-mem (none yet)
env: Linux build env already set up in this container (Flutter 3.50.1, WPE, library v44)
next: read rules, write probe
progress 2026-12-30T00:42:51Z: probe integration_test/mem30_test.dart (to be pushed to wip/fix-perf30-mem), PDFs generated with playwright chromium (gen.js). Running smoke in profile: flutter drive --profile -d linux --driver=test_driver/integration_test.dart --target=integration_test/mem30_test.dart --dart-define=MEM_OUT=... --dart-define=CYCLES=2 --dart-define=WAIT_MIN=0
next: full run CYCLES=20 WAIT_MIN=5, analyze heap.jsonl
