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
progress 2026-12-24T20:21:05Z: profile build OK (note: prepare_native_build_dependencies made CMakeCache with CMAKE_INSTALL_PREFIX=/usr/local -> bundle missing; fixed by setting it to build/linux/x64/profile/bundle). Probe running: /tmp/w/run1.sh = search4_test.dart (8 in-book actions: open pane, key small/big, next result, whole-word off, regex, clear, close) normal x3 warm2, --count-builds x1, weak x2.
- rejected: SendPort.send of 88k lines to the search worker = 2-4 ms (strings shared in the isolate group)
next: read probe TSVs, take apart the slowest in-book action
progress 2026-12-24T20:50:40Z:
- FINDING: in-book user regex (/…/) in a big book = 5.5-7.2 s, ui_cpu 4.1 s (normal). Split (instrumented, מיקרופדיה תלמודית 88,183 lines, /אלהים\S*/): clean 0.65 s + engine findMatches 1.8 s + 688 yields (every 128 lines, section_search_utils.dart searchMatchesInContent) waiting 4.0 s.
- fix: yield by 8 ms of work instead of 128 lines -> 4.6-4.9 s. Branch perf/in-book-regex-slices-btn-search4 (from upstream/dev bc2977131): d3eadb802 test, c7f752195 change; pushed as wip/fix-btn-search4-branch. 4 tests pass.
- scenario: wip/fix-btn-search4 (search4_test.dart); measuring binary = combined btn-search2 branch + instr (/tmp/w/instr.diff + S4T_BUDGET_US env switch)
- series running: /tmp/w/series.sh (normal 5 pairs interleaved b0/b8000, weak 4 pairs)
next: finish series, equality on 200+ regex/book cases (results do not depend on yield points by construction), suite, prbody
progress 2026-12-24T21:08:41Z:
- equality: dev vs new searchMatchesInContent on real v44 lines, 50 books (15 largest + 35 random) x 14 regex patterns = 700 cases, byte-identical (sha a9e7ed98/e039a9f7/1a54cd48), 221,915 results incl. 52 cross-line
- normal series (5 pairs): scan median 5,962 -> 4,800 ms (-19.5%) with 8 ms slices; probe content 6,466 -> 5,493
- RISK: fixed time slice = more yields on a slow CPU (each yield = one frame). series2 running (/tmp/w/series2.sh): weak b0/b16000/b8000 + normal b16000
- suite running on branch: flutter test test/text_book test/search
next: choose slice from weak data (8 vs 16 ms or drop), then prbody
2026-12-24T21:36:14Z interrupted: unit FINISHED (PARTIAL: in-book search measured; regex time-slice candidate below threshold, no PR), but the push of prbody/btn-search4-fix was refused by this session's auto-mode permission check. Result files are held in session 01P7AhfZSHuTM2BV5fadhugM (scratchpad prbody-btn-search4-fix/), waiting for the owner.
STOP-TAKEOVER: do not take over or redo until the owner answers.
candidate code: origin/wip/fix-btn-search4-branch @ c7f752195 (perf/in-book-regex-slices-btn-search4); scenario: origin/wip/fix-btn-search4
