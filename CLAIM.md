claim: fix-load-launch
start: 2026-12-27T05:42Z by worker 00-C
instructions: notes/load27.md (section load-launch) + notes/round24.md + notes/btn.md
wip: wip/fix-load-launch 5803a97 (probe/: local ledger instrumentation, never committed)
done so far:
- env: tool/perf_probe/setup_linux_probe_env.sh done; library v44 + index in /root/.cache/otzaria-real-library; flutter 3.50.1 /home/user/flutter
- worktree /home/user/ll on upstream/dev 5d32e38bf, branch perf/launch-loads-load-launch (no commits yet)
- probe: sqlite3 3.9.3 pub-cache patched (every statement of every isolate -> LEDGER_DIR/sql-*.tsv), app ledger (timers zone, http findProxy, bloc observer, DbReadWorker request timing, REVEAL mark)
- seed: test/_ledger_seed_test.dart (local) -> 15 text + 2 pdf + search tab tabs_json
- prior work NOT to redo: p24-startup (session read twice), btn-launch/btn-launch2 (nav buttons), p24-firstsearch
next: profile build (running, flutter build linux --profile --no-pub --dart-define=SENTRY_DSN=), seed user_state.db window_sessions, run app 60s after REVEAL normal x3 + weak, build LOADS.tsv
