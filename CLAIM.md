claim fix-7961c
time: 2026-12-23T07:09:41Z
worker: 99-U1
instructions: FIX.md + notes/7961c.md
wip: wip/fix-7961c (not yet)
next: read prbody/7961b-fix harness, get v44 DB, verify scenario B on dev
progress 2026-12-23T07:10:22Z: setting up Linux real-app build (SHOTS.md) + v44 library; harness base = wip/shots-7961r (shots_7961r_test.dart)
progress 2026-12-23T07:13:33Z: env ready (WPE+lunar libs+libjpeg62, v44 lib verified sha, Xvfb). Running: base worktree upstream/dev 5d9aabf7e + integration_test/shots_7961c_test.dart (harness = wip/shots-7961r adapted: B matrix 3 views x 100/125/150% x B1 fresh, B2 שיח->שיט with Tur tab open, B3 תרע->שיט). next: collect RESULTS lines, push qa-shots/7961c-real + prbody/7961c-fix
heartbeat 2026-12-23T07:26:34Z: run1 done (B1 OK all configs; B2/B3 finder bug). run2 running with scoped finders + ignoreHistory: bash /tmp/w/run.sh dev --dart-define=VIEWS=regular,pageshape
heartbeat 2026-12-23T07:35:50Z: harness fixed (enterText). single config regular@100% B1/B2/B3 all OK on dev. Running full matrix: bash /tmp/w/run.sh dev --dart-define=VIEWS=regular,pageshape (≈20 min). harness copy will be in prbody/7961c-fix
heartbeat 2026-12-23T07:45:58Z: full run part 1 = regular 100/125/150 + pageshape 100: 24/24 OK (Xvfb died at 30 min). running part 2: bash /tmp/w/run.sh full2 --dart-define=VIEWS=pageshape --dart-define=SIZES=1.25,1.5
done: prbody/7961c-fix 351b4d741 (qa-shots/7961c-real 16c70f103) 2026-12-23T07:51:13Z
