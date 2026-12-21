claim fix-6965h — 2026-12-21T05:48:25Z worker 99-U9
instructions: FIX.md + notes/6965h.md + QUEUE line 6965h
next: read notes/6965h.md, inspect Otzaria/flutter_inappwebview fork windows sources

2026-12-21T05:51:26Z progress
done so far:
- read notes/6965h.md, fork 003e12add windows sources (NavigationStarting / WebResourceRequested / Fetch.requestPaused / NavigationCompleted)
- approach: fork keeps request gate; adds MainFrameNavigationTracker (header-only, g++ test like pending_script_requests_test): NavigationStarting records (navId, uri); Document-context WebResourceRequested matching the pending uri = the ONLY isForMainFrame=true request; Dart 204 on it (or Fetch cancel of main-frame Document) marks navId; NavigationCompleted with a marked navId -> no onReceivedError/onReceivedHttpError
- Dart: isForMainFrame==true blocked -> 204 + notice; else 403; no Accept, no time window
next: write fork header+test+cpp changes on dudua99/flutter_inappwebview branch fix/blocked-nav-cancel-6965h; then app branch

2026-12-21T05:53:06Z fork pushed: dudua99/flutter_inappwebview fix/blocked-nav-cancel-6965h @ 05f85ef6b875a87e6734a27292c3f0b6b7c78970 (tracker test passes g++ ASan)
next: app branch (pin bump + Dart gates + tests)

2026-12-21T05:54:20Z wip: wip/fix-6965h 3f7aba85a (Dart+tests+pin, not yet run)
next: flutter pub get, run tests on dev (fail) and branch (pass), split into test/fix commits

2026-12-21T06:02:40Z running related suite (/tmp/suite.txt list = test/plugins/view + importers of touched files) branch+base, flutter test -j 1

done: prbody/6965h-fix d78f632 (2026-12-21T06:14:22Z) — app fix/plugin-blocked-website-6965h a1f73887c, fork dudua99/flutter_inappwebview fix/blocked-nav-cancel-6965h 05f85ef6b
