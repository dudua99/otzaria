claim: fix-speed48 by worker 00-B (started 2027-01-01T01:14Z)
instructions: WORKER.md + FIX.md + notes/jan01.md section speed46/47/48 + notes/round29.md perf29 rules
wip: wip/fix-speed48 (not yet)
done so far:
- read older tables: p24-startup, start33 (tools reused from wip/fix-start33 probe/), perf30-first2, speed31b, speed36, speed43
- setup running: probe env (setup_linux_probe_env.sh of wip/fix-start33), library v44 + v45 download, flutter 3.50.1 pub get
next: build linux profile/release on upstream/dev 23f98fdfd with probe/apply.py, measure warm start v44 vs start after replacing seforim.db with v45 (and with a fresh copy of v44)
heartbeat: 2027-01-01T01:16:52Z
