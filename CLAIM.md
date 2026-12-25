claim: fix-shots-8165
time: 2026-12-25T09:47:39Z
worker: 00-E
instructions: QUEUE.md line shots-8165 + notes/linuxshots/SHOTS.md + prbody/8165-qa
next: read SHOTS.md and prbody/8165-qa VERDICT, build before/after, capture
progress 2026-12-25T09:48:51Z: env = probe env (Linux profile, Xvfb, Hebrew, v44 library) in /root/w/m; scenario integration_test/action_probe/shots8165_test.dart (local) captures with import from inside the app; BEFORE = upstream/dev 5d1510840 running; AFTER = cherry-pick f93f2f9e7+408b815ea onto it. next: check [SHOTS] log, then after
done: prbody/shots-8165-fix 489216993 (qa-shots/8165-real c525e90c2) 2026-12-25T10:14:32Z
