claim: fix-shots-8192
time: 2026-12-25T10:12:47Z
worker: 00-B
instructions: WORKER.md + notes/linuxshots/SHOTS.md, QUEUE row shots-8192 (prbody/8192-qa, states in BODY.md comment)
wip: wip/fix-shots-8192 (none yet)
done so far: -
next: read SHOTS.md, set up Linux build env, build before/after
progress 2026-12-25T10:20:13Z: env ready in /root/w (Flutter 3.50.1, WPE 2.48.7 + lunar libs + libjpeg62, library v44-20261218123905 seforim.db sha ok). BEFORE=upstream/dev 8e3de824c; AFTER=cherry-pick of 56fe40e6b..0c9fa5da3 (6 commits of fix/personal-notes-in-panels-8192) onto it. Harness wip/fix-shots-8192 b38a9d4 (integration_test/shots_8192_test.dart): note on Rashi line 7 "בְּמִדַּת הַדִּין", hover in commentary panel, links tab open Rashi line-7 item + hover. Running BEFORE build: flutter test integration_test/shots_8192_test.dart -d linux --dart-define=SHOTS_DIR=/root/w/shots_before --dart-define=PHASE=before (env /root/w/env.sh, Xvfb :99 + openbox).
wip: wip/fix-shots-8192 b38a9d4
next: run BEFORE, then AFTER, then qa-shots/8192-real + prbody/8192-shots + prbody/shots-8192-fix
heartbeat: 2026-12-25T10:35:15Z (loop)
done: 2026-12-25T10:46:13Z prbody/shots-8192-fix ba2706e29 (report prbody/8192-shots a4968fdf4, images qa-shots/8192-real e10ca21fe)
