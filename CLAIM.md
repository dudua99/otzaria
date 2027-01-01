claim: tourclose0101 worker 00-D (started 2027-01-01T21:37Z)
instructions: FIX.md + notes/jan01.md tourclose0101 + prbody/libupd0101-fix finding 3
wip: wip/fix-tourclose0101 7d0436807
done so far:
- real user path: RestartWidget.restartApp (change library location, settings reset) during the opening tour disposes MainWindowScreen; LibraryChangesNotes.onStartup -> showPending awaits beforeAutoShow=_tourFinished BEFORE checking pending notes, so it is waiting whenever the tour is active
- failing test (commit 7d0436807) test/navigation/main_window_library_load_failure_test.dart 'חלון שנסגר בזמן הסיור...' -> StateError No element
- root: 08ee60ca5 (beforeAutoShow = _tourFinished)
next: fix: firstWhere orElse (window gone = its tour will not finish) + showPending waits for the hook that replaced it; then related tests branch vs base
heartbeat: 2027-01-01T21:44:47Z
