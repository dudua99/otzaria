android8234 work notes (not for PR)
- App branch: fix/pdf-back-touch-targets-8234 @ d5fade15e1 (dev 1eb40eb62 + 10 cherry-picks of re8307 + daf test one-liner 0865514317 + PageDown test 10e5cda452 + fix d5fade15e1).
- tmp/android8234 = 0865514317 + workflow/test/tapper commits (does NOT include the PageDown fix; irrelevant to touch).
- Runs: 53111116223 (run 1: emulator OK 320x640 dpr1; closed-8307 size 67x40, branch 101x48; no taps: flutter test shows device prints only at the end)
        53115870896 (run 2: Pixel 6 1080x2400 dpr 2.625; branch 101x48 in all 8 configs; no taps: print() is captured by the test zone, not in logcat; closed job broke: fetch-depth 5 too shallow -> git apply -R removed lib)
        53120204187 (run 3: handshake through app file cache/a8234_taps.txt read by `adb shell run-as org.otzaria.otzaria cat`, fetch-depth 20 + guard)
- Related tests (31 files, -j 2): branch +924 0 fail; dev +860 -1 (29 files; -1 = daf_selection_actions_test compile error on dev)
- analyze/format (19 files) clean, ui_lint 0 new; merge-tree clean vs dev 1eb40eb62; 19 open PRs touching the files: no new conflict.
- BODY.draft.md: replace @@ANDROID@@ with the Android result.
