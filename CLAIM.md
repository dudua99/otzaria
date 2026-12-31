claim: fix-pad8664b
worker: 00-D
start: 2026-12-31T22:36:01Z
instructions: FIX.md + notes/dec31.md section pad8664b + prbody/pad8664-fix
plan: short touchpad gestures in PDF: cap distance after lift, 1:1 pan if possible without touching wheel
heartbeat: 2026-12-31T22:43:02Z
done so far:
- flutter 3.50.1, libgtk-3-dev needed for native assets
- plan: (1) recognizer sparse branch: cap fling distance <= finger distance per axis (TrackpadFling helper on ClampingScrollSimulation); (2) trackpad pan + fling move 1:1 via StoppablePdfScrollPhysicsProvider immediate pan (wheel keeps smoothing)
next: baseline test run of test/pdf_book/pdf_input_gestures_test.dart etc, then failing tests in pdf_input_gestures_test.dart
heartbeat: 2026-12-31T22:48:24Z
wip: wip/fix-pad8664b b16a9d044 (branch fix/pdf-touchpad-fling-8664: test e13529461 + fix b16a9d044)
done so far:
- new tests fail on dev (6), pass on branch; pdf_input_gestures 27/27, recognizer+provider 35/35 on branch
next: test/pdf_book full branch vs base, probe table (probe from wip/fix-pad8664 with dec31 sequences), analyze/format/ui_lint, merge-tree, prbody
heartbeat: 2026-12-31T23:08:39Z suites running (/tmp logs), merge-tree vs 73 open PRs: no new conflict; analyze/format/ui_lint clean
done: prbody/pad8664b-fix 2d840cbc8 (branch fix/pdf-touchpad-fling-8664 @ b16a9d044) 2026-12-31T23:12:05Z
