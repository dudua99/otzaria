claim: noidx8711 by worker 00-G at 2027-01-01T11:03:24Z
instructions: WORKER.md + FIX.md + notes/jan01.md section noidx8711
plan: reproduce #8711 (red index error on first start without a library) on Xvfb, test first, root fix
next: read FIX.md, setup flutter
2027-01-01T11:07:26Z branch fix/no-index-without-library-8711 on upstream/dev 2bb43aed6
done so far: read issue (open, 0 comments, no PR); suspect hasUnindexedBooks returns true on needsLibraryBuild before any book check
next: linux build env (setup from wip/fix-shots8590 w/setup.sh), reproduce on Xvfb with empty data dir, record message + call
2027-01-01T11:10:29Z running: flutter build linux --debug (log /tmp/w/build.log, ~20-30 min); env = w/setup.sh + env.sh of wip/fix-shots8590, prepare_native_build_dependencies + CMAKE_INSTALL_PREFIX=bundle
2027-01-01T11:15:25Z build OK (libavif15 from pool/universe). running: flutter test integration_test/repro_8711_test.dart -d linux (local-only, log /tmp/w/repro.log)
2027-01-01T11:18:41Z REPRODUCED on real app (Xvfb, empty ~/.local/share/otzaria): +2.8s snack LibraryMessages.searchIndexOpenFailed; debugPrint '⚠️ האינדקס אינו נפתח — האינדוקס מושהה: Bad state: seforim.db not found'. next: find caller chain, unit test, fix
heartbeat: 2027-01-01T11:22:29Z (loop)
2027-01-01T11:24:12Z wip/fix-noidx8711 739e486276: test b9d3f37d7 (fails on dev) + fix (hasUnindexedBooks: no indexable books -> false before opening the engine). next: real app after fix, related tests branch vs base
2027-01-01T11:28:16Z wip/fix-noidx8711 efce97b47: 4 commits (test, fix hasUnindexedBooks, test, fix CheckIndexStatus: removed awaitReady which threw 'seforim.db not found' from the BLoC). next: real app run 3, related tests branch vs base (/tmp/w/now)
2027-01-01T11:31:07Z real app after fix: no red snack, IndexingBloc -> IndexingComplete, no BLoC error. running: related tests (76 files in /tmp/w/related2.txt) branch (/tmp/w/t_branch.log) vs base /tmp/w/now (/tmp/w/t_base.log), flutter test -j 1 --reporter expanded
heartbeat: 2027-01-01T11:37:32Z (loop)
heartbeat 2027-01-01T11:37:35Z: tests running; analyze/format/ui_lint clean; merge-tree: no new conflict (70 open PRs)
2027-01-01T11:43:14Z done: prbody/noidx8711-fix 6466d94b08a39bab6e7d14b1d856d5e3e1ef65ca (branch fix/no-index-without-library-8711 @ efce97b47)
