claim: mem31
time: 2026-12-31T14:22:27Z
worker: 00-C
instructions: notes/dec31.md sections speed31 + mem31, notes/round29.md perf29 rules, notes/round24.md, notes/btn.md 7-12
wip: wip/fix-mem31
done so far: -
next: read rules, find unbounded caches / retained closed tabs / listeners; retained-object tests

update 2026-12-31T14:26:04Z: prior work perf30-mem/pdfmem30 = no Dart leak for books/PDF; new ground here = 5 searches + 300-page PDF. env set up by scratch setup.sh (SHOTS.md §1, WPE ok). Static audit of addListener/removeListener + unbounded caches in lib: nothing (literal_search_pattern cache capped 16, others local). next: flutter build linux --profile on upstream/dev, build new-engine index with 'otzaria build-release-index --library ~/.local/share/otzaria/books --index ~/.local/share/otzaria/index --data ~/.local/share/otzaria', then mem30 harness (wip/fix-perf30-mem) + VARIANT=search (5 SearchingTab.newSearch queries, close, cycles)

update 2026-12-31T14:33:49Z: wip/fix-mem31 ed7023a (mem31_test.dart, setup/build/env scripts, NOTES.md). profile app built from upstream/dev aa70ad07f (4 min). running: build-release-index (new engine) into ~/.local/share/otzaria/index. next: flutter drive mem31_test under xvfb

update 2026-12-31T14:54:09Z: run1 done (wip run1/): no per-cycle growth over 5 search cycles; after closing 5 searches main heap +33MB vs after closing 10 books (163.9 -> 197.5): elements/semantics of a dead subtree retained via a LayoutBuilder BuildScope._dirtyElements and SearchBloc via _CreateInheritedProviderState._previousWidget; also TabsState.rawActivePane keeps the closed tab after CloseAllTabs (tabs_bloc _onCloseAllTabs). next: probe2 = 1 search, close, then forced relayout, longer retaining path

update 2026-12-31T15:01:12Z: run2 (variant close): after closing 5 search tabs + clearing recently closed + resize + navigation, all 5 SearchBloc / TantivyFullTextSearch / 500 SearchResult stay; TabsState.rawActivePane = closed TextBookTab. run1 showed it is bounded (no per-cycle growth). running run3: inbound references of SearchBloc/SearchingTab/_TantivyFullTextSearchState/TextBookTab (mem33_test.dart)

update 2026-12-31T15:13:38Z: branch perf/memory-3112 @ 61fb40c45: count test 8b2c17002 + fix (TabsState.copyWith drops a rawActivePane that is in no tab). run3: 5 closed search tabs held via closures + provider _previousWidget in a LayoutBuilder BuildScope._dirtyElements (not fixed yet). running run5 (VARIANT=one: בראשית open/close x3) on dev; next: same with the fix applied in /home/user/base (then git checkout the file back), suites, prbody

takeover: 2026-12-31T16:37:31Z from 8df0095 by worker 00-F (stale, no heartbeat 75+ min)
next: read wip/fix-mem31 NOTES.md, continue run5 (dev vs fix) or measure TabsState.rawActivePane fix, suites, prbody
--- 2026-12-31T16:38:13Z 00-F
done so far: read wip (runs 1-4, mem35/36 dev vs fix: TextBookBloc after close 1 -> 0, mainHeap after close ~174 -> ~170/159); branch perf/memory-3112 @ 61fb40c45 reviewed (copyWith drops rawActivePane in no tab; identity contains like _resolveLastReadingPane)
running: flutter analyze + related tests (grep TabsState/rawActivePane/tabs_bloc in test) branch vs base aa70ad07f
next: merge-tree vs open PRs, TABLE.tsv/BODY/VERDICT -> prbody/mem31-fix
heartbeat: 2026-12-31T16:53:30Z (loop, tests running)
heartbeat: 2026-12-31T17:08:33Z (loop, tests running)
heartbeat: 2026-12-31T17:23:37Z (loop, tests running)
done: prbody/mem31-fix 8c35f5c (READY, perf/memory-3112 @ 61fb40c45)
