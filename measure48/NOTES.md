# speed48 measurement notes
Base: upstream/dev 23f98fdfd. Tools from wip/fix-start33 probe/ (apply.py adds the local StartupTimeline/probe hooks, never committed to an app branch),
plus db_read_worker_probe.diff (every DbReadWorker request as an event with caller).
fetch_real_library.sh: schema8 for v45 (v45-20261229144852), schema7 for v44 (v44-20261218123905).
Build: measure48/build.sh <worktree> (flutter build linux --profile).
