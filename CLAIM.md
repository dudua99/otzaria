claim: fix-lindestroy2 2027-01-01T18:36:16Z worker 00-D
instructions: notes/jan01.md section lindestroy2 + FIX.md
plan: read prbody/lindestroy-fix + wip/fix-lindestroy, 50x open/close on a profile build with Flutter 3.50.4
wip: wip/fix-lindestroy2 716e0821d (wip/fix-lindestroy rebased clean on upstream/dev 8bd2d6a12)
done so far:
- Flutter 3.50.4 installed, rebase clean
next: flutter build linux --profile -t test_driver/lindestroy_probe.dart; run_probe.sh <tree> <log> 0 50 (PDF only)
running: flutter build linux --profile -t test_driver/lindestroy_probe.dart (2027-01-01T18:41:00Z)
done: prbody/lindestroy2-fix 6763221 2027-01-01T18:45:29Z (NOT READY: crash 2/2 at cycle 2 on 3.50.4)
