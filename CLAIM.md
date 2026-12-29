claimed: 2026-12-29T05:40:32Z by worker 00-C
will do: fix 8413 per FIX.md + notes/new29b.md section 8413
instructions: FIX.md + notes/new29b.md
done so far:
- b3c21f743 (7.12 build) does not exist in upstream; using dev at 7.12 = c76871f957 (worktree ../old7) vs e34af2750 / dev
- pdfrx 862ba1017 (3.2.0) -> b6f53307 (3.8.1) in range: wheel path in pdfrx unchanged; InteractiveViewer _rebaseReferenceFocalPoint (drag/scale) changed; app trackpad sparse-gesture fling (#6985 9a71d359dc 5439acd26e)
- probe harness: scroll_probe_8413_test.dart (real PdfBookScreen + real pdfium, wheel/trackpad/touch, rebuild counts), SCROLL_PROBE=1; to be pushed to wip/fix-8413
- dev 2f553ff46 result: wheel x1 100px/16 frames, rebuilt 2515 widgets in 90 frames; touch drag 200px -> 180px
next: run probe on old7 (c76871f957), compare
heartbeat: 2026-12-29T05:54:02Z
done: prbody/8413-fix 5b2ad6896d (NOT READY, NEEDS REPORT; probe wip/fix-8413 @ cbde887b32)
