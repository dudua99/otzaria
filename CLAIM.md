claim: fix-btn-search4
time: 2026-12-24T20:02:11Z
worker: 99-U10
instructions: WORKER.md + notes/round24.md + notes/btn-search4.md + notes/btn.md section 0
wip: wip/fix-btn-search4 (none yet)
next: read notes, set up env
progress 2026-12-24T20:04:03Z: base = origin/perf/in-book-search-btn-search2-qa (e637352af) + probe files uncommitted. Env setup running (flutter 3.50.1, setup_linux_probe_env.sh, fetch_real_library.sh --with-index).
done so far:
- read text_book_search_screen.dart (1372) and section_search_utils.dart (1199) fully
- candidate: SendPort.send of the whole book (List<String>) to the search worker is a synchronous deep copy on the UI isolate (section_search_utils.dart:579-582) -> measure
next: measure send cost on a big v44 book (harness), then lib/search handlers ledger
