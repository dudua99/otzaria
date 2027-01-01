claim: fix-navtabs0101
time: 2027-01-01T18:27:19Z
worker: 00-C
what: navtabs0101 — prove double read of saved tabs in navigation_bloc, remove second read if no reason (notes/jan01.md section navtabs0101)
instructions: FIX.md + notes/jan01.md navtabs0101
done so far:
- second read found: NavigationBloc ctor calls TabsRepository(window).loadTabs() (full parse of all tabs) just for NavigationState.startsEmpty; TabsBloc LoadTabs reads the same slot again.
- reason of the second read: 5acf9a271 (ypl, 28.12) startsEmpty = splash decision in MainWindowScreen.initState, before TabsBloc processes its async LoadTabs; a raw "session not empty" check differs when every saved tab fails to restore -> 8 s splash failsafe.
next: count test test/navigation/start_tabs_read_count_test.dart (real WindowScopeProviders) running; then write prbody (likely NOT READY: reason exists).
done: prbody/navtabs0101-fix 9e8a27e82 (NOT READY / NO CHANGE: second read has a reason)
