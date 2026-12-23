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
heartbeat: 2026-12-23T07:10:04Z
done so far:
- local harness /root/shots7421/integration_test/shots_7421_test.dart works: book רמב"ם הלכות יסודי התורה, commentators tab, nav pane opened by its toggle; ד,ב tooltip 2001 (cut), ה,ד 1869 (not cut), ז,ו 1994 (bottom row)
next: full run at 1280x800 + 1024x700, push qa-shots/7421s-real + prbody/7421s-shots (REPORT.md + REPLY.md)
done: prbody/7421s-shots 32d6300df27f4dcee44533743025069e85d1c1bc (shots qa-shots/7421s-real f7a58962f) 2026-12-23T07:17:28Z
2026-12-23T07:34:03Z reopened: another worker (claim/shots-7421s) reports Tur OC tooltip ~600px and off-screen; my Rambam text has nikud (narrow). Adding Tur scenarios (integration_test/shots_7421t_test.dart), will update prbody/7421s-shots (fast-forward) + qa-shots/7421s-real2
heartbeat: 2026-12-23T07:48:08Z Tur run in progress: 1280x800 cut row tooltip 480x599 below the row, 196px off the bottom
done (corrected): prbody/7421s-shots b99f98ef3599e777f64b555b300cd62a6dcab5e7 — reply = prbody/7421s-shots2 2026-12-23T08:02:19Z
