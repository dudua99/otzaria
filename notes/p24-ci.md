# p24-ci — make one CI round cheaper (rules: notes/round24.md; CI only, nothing in lib/)

Why: 171 full rounds ran in 30 hours, ~160 runner-minutes each (measured 24.12 from the job list). PRs that are approved wait for hours only because the runners are busy. Tests must NOT be dropped, skipped or made less reliable; the point is only the waste around them.

Measured (median of recent green rounds), workflow `.github/workflows/flutter_tests.yml`:
- 5 Linux shards × ~20 min = ~100 min. In each: `flutter test -j 4` over ~600 of 3,002 files ≈ 1,050–1,160 s ≈ 1.75 s of wall time PER FILE although most files test pure logic → the cost is compiling + starting a tester for each file, not the tests.
- `Generate settings search index` ≈ 50 s in 6 jobs (100+ s when the native-hooks cache is missing). `dart run` starts the native build hooks; the generator itself takes ~1 s (the next step, `generate_settings_l10n.dart`, takes 1 s). `tool/ui_lint_cli.dart` is started with plain `dart tool/…`, which runs no hooks.
- Test (Windows) ~22 min: 1,097 s for `flutter test -j 4 test/core/ test/tabs/ …`, which already ran on Linux; Setup Flutter there 110–170 s.

## Do
1. Reproduce the per-file cost here: the same ~100 files of one shard with `-j 4` (as in CI), 3 runs; then find where the time goes (compile vs. tester start vs. test bodies: `flutter test -v` / `--file-reporter json` timestamps / `/usr/bin/time`).
2. Try the ways that keep EVERY FILE ISOLATED, on the same files, then on a whole shard list (`dart tool/ci/test_shards.dart <i> 5`):
   a. `flutter test --experimental-faster-testing` (hidden flag: one compilation, each file in its own light engine/isolate). Check it in the Flutter revision that CI pins (3.50.2-0.0.pre-9, tool/ci/setup_flutter_sdk.py): native assets (engine, sqlite3, shaper), `flutter_test_config.dart`, `@TestOn`/`@Tags`/timeouts, the JSON reporter's suite paths (the retry step parses them), exit code on a failing test, on a load error, on a hang, memory use on a 4-core/16 GB runner.
   b. other values of -j, precompiled kernel, a warm incremental compiler: measure, don't assume.
   c. bundling several files into one entry point only if a and b fail: this shares static state between files, so you must show how you prevent it. Probably not acceptable; report the number only.
   Compare the results test by test (names + status), not only the totals: ≥3 whole runs without a new flaky test.
3. Replace `dart run tool/generate_search_index.dart` by a start without the hooks, if the script really needs no native asset. Verify in a clean checkout (no .dart_tool/hooks_runner), and that `flutter test` afterwards doesn't lose what it gained (measure the first test's start time).
4. The slowest 40 test files by body time: real timers, `Future.delayed`, polling, building big fixtures for each test. List them with seconds; fix only the ones where the wait is plainly useless (fake async) and the assertion stays as strict as before. (`tool/ci/test_timings.json` has the recorded times.)

## Limits
- `flutter_tests.yml` is an enforcement file of the UI Baseline Guard: a PR that changes it needs a maintainer's label, so keep that change to a few lines, separate from anything else. If the gain is possible from `tool/ci/*` alone, prefer that.
- The other workflow tests (`.github/scripts/*.test.cjs`, `tool/ci/test_*.py`) must pass; they run on Linux.
- Try the final version for real in the fork: push a branch `tmp/p24-ci-<n>` with a small temporary workflow (`on: push`, only 1–2 shards) and compare the runner's minutes; delete the branch afterwards. Don't run the whole matrix again and again: the runners are shared.

Result prbody/p24-ci-fix as in round24.md: a table (what, seconds before → after, per round), the exact diff per topic (one branch per topic, so that each can become its own PR), risks. READY only for what was run ≥3 times with identical test results.

## 24.12 12:58 — third part for the same PR: a stuck Android emulator holds a runner for 90 minutes and ends red
Run 51542623809 (PR #8161), job "Engine SQLite (Android emulator)": APK built and installed in 3.3 s at 09:26:57Z, then not one line of output until the job
timeout at 10:47Z (`--timeout 10m` covers a running test only, not the connection to the app). Not our code: the same job passes on all other branches.
Add when the PR is prepared: a limit on the `flutter test`/`flutter drive` command after the build (coreutils `timeout`, about 3× the normal time of that job) and ONE
repeat only when the output shows no test result at all ("Installing build/app/…apk" was the last line); a test that ran and failed is never
repeated. Same wrapper for the five workflows that use android-emulator-runner (check that #8115 does not already do it).
