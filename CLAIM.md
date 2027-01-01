claim: android8234b
time: 2027-01-01T13:02:36Z
worker: 00-B
what: real taps for #8234 on Android emulator (Actions in fork, flutter drive / adb tap) per notes/jan01.md android8234b
instructions: FIX.md + notes/jan01.md android8234b + prbody/android8234-fix
wip: wip/fix-android8234b = tmp/android8234b e684bfbac
done so far:
- app branch rebased on dev b06af8482 without 0865514317: fix/pdf-back-touch-targets-8234b @ e4a520dba (12 clean cherry-picks; 48x48 commit is now 3559f384a)
- causes of run 3 'no taps': (1) binding.shouldPropagateDevicePointerEvents was false -> device touches dropped; (2) host read a file via run-as that was never seen. New harness: Zone.root.print -> logcat tag flutter, host streams adb logcat -v raw
- tmp/android8234b pushed with workflow .github/workflows/tmp_android8234b.yml (jobs closed-8307 + branch)
next: read job logs: gh api repos/dudua99/otzaria/actions/runs?branch=tmp/android8234b ; jobs/<id>/logs ; table of [HIT] lines; delete tmp/android8234b at the end
heartbeat: 2027-01-01T13:04:59Z
done: prbody/android8234b-fix 9c20e7c6e (app branch fix/pdf-back-touch-targets-8234b @ e4a520dba; tmp/android8234b could not be deleted: 403) 2027-01-01T13:25:44Z
