claim fix-7421s
UTC: 2026-12-23T06:47:11Z
worker: 99-U8 (session 01P7Ah)
PR #7421 long-section hover shots per notes/pr23.md 7421s
instructions: FIX.md + notes
next: start
heartbeat: 2026-12-23T06:52:55Z
instructions: notes/pr23.md section 7421s + notes/linuxshots/SHOTS.md
done so far:
- Linux build env ready (Flutter 3.50.1, WPE SDK + lunar libs + libjpeg62, v41 library + index)
- AFTER = upstream/dev 5d9aabf7e + cherry-pick 3ab72f833 2f1c61d6c 62d237a9f 1a0dfb7ec (clean), local only
next: write integration_test/shots_7421_test.dart (Talmud/long line section hover), run, push qa-shots/7421s-real + prbody/7421s-shots
