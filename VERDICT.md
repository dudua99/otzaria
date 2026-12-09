READY
6996v2b: offline mode no longer runs the background calendar sync (Google pull + ICS refresh) and resumes it on return to online mode.
Branch: fix/offline-calendar-sync-6996v2b @ e97a17733. Stacked on #7006 (fix/offline-hide-google-calendar-6996v2 @ 02b2c9173); merge after #7006 or rebase onto dev once #7006 is in.
PR title: תיקון issue #6996 — מצב מנותק מקפיא גם את סנכרון היומן ברקע
Commits over #7006: failing test f3eec0a7c (2 of 2 fail on the base: 1 Google call + 1 ICS download at startup; 0 calls on resume), fix e97a17733.
Root cause: 8e30ba341 froze only the calendar settings UI. The cubit never checked keyOfflineMode (startup sync since the Google feature, ICS refresh since b3a198783). Not a regression.
Tests: 121 files, branch +2920 ~14 -3 vs base +2918 ~14 -3. The 3 failures are identical on both sides (2 support files with no tests, 1 root-permission test in plugin_bridge).
analyze/format clean; ui_lint identical.
Conflicts: none new. #6982 is built on an unrelated history and already conflicts across the whole tree against dev.
No new setting. No visual change → no shots.
OPEN DECISION (owner): saving/deleting an event still pushes to Google while offline (_upsertGoogleEvent/_deleteGoogleEvent). I did not skip them, because the next sync after returning online would revert offline edits and bring back offline-deleted Google events (the merge takes Google's version) — a new data bug. Options: (a) leave it like this; (b) skip offline and keep a pending queue that is pushed on resume (bigger change).
