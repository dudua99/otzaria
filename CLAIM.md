claim shots-7846
worker: 99-U7
start: 2026-12-21T18:11:44Z
instructions: notes/linuxshots/7846.md + notes/linuxshots/SHOTS.md
next: read notes, set up Linux build
heartbeat 2026-12-21T18:13:01Z: env setup running (apt done; WPE SDK + lunar libs + libjpeg62; library v41 DB+index downloading). Fresh container — next: build BEFORE=a1ec75174, write integration_test/shots_7846_test.dart
heartbeat 2026-12-21T18:18:29Z: env ready (WPE+libs, v41 DB+index sha-verified). v41 has NO link_anchor rows for Tur(380)→בית יוסף/דרכי משה → downloading v43 DB (/tmp/sh/dl43.sh). next: check anchors in v43, build BEFORE a1ec75174, harness integration_test/shots_7846_test.dart
heartbeat 2026-12-21T18:25:53Z: Linux debug build OK; library = v43 seforim.db (v41 lacks Tur anchors) + v41 index; BEFORE phase running (/tmp/sh/run_phase.sh before, harness /tmp/sh/shots_7846_test.dart: Tur YD רמו line 1974, right בית יוסף / left דרכי משה)
heartbeat 2026-12-21T18:38:12Z: BEFORE done (/tmp/out/before_*.png; commentaries stay at siman start: BY idx 20502 at 52% where marker → 20544). AFTER running on ca2b8be5c.
done: prbody/7846-shots bdb4ee0de + qa-shots/7846-real bad7718fd (DONE; BEFORE commentaries stuck at siman start, AFTER follow markers; library v43) 2026-12-21T18:42:22Z
