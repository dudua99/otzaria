claim: fix-shots-8211
worker: 00-B
started: 2026-12-25T08:48:20Z
instructions: QUEUE line shots-8211 + notes/linuxshots/SHOTS.md + prbody/8211-qa
next: read prbody/8211-qa VERDICT, build BEFORE/AFTER linux app, capture
progress 2026-12-25T08:51:41Z: env built (apt CI deps, WPE 2.48.7 + lunar icu72/avif15/dav1d6 + libjpeg62 in /opt/wpe-sdk/lib), Flutter 3.50.1, library = v44 seforim.db (from release v44-20261218123905), personal book "ספר בדיקה אישי.txt" in <root>/הספרים שלי.
plan: BEFORE=upstream/dev 6e64afe72, AFTER=cherry-pick 3c52631732+84c34e27b4. harness integration_test/shots_8211_test.dart (local, copy will be in REPORT): seed run (SEED_ONLY) -> insert user_link (personal line0 -> רש"י על בראשית line 4, commentary) into user_books.db -> before -> after.
next: first linux build running (log /root/w/seed.log)
heartbeat: 2026-12-25T09:06:44Z (loop)
done: prbody/shots-8211-fix c9bc0d776 (qa-shots/8211-real 20807681a, report prbody/8211-shots 533d80170)
heartbeat: 2026-12-25T09:09:15Z
