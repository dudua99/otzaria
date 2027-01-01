claim: 2027-01-01T08:04:40Z worker 00-A
item: android8234 check — Android touch check of fix/pdf-back-touch-targets-re8307 @ 5ce5ea96a before the new PR for #8234
instructions: notes/jan01.md section android8234 + prbody/re8307s-fix VERDICT + prbody/re8307-qa + FIX.md
wip: wip/fix-android8234 (none yet)
next: read re8307s/re8307-qa, new branch fix/pdf-back-touch-targets-8234 on dev (cherry-pick), workflow on tmp/android8234 (API 34 emulator)
heartbeat: 2027-01-01T08:09:05Z
done so far:
- fix/pdf-back-touch-targets-8234 @ 0865514317 = 10 commits of fix/pdf-back-touch-targets-re8307 cherry-picked clean on dev 1eb40eb62 + the one-line dev test repair (DafBookLayout.pairs -> cover)
- tmp/android8234 = that + workflow .github/workflows/tmp_android8234.yml + integration_test/back_button_touch_8234_test.dart + tool/android8234/run.sh (host performs every "[TAP] n x y" with adb input tap; calibration tap first)
  matrix: closed-8307 (git show 1fc83f6cff -- lib | git apply -R) and branch
running: fork Actions run on tmp/android8234
next: read the artifacts (summary.txt), related tests branch vs dev, BODY/VERDICT, delete tmp/android8234
heartbeat: 2027-01-01T08:11:59Z
- Y-PLONI's 2nd complaint (notes/new29.md re8307 qa: stale pick moves the PageDown target) REPRODUCED on the branch (Expected 2, Actual 6): test 10e5cda452, fix d5fade15e1 (PdfLocationHistory.hasPreviousAt checked in the list's go before _travelToLocation). Pushed to fix/pdf-back-touch-targets-8234.
running: Actions run 53111116223 (tmp/android8234, both matrix jobs building), related tests branch vs dev (local)
heartbeat: 2027-01-01T08:55:12Z
- run 1 (53111116223): emulator API 34 started in both jobs; real-device sizes: closed-8307 67x40, branch 101x48 (320x640 dpr 1 screen); host taps did not happen (flutter test shows device prints only at the end) -> all 'landed=null'
- run 2 (53115870896): tapper reads adb logcat live, emulator profile pixel_6
- related tests: branch +924 0 fail (31 files), dev +860 -1 (29 files; the -1 = daf_selection_actions_test does not compile on dev); analyze/format/ui_lint clean; merge-tree clean vs dev 1eb40eb62, 19 open PRs touching the files: no new conflict
next: read run 2 artifacts, BODY/VERDICT -> prbody/android8234-fix, delete tmp/android8234
heartbeat: 2027-01-01T09:10:47Z waiting for run 53115870896 (Real touches step); BODY draft ready
heartbeat: 2027-01-01T09:36:39Z
wip: wip/fix-android8234 d1156e1 (NOTES.md + BODY.draft.md)
- run 2 53115870896: Pixel 6 dpr 2.625, branch button 101x48 in all 8 configs, but no real taps again (print of integration test not in logcat); closed job broke (fetch-depth too shallow)
running: run 3 53120204187 on tmp/android8234 @ 78df83b82 (host reads the app file via run-as)
next: when run 3 ends: gh api repos/dudua99/otzaria/actions/jobs/<id>/logs, grep [CFG]/[CAL]/[HIT]/[RESULT]; closed-8307 must fail, branch must pass; put the result in BODY.draft.md (@@ANDROID@@) -> prbody/android8234-fix (BODY.md + VERDICT.md, Fixes #8234); delete tmp/android8234 (git push origin :tmp/android8234; if refused say so)
heartbeat: 2027-01-01T09:51:27Z waiting for run 3 53120204187
done: prbody/android8234-fix 91c56c7 (NOT READY: app branch fix/pdf-back-touch-targets-8234 @ d5fade15e1 incl. PageDown fix; Android sizes measured, real taps not delivered; tmp/android8234 delete refused) 2027-01-01T10:02:25Z
