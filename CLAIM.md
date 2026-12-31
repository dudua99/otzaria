claim: 2026-12-31T09:23:14Z
worker: 00-B
what: eng6351s: real screenshots per notes/dec31.md section eng6351s
instructions: WORKER.md + notes/dec31.md section eng6351s + notes/linuxshots/SHOTS.md; shot list = REAL SHOTS NEEDED comment in prbody/eng6351-qa:BODY.md
done so far: 2026-12-31T09:26:09Z library v44 DB (sha ok) + v44 prebuilt index installed in ~/.local/share/otzaria; apt deps, Flutter 3.50.1 installed; harness written (shots_6351_test.dart, will be in the report)
next: WPE SDK + lunar libs, flutter pub get, build+run BEFORE (dev aa70ad07f) then AFTER (fix/multiword-alternative-6351 @ fe4b7b46b, directly on dev)
2026-12-31T09:29:06Z building+running BEFORE: bash /work/run.sh before (flutter test integration_test/shots_6351_test.dart -d linux, harness from the report); WPE+lunar libs ok
heartbeat: 2026-12-31T09:44:09Z (loop)
heartbeat: 2026-12-31T09:59:12Z (loop)
done: prbody/eng6351s-fix b98f9adbcf11ce4bd9a77ab766c8925813703a98 (2026-12-31T10:05:18Z); shots qa-shots/eng6351-real @ e779f4b52
