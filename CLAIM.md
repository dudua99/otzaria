claim: fix-8027u
started: 2026-12-28T08:23:10Z by worker 00-B
instructions: FIX.md + notes/new28.md section 8027u
plan: rework open PR #8027 (notes screen cards) to match the closest existing list screen; real shots
progress 2026-12-28T08:27:24Z:
wip: wip/fix-8027u (base = PR branch feat/notes-screen-full-width-7982 @ f854917a4)
done so far: read PR #8027 diff, ItemsListView (bookmarks/history), NoteTile. Flutter 3.50.1 at ~/sdk/flutter.
plan: notes screen grid -> full-width grouped rows like bookmarks/history (shared header + row frame extracted from ItemsListView); actions in one trailing row in NoteTile order (edit, open/reposition, delete, open/close).
next: implement, tests, real shots before(PR head)/after + bookmarks screen for comparison
