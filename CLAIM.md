claim: 2026-12-30T05:55:46Z worker 99-U8
item: readerlinks30 (FIX.md + notes/round29.md perf29 rules + notes/new29d.md section readerlinks30)
heartbeat: 2026-12-30T06:06:12Z
wip: wip/fix-readerlinks30 b4f7b67aa
instructions: FIX.md + notes/round29.md perf29 rules + notes/new29d.md section readerlinks30
done so far:
- failing count test (text_book_toolbar_overflow_test.dart 'חלון קישורים בגלילה...'): dev 3 windows -> 6 TextBookScaffold builds, failed load 2, initial-links settle 1
- guard test simple_text_viewer_menu_entries_test 'commentators of the paragraph show the links loading state' (passes on dev)
- note: flutter test needs apt libgtk-3-dev + rustup 1.99.0 (super_native_extensions native build)
next: fix reader_build_policy.dart (ignore linksLoading/awaitingInitialLinks) + simple_text_viewer menu reads live linksLoading; then related tests vs dev, app measurement
heartbeat: 2026-12-30T06:11:30Z running related tests (test/text_book + importers) on branch and base with flutter test -j 1
