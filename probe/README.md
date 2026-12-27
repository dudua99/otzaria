Local ledger probe for load-launch (never committed to a branch):
- lib/ledger_probe.dart (untracked) + app-hooks.diff (main.dart runZoned timers/http/bloc observer + REVEAL mark; db_read_worker request timing)
- sqlite3 3.9.3 in ~/.pub-cache patched (sqlite3-3.9.3.diff + _ledger.dart in lib/src/implementation): every statement of every isolate -> $LEDGER_DIR/sql-*.tsv
- run with LEDGER_DIR=<dir>; files: app-<pid>-main.tsv, sql-<pid>-<isolate>-*.tsv
