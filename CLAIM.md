claim: fix-min30
started: 2026-12-30T10:10:54Z
worker: 99-U1
instructions: FIX.md + notes/round29.md perf29 rules + notes/pal30.md section min30
plan: measure work while minimised/hidden, remove only unnoticeable sources, perf/minimised-3012, TABLE.tsv
heartbeat: 2026-12-30T10:12:26Z
done so far:
- read perf29-idle + btn-idle results (minimised 5 min: 0.09 s CPU, 0 frames on Linux)
- inventory of Timer.periodic in lib (grep), branch perf/minimised-3012 from upstream/dev bcaafd11b (local)
next: inventory of Future.delayed loops / watchers / WebView lifecycle; build Flutter 3.50.1 env
heartbeat: 2026-12-30T10:17:12Z
- Windows probe running: branch tmp/min30-1798625822 (workflow tmp_min30.yml: profile build + zone/frame/lifecycle counters, minimised 600 s, plain and with one Ticker). Delete the branch at the end.
- Linux env setup (setup_linux_probe_env.sh from perf/action-probe-btn) + library v44 in progress
next: read Windows run log (gh api actions jobs logs), Linux real run minimised 600 s with auto index default
heartbeat: 2026-12-30T10:29:02Z
- Linux profile build with counters ready (/tmp only); real run plain (minimised 600 s) running; next run with PROBE_TICKER=1
heartbeat: 2026-12-30T10:50:35Z
- Linux plain done: minimised 600 s = 0 frames (lifecycle hidden); recurring: sqlite_memory_release retry 2 s x297 (while indexing busy), session snapshot 3 s x200 (rewrites last_context.json each time while indexing), report flush 5 min
- Linux ticker run + Windows run in progress
heartbeat: 2026-12-30T11:06:56Z
- FOUND (Windows job 1, deleted branch): minimise = lifecycle inactive (never hidden), view stays 1008x711, one Ticker = ~63 fps while minimised, CPU 317 s / 600 s (53% core) vs visible 0.56 s/60 s. Cause: window_manager returns 0 on WM_SIZE SIZE_MINIMIZED (fe6ee34 upstream), engine never sees the view hidden.
wip: wip/fix-min30 223e606c1 (test 6b27c2140 + runner fix 223e606c1: ProcessExternalWindowMessage for the view on WM_SIZE min/restore/max + WM_SHOWWINDOW)
- Windows job 2 running: tmp/min30-1798628804 (integration test fix vs dev + counters after fix)
next: read job 2 log, then related tests/analyze, BODY/VERDICT/TABLE, delete tmp branch
heartbeat: 2026-12-30T11:22:46Z
- related tests (7 files reading runner source): branch 100 pass / dev 100 pass; ui_lint clean; merge-tree vs 84 open PRs: no new conflict
- Windows job 2 (run 52737070439) in profile build/phases
heartbeat: 2026-12-30T11:52:57Z
- Windows job 2: fix verified in the real app: minimised = hidden, 0 frames, ticker 1.1 s CPU / 300 s (dev 317.6 s / 600 s); restore = resumed, frames back, view size kept
- final branch (local) perf/minimised-3012-final @ 1a6e5a3ed (test 685e8d689 with framePolicy fullyLive + fix); job 3 tmp/min30-1798631306 runs the integration test dev vs fix
- tmp branches cannot be deleted from here (git push --delete and API both 403): tmp/min30-1798625822, -1798628804, -1798631306
heartbeat: 2026-12-30T12:05:42Z
- job 3: test on dev FAILS (lifecycle never hidden), on fix the hidden + framesEnabled=false checks PASS but the frame count is driven by the test binding itself -> test now checks lifecycle + framesEnabled only; final local branch @ 574229d45; job 4 tmp/min30-1798632334 reruns
next: read job 4, push fix/perf branch perf/minimised-3012 (final history) + prbody/min30-fix
done: prbody/min30-fix 1e4fba0 (READY, branch perf/minimised-3012 @ 574229d45) 2026-12-30T12:18:40Z
- job 4: integration test dev FAIL (never hidden), fix PASS x2
- left for the coordinator: delete tmp/min30-1798625822 tmp/min30-1798628804 tmp/min30-1798631306 tmp/min30-1798632334 (403 here)
