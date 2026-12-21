claim shots-7924
worker: 99-U10
claimed: 2026-12-21T17:03:48Z
instructions: notes/linuxshots/SHOTS.md + notes/linuxshots/7924.md + prbody/7924-qa + notes/7924.md
what: real Linux app shots before/after for #7924 (env already set up on this machine)
progress 2026-12-21T17:05:59Z: harness /tmp/w/harness/shots_7924_test.dart (folder /root/p7924 'ספר בדיקה.txt', AddCustomFolder + ToggleAddToDatabase = panel events, then כותרות.csv + library 'טעינה מחדש'); data root snapshot /tmp/w/snap restored before each phase. Probe AFTER 1aba93a24 running.
next: final before/after, push qa-shots/7924-real + prbody/7924-shots
progress 2026-12-21T17:19:40Z: BEFORE reproduces: F5 rescan → snack 'כותרות.csv שורה 2: הספר "ספר בדיקה" לא נמצא בספרייה האישית' (x2); AFTER errors=[]. Final runs (after then before) running with headings tab via NavPanelToggleButton.
next: push qa-shots/7924-real + prbody/7924-shots
done: prbody/7924-shots ea6a739c1 + qa-shots/7924-real 73adf32a6 2026-12-21T17:35:48Z
