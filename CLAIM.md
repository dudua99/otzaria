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
