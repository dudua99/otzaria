claim: perf30-mem at 2026-12-30T00:40:48Z by worker 99-U9
what: memory with many tabs (notes/new29d.md section perf30-mem, notes/round29.md perf29 rules)
instructions: WORKER.md + notes/round29.md + notes/new29d.md perf30 + btn-areas.md + perf-avoid-files.md
wip: wip/fix-perf30-mem (none yet)
env: Linux build env already set up in this container (Flutter 3.50.1, WPE, library v44)
next: read rules, write probe
progress 2026-12-30T00:42:51Z: probe integration_test/mem30_test.dart (to be pushed to wip/fix-perf30-mem), PDFs generated with playwright chromium (gen.js). Running smoke in profile: flutter drive --profile -d linux --driver=test_driver/integration_test.dart --target=integration_test/mem30_test.dart --dart-define=MEM_OUT=... --dart-define=CYCLES=2 --dart-define=WAIT_MIN=0
next: full run CYCLES=20 WAIT_MIN=5, analyze heap.jsonl
progress 2026-12-30T00:59:32Z: smoke OK (profile, dev bcaafd11b): launch rss 1076 MB / main heap 170; 18 tabs opened rss 1497 / heap 294; visited 1571/299; closed all but one 1405/193. NOTE: in flutter drive --profile a failing test body is reported as "All tests passed" -> the probe logs BODY FAILED.
running: full run CYCLES=20 WAIT_MIN=5 -> /tmp/w/mem_full (same flutter drive command). wip/fix-perf30-mem has the probe.
next: analyze heap.jsonl (isolate heaps, classes that stay, growth per cycle), retaining paths
heartbeat: 2026-12-30T01:14:34Z (loop)
progress 2026-12-30T01:27:13Z: full run done (wip b928b0559b114939affa582adc298ca0fe9af193): Dart heap flat over 20 cycles (-0.17 MB/cycle), RSS +24.5 MB/cycle, plateau ~cycle 14; malloc_trim frees 142 MB after closing 17 tabs, only 52 MB at cycle 16. Running variants pdf/shape/text (bash /tmp/w/variants.sh, VARIANT dart-define).
next: attribute native growth to a tab kind, write prbody/perf30-mem-fix with TABLE.tsv
heartbeat: 2026-12-30T01:29:37Z (loop)
heartbeat: 2026-12-30T01:44:40Z (loop)
done: prbody/perf30-mem-fix 494ab84de54e3da1acc7e6fb304f38a170034ecc (2026-12-30T01:50:28Z)
