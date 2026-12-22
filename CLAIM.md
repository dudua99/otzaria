claim: fix-7050z — worker 99-U10
2026-12-22T16:08:23Z claimed: 7050z per notes/DIG22.md + notes/in/7050.md -> prbody/7050z-fix
instructions: WORKER.md + FIX.md + notes/DIG22.md
wip: none yet
next: read notes
2026-12-22T16:10:14Z interrupted: run time budget (this run already finished 7783d + 4394r); no code pushed. Next worker: take over immediately.
done so far (code reading on upstream/dev f4a5074dc, no repro yet):
- the visible "jump" fits the refresh path proven in 7050r r5: RefreshLibrary -> LibraryBloc._runRefresh emits isLoading:true (library_bloc.dart ~446) -> library_browser.dart ~844 shows _buildLoadingOverlay ("טוען את הספרייה", 30% scrim) for ~2s, then a new tree keyed by ObjectKey(book/category) (library_browser.dart 2134/2172/2591/3193/3245/3828, grid_items.dart 939). No card entry animation exists (no Animated*/FadeTransition in lib/library/view).
- AttachedLibrariesRepository.rescan/_refresh (attached_libraries_repository.dart 643-715): unchanged file -> same object unless updateSourceProbed/rootFolderProbed false or status unreachable/invalid; probeTimeout 15s -> unreachable (then next run ok -> change -> refresh). Not proven to happen at the reporter.
- older results 7050/7050r/7050s13/7050t already tried: clean profile, attached DB unchanged/changed (Linux real app), app writes to the DB (none), RO open/checkpoint (none), json round trip (ok).
next (new attempts per DIG22 #5, not tried before): (1) attached DB on a slow/removable path or with stat delays -> does rescan flip status unreachable<->ok between runs; (2) attached DB with a hot -journal / locked file at startup (pendingJournal/openFailed -> invalid -> next run ok); (3) two windows (LibraryChangedInOtherWindow) + attached library. If none reproduces: WINDOWS-LOCAL-CHECK with dir /T:W of the .db/-wal/-shm before/after a start and key-attached-libraries from two consecutive starts. Possible partial fix for maintainers: background (non-user) RefreshLibrary without the blocking overlay / stable ValueKey for cards — behaviour change, ask first.
2026-12-22T16:56:51Z takeover: from 916ac4b4e62c845e487a8a10c9017707dc367e15 (U10). instructions: WORKER.md + FIX.md + notes/DIG22.md + notes/in/7050.md; continuing from next: (1)-(3)
2026-12-22T16:58:43Z heartbeat (U10): base upstream/dev f4a5074dc. Thread: assigned YMP112; Y-PLONI 19.12 tagged @Rivka-Or @YMP112 (no comment since). Running scratch repository experiments (not committed): locked/busy attached DB during rescan, probe slower than probeTimeout, WAL writer between starts. Window reveal path (cloak+maximize, main.dart presentMainWindow) read: reflow happens under cloak.
next: write prbody/7050z-fix (NOT READY + WINDOWS-LOCAL-CHECK) with results
2026-12-22T17:05:34Z done: prbody/7050z-fix 9846308 (NOT READY, WINDOWS-LOCAL-CHECK)
