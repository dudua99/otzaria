claim: shots-8220b (queue row "8220b shots")
started: 2026-12-27T07:53:34Z
worker: 00-W2
instructions: WORKER.md + FIX.md step 8 + notes/linuxshots/SHOTS.md; states from prbody/8220b-qa BODY.md REAL SHOTS NEEDED
wip: wip/fix-shots-8220b (none yet)
done so far: -
next: build dev + fix/renamed-book-saved-tab-8220 @ 5c11a284a on Linux, library v44, capture 3 states

update 2026-12-27T07:59:11Z:
wip: wip/fix-shots-8220b abf5c63 (harness shots_8220_test.dart: MODE=seed writes a saved session via TabsRepository.importRaw; MODE=shot restores at startup and captures)
done so far: env ready (Flutter 3.50.1 /opt/flutter, WPE SDK + lunar libs + libjpeg62, clang-14), library v44-20261218123905 at ~/.local/share/otzaria/books (sha verified by manifest); dev worktree /root/app at 5d32e38bf
next: Xvfb :99 + openbox; flutter test integration_test/shots_8220_test.dart -d linux --dart-define=MODE=seed then MODE=shot PHASE=before; then checkout 5c11a284a and repeat PHASE=after
heartbeat: 2026-12-27T08:16:02Z (loop)

update 2026-12-27T08:17:30Z:
done so far: BEFORE dev 5d32e38bf and AFTER 5c11a284a captured (restored session, library v44); qa-shots/8220-real @ 29377d671 pushed.
finding: AFTER missing-book screen shows "Bad state: הספר לא נמצא במסד הנתונים" (StateError.toString in TextBookError -> OtzariaErrorState details).
next: push prbody/8220b-shots (BODY with links, VERDICT NOT READY: Bad state prefix, REPORT, harness)

done: prbody/8220b-shots a3d98b5 (VERDICT NOT READY: "Bad state: " prefix on the new error screen; shots qa-shots/8220-real @ 29377d671) 2026-12-27T08:18:14Z
