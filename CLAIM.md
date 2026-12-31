claim speed31b
start: 2026-12-31T13:52:56Z
worker: 00-F
instructions: WORKER.md + notes/dec31.md sections speed31 + speed31b + notes/round29.md perf29 rules
wip: wip/fix-speed31b (pushed with the scenario)
done so far:
- read prior scouts of this scope: btn-library, btn-findref, btn-tabs, btn-tabs2, p24-findref, perf29-find, perf30-first2, speed31 (all: nothing / below bar except library single-click 300 ms double-tap = MAINTAINER DECISION, and find-ref _matchBook 5%)
- env: setup_linux_probe_env.sh done, flutter 3.50.1 at /home/user/flutter, library v44 fetch_real_library.sh --with-index running
- scenario speed31b_test.dart (library open/back/filter letter-by-letter, find-ref letter-by-letter short+long, book open from library row, close tab 15 / 3) in wip
next: python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile in /home/user/work/dev (upstream/dev aa70ad07f + probe overlay from perf/action-probe-btn @ f1509e686 + measure31/action_probe_quiet.patch), then run_action_probe.sh normal+weak --runs 3 --count-builds
heartbeat: 2026-12-31T13:57:52Z
heartbeat: 2026-12-31T14:13:43Z (loop, build+probe running: /home/user/work/run1.sh)
