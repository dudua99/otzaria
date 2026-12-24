READY
branches: perf/ci-ui-lint-compile-once-p24-ci @ 27e199f61 (topic A, test only) ; perf/ci-analyze-hooks-cache-p24-ci @ af4fba47e (topic B, flutter_tests.yml +8 lines). Both from upstream/dev ce68e5272, one commit each, independent (each can be its own PR).
PR titles: A "בדיקות: קומפילציה אחת של ui_lint_cli בבדיקת התהליך האמיתי (CI זול יותר)" ; B "CI: מטמון פלט ה-build hooks גם ב-job של Analyze"
BOTH files are enforcement files of the UI Baseline Guard (pr_labels.yml / ui_baseline_guard.yml list test/design_system/ui_lint_pending_test.dart and flutter_tests.yml) -> each PR needs the maintainer's label.
Gain per CI round, measured on a GitHub ubuntu-latest runner (fork run 51521426131, 3 runs each): A ~20 s in one Linux shard + ~20 s in Analyze; B ~53 s in Analyze. Together ~1.5 runner-minutes of ~160 (~1%). Honest: small. The big cost (per-file compile+start in the shards) has NO safe win found, see table.
lib/ net lines: 0. A: +20/-2 in one test file. B: +8 in flutter_tests.yml.
Tests: A 5 local runs before/after with identical 11 test names, all pass; runner 3+3 runs rc=0; mutation (ui_lint_cli --check forced to exit 0) is still caught ("Expected: <1> Actual: <0>"). B: node --test .github/scripts/*.test.cjs 354/354, pytest tool/ci 114 passed.
NOT DONE: the temporary branch tmp/p24-ci-1 could not be deleted from this session (push --delete refused by the session proxy, HTTP 403) -> coordinator please delete it. It only holds .github/workflows/tmp_p24_ci.yml on top of topic A.

## All candidates (local = 4-core/16 GB container, same as a runner but ~2.5x faster)
| candidate | before | after | verdict |
|---|---|---|---|
| `--experimental-faster-testing -j 4`, first 100 files of shard 0 | 68.1 s (median of 3) | 94.0 s (median of 3); one up-front compile of all files ~39 s, then test bodies x2 (209 s vs 103 s summed); 2 of 3 runs added a failure in reference_books_cache_install_titles_yield_test | REJECTED: slower + new flaky |
| `--experimental-faster-testing` without -j | 68.1 s | 94.4 s | REJECTED |
| `-j 3 / -j 6 / -j 8` vs `-j 4` (same 100 files) | 66.8-70.6 s | 76.4 / 66.5 / 67.3 s | REJECTED: CPU-bound, no gain |
| `dart tool/generate_search_index.dart` instead of `dart run` (shard, warm shared hook cache) | dart run 8.1 s + first flutter test 6.3 s | 0.5 s + first flutter test 13.8-14.3 s | REJECTED: hooks only move to the first flutter test, net 0 |
| same in Analyze (no hook cache) | - | `dart test` of the design tests rebuilds the hooks anyway (54 s cold) | REJECTED, net 0 -> topic B instead |
| **A** compile ui_lint_cli once in ui_lint_pending_test (3 real processes, each JIT-compiled the CLI from source) | flutter test body 21.3 s (median of 5, local); runner wall 35.0 s; dart test 22.8 s local / 27.6 s runner | body 4.3 s; runner wall 14.1 s; dart test 5.5 s / 7.4 s | ACCEPTED (-80% of the file) |
| **B** hooks_runner/shared cache in Analyze (same key as the shards) | hook steps (3 dart run + dart test design) cold 77.5 s local / 98 s runner (median of 3) | 34 s local / 44.8 s runner | ACCEPTED (-54%) |
| slow test bodies (top of shard 0+1: pdf_hidden_thumbnails 61 s, pdf_restored_search_pane 53 s, acronyms_dictionary_screen 45 s in ONE test, alt_toc_sidebar_* 30-37 s, custom_title_bar / tools_launcher_panel 26-28 s over 129/153 tests) | - | - | NOT CHANGED: PDF tests wait on the real PDF engine (palmoni5 area, runAsync polling, not useless); acronyms = real work over the full 12,000-entry dictionary (ypl's equivalence test); the rest are many ~0.2-1 s tests, no plainly useless wait found |
| bundling files into one entry point | - | - | NOT TRIED (shares static state; the note says probably not acceptable) |

Local shard 0 (595 files): wall 426 s, sum(load) 638 s, sum(body) 1035 s, top-40 files = 565 s of body. Shard 1 (596): 403 s, load 631 s, body 939 s.
