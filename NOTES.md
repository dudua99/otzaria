android8234 work notes (not for PR)
- App branch: fix/pdf-back-touch-targets-8234 @ d5fade15e1 (dev 1eb40eb62 + 10 cherry-picks of re8307 + daf test one-liner 0865514317 + PageDown test 10e5cda452 + fix d5fade15e1).
- tmp/android8234 = 0865514317 + workflow/test/tapper commits (does NOT include the PageDown fix; irrelevant to touch).
- Runs: 53111116223 (run 1: emulator OK 320x640 dpr1; closed-8307 size 67x40, branch 101x48; no taps: flutter test shows device prints only at the end)
        53115870896 (run 2: Pixel 6 1080x2400 dpr 2.625; branch 101x48 in all 8 configs; no taps: print() is captured by the test zone, not in logcat; closed job broke: fetch-depth 5 too shallow -> git apply -R removed lib)
        53120204187 (run 3: handshake through app file cache/a8234_taps.txt read by `adb shell run-as org.otzaria.otzaria cat`, fetch-depth 20 + guard)
- Related tests (31 files, -j 2): branch +924 0 fail; dev +860 -1 (29 files; -1 = daf_selection_actions_test compile error on dev)
- analyze/format (19 files) clean, ui_lint 0 new; merge-tree clean vs dev 1eb40eb62; 19 open PRs touching the files: no new conflict.
- BODY.draft.md: replace @@ANDROID@@ with the Android result.

Run 3 (53120204187) result: emulator OK (Pixel 6, API 34, dpr 2.625) in both jobs; sizes closed-8307 67x40 (regular) / 61x36 (compact), branch 101x48 in all 8 configs.
Real taps: still none (112/112 landed=null in each job). The host loop never read a [TAP] line from `adb shell run-as org.otzaria.otzaria cat cache/a8234_taps.txt`.
Unknown why (artifact download is blocked in the cloud container: blob.core.windows.net 403). Suspects: run-as output / path of getTemporaryDirectory in the integration-test APK; the file may be under app_flutter or code_cache.
Next attempt idea: make the host independent of the app: the test computes the points itself and the HOST taps a fixed grid? No - better: drop host taps and use `adb shell input tap` from INSIDE the app is impossible; alternative: run the test with `flutter drive` + a driver script that reads the points through the VM service (flutter_driver requestData) and calls `adb shell input tap` — flutter drive streams driver output live.
harness/ = the three files of tmp/android8234 @ 78df83b82 (the branch itself was deleted).
