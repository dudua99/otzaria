load-reader local tools (never committed to an app branch)
- sqlite3-ledger.patch: apply to ~/.pub-cache/hosted/pub.dev/sqlite3-3.9.3/lib/src/implementation/statement.dart; with LEDGER_DIR set every select/execute (all isolates) is written to $LEDGER_DIR/sql-<pid>-<isolate>.tsv: epoch_us, isolate, kind, us, rows, sql
- load_reader_test.dart: copy to integration_test/action_probe/ (with tool/perf_probe + integration_test from perf/action-probe-btn); writes marks.tsv to $LEDGER_DIR
- run: LEDGER_DIR=/x tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/load_reader_test.dart --cpu normal --data real --runs 1 --warm 1 --out /x/n.tsv
