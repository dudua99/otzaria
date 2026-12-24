READY
branch: perf/window-session-once-p24-startup @ 7b32c45d2 (base upstream/dev ce68e5272), 2 commits (test, change)
PR title: ביצועים: עליית חלון משחזרת את הסשן השמור פעם אחת
caveat (please read): the counter halves (session restores per window start 2 -> 1), but the absolute time is small: one restore of 15 text tabs = ~0.6 ms warm (JIT, median of 20 x 5 runs). The removed copy was the warm one, so the startup gain is well under 1% of launch time. Keep it for the counter + simpler code, or drop it: coordinator's call.
net lib lines: +33 -16 = +17 (4 files). Tests: 1 new file + call sites of NavigationBloc in 10 test files (net -26 in test/).
The real-app Linux build (WPE SDK etc.) was NOT made in this run; numbers are from flutter test (JIT). A profile measure of the 'navigationBloc' phase in StartupTimeline would confirm the ms on a real machine.

Candidates looked at (24.12, upstream/dev ce68e5272):
| # | candidate | number | decision |
|---|---|---|---|
| 1 | NavigationBloc ctor calls TabsRepository.loadTabs() (SELECT of window_sessions + jsonDecode of the whole session + OpenedTab.fromJson of every tab) only for `.isNotEmpty`; TabsBloc LoadTabs then restores the same session again | session reads per window start 2 -> 1; OpenedTab constructions 2N -> N (N=15: 30 -> 15); ~0.6 ms warm per restore of 15 text tabs (7.4 KB JSON) | ACCEPTED (counter -50%, time small) |
| 2 | WorkspaceBloc LoadWorkspaces decodes the tabs of EVERY workspace (Workspace.fromJson builds all OpenedTabs) at window start, though only names/ids are shown until a switch | not measured | REJECTED: needs a lazy Workspace model (big change in workspaces/, many callers); a separate unit only if users with many workspaces matter |
| 3 | PackageInfo.fromPlatform() awaited twice (log metadata, Sentry init) | one small file read; the Sentry one runs 2 s after reveal | REJECTED: not on the path to the first frame |
| 4 | main.dart bootstrap awaits (certs+settings already parallel; initHive -> portablePaths -> UserStateDatabase -> prepareStartupWindowSessions) | each step depends on the previous (DB path from settings, sessions need the DB) | REJECTED: the order is required (read code + comments) |
| 5 | cache warm-ups (BooksCache, AcronymsCache, ReferenceBooksCache ...) | already deferred to after reveal (tool/perf_probe/FINDINGS.md item 9) | already done |

Reproduce:
- counter: `flutter test test/app_scope/window_start_session_reads_test.dart` -> on 20c1726b7 (test only) `Expected: <1> Actual: <2>`; on 7b32c45d2 it passes (5/5 runs).
- time: a local timing test (not committed): 15 TextBookTab(book: TextBook(title: ...), commentators: [2 names]) saved as one session JSON, a WindowSessionStore subclass returns it from loadOpened, `TabsRepository(window: WindowTabsSession(slot: () => 1)).loadTabs()` timed 25 times; first call 7.8-9.2 ms, median of calls 6-25: 613-675 us (5 runs).
Suites: test/app_scope test/navigation test/tabs test/history test/workspaces test/utils + the 4 other touched test files: +4985 ~46 -1; the 1 failure is navigation_repository_test 'מסד שאינו קריא נחשב ספרייה ריקה' (chmod 000 does not block root in this container; file not touched).
flutter analyze on lib + touched test dirs: no issues. No pubspec/lock change.
