claim: 2026-12-24T09:38:57Z
worker: 99-U1
item: btn-nav perf (notes/btn-areas.md section btn-nav; rules notes/round24.md + notes/btn.md)
instructions: notes/round24.md + notes/btn.md + notes/btn-areas.md + prbody/btn-harness-fix
next: setup env, read rules
update 2026-12-24T09:40:54Z:
done so far: worktree /root/w/nav (perf/nav-btn-nav from upstream/dev b872addec) + probe files uncommitted; flutter 3.50.1 /root/flutter; setup_linux_probe_env running (needed apt-get update first); fetch_real_library failed (zstd missing) -> rerun after setup
candidate A: in-book search (simple mode, default) contentLoader = splitContentLines(repository.getBookContent(book)) at text_book_screen.dart:3093 re-reads the whole book while TextBookLoaded.content is often fully loaded (warming). measure + equality next
next: Dart harness on real v44: getBookContent+split time for big books; check state.content == split(getBookContent) on 200+ books
