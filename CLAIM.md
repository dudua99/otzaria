claim: mem31
time: 2026-12-31T14:22:27Z
worker: 00-C
instructions: notes/dec31.md sections speed31 + mem31, notes/round29.md perf29 rules, notes/round24.md, notes/btn.md 7-12
wip: wip/fix-mem31
done so far: -
next: read rules, find unbounded caches / retained closed tabs / listeners; retained-object tests

update 2026-12-31T14:26:04Z: prior work perf30-mem/pdfmem30 = no Dart leak for books/PDF; new ground here = 5 searches + 300-page PDF. env set up by scratch setup.sh (SHOTS.md §1, WPE ok). Static audit of addListener/removeListener + unbounded caches in lib: nothing (literal_search_pattern cache capped 16, others local). next: flutter build linux --profile on upstream/dev, build new-engine index with 'otzaria build-release-index --library ~/.local/share/otzaria/books --index ~/.local/share/otzaria/index --data ~/.local/share/otzaria', then mem30 harness (wip/fix-perf30-mem) + VARIANT=search (5 SearchingTab.newSearch queries, close, cycles)

update 2026-12-31T14:33:49Z: wip/fix-mem31 ed7023a (mem31_test.dart, setup/build/env scripts, NOTES.md). profile app built from upstream/dev aa70ad07f (4 min). running: build-release-index (new engine) into ~/.local/share/otzaria/index. next: flutter drive mem31_test under xvfb
