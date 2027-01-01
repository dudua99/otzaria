claim: shots8590 by worker 00-C at 2027-01-01T10:36:17Z
instructions: WORKER.md + FIX.md step 8 + notes/jan01.md section shots8590 + notes/linuxshots/SHOTS.md
plan: real Linux app shots dev vs fix/segmented-labels-all-controls @ e25f43b7cd, 5 screens, push qa-shots/real8590
next: read SHOTS.md, build dev and branch linux
2027-01-01T10:40:48Z wip: wip/fix-shots8590 d368272 (harness w/shots_8590_test.dart, env w/setup.sh)
done so far: env (apt, WPE 2.48.7 sha aba3c899.., lunar libs, libjpeg62), library v44 at ~/.local/share/otzaria/books (sha ok), harness analyze clean
next: prepare_native_build_dependencies + CMakeCache prefix, BEFORE run on dev 672cd162e, AFTER = cherry-pick 9 commits aa70ad07f..e25f43b7c
heartbeat: 2027-01-01T10:56:00Z (loop)
2027-01-01T10:56:56Z wip: wip/fix-shots8590 ff53cba
done so far: BEFORE dev 672cd162e + AFTER local cherry-pick 2d97c1e7e (9 commits aa70ad07f..e25f43b7c, clean) both ran OK on Linux/Xvfb; dialogs opened via their public show* functions; libavif15 is in pool/universe (setup.sh fix)
next: runboth.sh (re-run with a fixed word-split detector), then push qa-shots/real8590 + prbody/shots8590-fix
done: prbody/shots8590-fix ec5759cc5 qa-shots/real8590 c987032a9 (2027-01-01T11:04:39Z)
