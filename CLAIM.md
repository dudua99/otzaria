claim fix-7963b
time: 2026-12-21T21:28:34Z
worker: 99-U9
instructions: FIX.md + notes/7963b.md + prbody/7963-fix + notes/in/7963.md
doing: find-ref order changes after typing, 2nd attempt with preceding steps (prefs), library v44
next: read notes + prbody/7963-fix
heartbeat: 2026-12-21T21:30:42Z
done so far:
- env: Ubuntu 24.04 native, deps per SHOTS.md (script /tmp/w/sh/setup.sh, WPE-OK), v44 DB in ~/.local/share/otzaria/books (no index, autoUpdateIndex off)
- harness integration_test/probe_7963b_test.dart (local only; SCEN=a/b/c per notes/7963b.md) on dev a1ec75174
next: build+run SCEN=a, b, c; record states
heartbeat: 2026-12-21T21:45:44Z (loop) real-app probe runs
done: prbody/7963b-fix 0502ac35a (NOT READY: not reproduced in 4 real-app runs a/a2/b/c on dev a1ec75174 v44) 2026-12-21T21:53:00Z
