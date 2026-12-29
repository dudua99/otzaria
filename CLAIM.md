claim fix-re8073cs by worker 99-U8 at 2026-12-29T10:51:07Z
will do: task re8073cs from QUEUE.md
instructions: FIX.md + notes/new29b.md (Added 29.12 13:00)
instructions: notes/new29b.md "Shots rows" + notes/linuxshots/SHOTS.md; harness base = prbody/7883s-shots:shots_7883s_test.dart
done so far:
- 2026-12-29T10:52:14Z setup started (apt, Flutter 3.50.1, library v44-20261218123905)
next: build Linux app, BEFORE=upstream/dev 8a2758fb2, AFTER=cherry-pick of fix/close-disabled-plugin-tabs-7883-v3 (2 commits) on it; shots: disable dialog with unsaved changes in a plugin tab (other window), and with saved workspaces unreadable
- 2026-12-29T10:58:11Z env ready (apt, Flutter 3.50.1, WPE SDK + lunar libs, library v44 db: part sha 896855774120baf6.. / dfbd9a0eb8bec6d4.., zst 13ba97ef93171..). Linux debug build running.
- harness: integration_test/shots_re8073cs_test.dart (local only); plugin = design-gallery packaged copy calling ui.setUnsavedChanges on plugin.boot
- BEFORE branch = upstream/dev 8a2758fb2; AFTER = cherry-pick 26d891e0d..045df2724 onto it (e6181c84b, clean)
next: run BEFORE then AFTER with shot_watch.sh; push qa-shots/re8073cs-real; prbody/re8073cs-fix
done: prbody/re8073cs-fix 324bf626c (shots qa-shots/re8073cs-real 58d461a61) 2026-12-29T11:08:23Z
