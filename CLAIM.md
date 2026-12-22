claim fix-6965k
2026-12-22T07:47:13Z worker 99-U9: per FIX.md + notes/6965k.md -> prbody/6965k-fix
instructions: FIX.md + notes/6965k.md
wip: wip/fix-6965k (none yet)
next: read notes, recheck, reproduce on dev
2026-12-22T07:48:29Z heartbeat
wip: wip/fix-6965k 6e5055671
done so far:
- branch fix/plugin-blocked-website-6965k: 7b22af5d3 (test, cherry-pick bf14a2526) + 6e5055671 (fix, a1f73887c without pubspec); pubspec diff vs dev empty
- merged lib 221e46ed2 read: isForMainFrame true/false/null; 204 cancel suppressed per NavigationId; CDP cancel path marks too -> no app change needed. Residual: document request with Sec-Fetch-Dest=document but no unique NavigationStarting match -> isForMainFrame=true, 204 not marked -> onReceivedError (rare)
running: flutter test -j 1 test/plugins on branch then base (/tmp/w/plug.sh)
next: counts, fail-on-dev of new tests, analyze/format/ui_lint, merge-tree, prbody
2026-12-22T08:13:17Z done: prbody/6965k-fix dc9d947af (branch fix/plugin-blocked-website-6965k @ 6e5055671)
