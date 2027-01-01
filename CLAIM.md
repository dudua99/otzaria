claim: 2027-01-01T16:36:04Z worker 00-D
will: shotsnolib per notes/jan01.md section shotsnolib (real app Linux Xvfb, no library states, dev vs branch, then install library)
instructions: FIX.md step 8 + notes/linuxshots/SHOTS.md + notes/jan01.md shotsnolib + prbody/nolib0101-qa BODY.md
2027-01-01T16:41:27Z progress: env ready (Flutter 3.50.1, WPE, library v44 DB at /tmp/lib). harness shots_nolib_test.dart (copy in prbody at finish). next: BEFORE run on dev b4e720777, AFTER on fix/no-library-state-0101b c2e6bce0f cherry-picked onto dev
2027-01-01T17:07:10Z progress: BEFORE harness works (8 shots: 4 nolib + 4 after installing the library in the session). running final BEFORE + AFTER (local branch shotsnolib-after = 4 commits of fix/no-library-state-0101b cherry-picked clean onto dev b4e720777 -> fd344f5fd). next: push qa-shots/realnolib + prbody/shotsnolib-fix
2027-01-01T17:26:26Z done: prbody/shotsnolib-fix 1dba78d2a (shots qa-shots/realnolib 47335d5ed)
