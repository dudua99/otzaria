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
