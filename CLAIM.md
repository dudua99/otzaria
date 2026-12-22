claim: 2026-12-22T09:09:32Z worker U10 (run 22.12 08:57)
instructions: FIX.md + notes/7848.md + notes/in/7848.md
next: investigate
heartbeat 2026-12-22T09:13:10Z
wip: wip/fix-7848 730e48aa08
done so far:
- failing test 40be013ff7 (merge collapses Tur siman rows on dev)
- fix 730e48aa08 (turSeifAtAnchor + historyEntryOf(anchor) record + describeReadingAnchor)
next: related tests branch vs base, ui_lint, merge-tree, write prbody
heartbeat 2026-12-22T09:23:55Z: branch suite running (284 files importing touched files, flutter test -j 1, log /tmp only); merge-tree vs 37 open PRs: no new conflicts; ui_lint exit 0
next: base suite, prbody
heartbeat 2026-12-22T09:50:15Z: branch suite done (+4243 ~3 -8; -8 = 7 non-test helper files + plugin_bridge_adapter fs test); base suite running in checkout (detached upstream/dev); linux shots env prepared (WPE sdk in /opt, lunar libs, libjpeg62); harness integration_test/shots_7848_test.dart local only
next: base counts, then real shots BEFORE/AFTER, prbody
done: prbody/7848-fix 5574ada (READY, fix/tur-history-seif-label-7848 @ 730e48aa08, shots qa-shots/7848-real 0d5fcfa) 2026-12-22T10:27:25Z
