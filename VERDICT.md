NOT READY
MAINTAINER DECISION: on a slow/cold disk the open of a text book waits (1) up to the 3 s cap of _initialLinksWaitLimit for the anchor-lines query, and (2) behind any links query of another tab, because every official-DB read of every tab runs on the one serial worker slot `_ranges` (DbReadWorker). Both need a design choice (worker priority / a separate slot for the reader's content, or a shorter/no anchor wait on open, or a per-line anchor marker in the library DB); no small change with identical behaviour passes the 20 % rule. NEEDS REPORT: report 5fd4bce6 has no phase times (recentBookOpens writes `phases` only for a stalled open, by design and with a test, palmoni5 102a0d137) — so which of the two hit the reporter cannot be read from it.

worker 00-W6, 25.12.2026. No branch, no commit, no PR. Base upstream/dev 5d1510840 (the reporter's build 4ba95a19da is an ancestor, 199 commits behind).

## What was measured (real app, Linux profile build, library v44 read-only symlink, action probe perf/action-probe-btn + local phase log never committed)
The number in the report (`recentBookOpens.durationMs`) is from TextBookLoading to TextBookLoaded in the bloc (lib/text_book/bloc/text_book_bloc.dart:993 → :1438), not drawing. The probe printed the same duration + phase times + bytes read from disk per phase.

| case (בבא בתרא, id 124, 4,155 lines, opened by double click on the library tile) | bloc ms (each launch) | slowest phases |
|---|---|---|
| warm, fast disk, 10 s after launch | 168, 146 (cold in launch); 83-86 warm | content 14-75, toc 14-36, anchorLines 19-102 |
| cold page cache (drop_caches), fast disk, right after launch | 219, 177, 164 | content 48-74, anchorLines 82-119 |
| cold + slow disk (blkio 150 IOPS / 30 MB/s on the app only), right after launch | 13,263 / 13,191 / 13,105 / 13,446 / 13,170 | content 10.1-10.4 s (41-44 MB read), anchorLines 3.0 s = the cap |
| same, second open of the same book | 79, 40 | - |
| שמות, cold + slow disk | 13,231 | content 10.2 s, anchorLines 3.0 s |
PDF opening was not measured (out of scope, palmoni5).

## Where the 13 s go (SQL log + strace, slow disk)
1. The library preview panel (book_preview_panel.dart:169, opened by the library search before the double click) loads links for lines 0-200 after its Loaded: `linksRange`, targetBookTitles = [] (non-commentary links), database_library_provider.dart:1377-1408. On the cold slow disk: 9,899 ms in the app; sqlite3 CLI on the same file, cold and throttled: 10.0 s, warm 38 ms, 1,571 rows. Its cost is `JOIN line tl` for ~1,800 reference links whose target lines are spread over the whole DB (anchors alone 2.6 s incl. ~1.9 s cold DB open in the CLI; with tl 9.4 s; filtering commentary types first does not help: 9.0 s).
2. The reader's own content window (`textRange`) waits for it: same worker slot `_ranges` (db_read_worker.dart:369, 539-541). Content phase = 10.1-10.4 s although its own reads are ~1 MB.
3. Then the open's own anchor-lines query (`_anchorLinesNear`, text_book_bloc.dart:3546, lines 0-60, database_library_provider.dart:484-533): 10,785 ms in the app under contention, CLI cold+throttled 5.2 s (≈3.3 s without the cold DB open), and it returns 0 rows: בבא בתרא has no link_anchor rows in lines 0-60. The cost is the link_anchor probes of the 1,190 incoming links (ids spread over other books); 1,392 outgoing links are cheap. The bloc stops waiting at 3,000 ms (_initialLinksWaitLimit, text_book_bloc.dart:167) and shows the text.
strace in the 18 s after the click: seforim.db 88.6 MB in 5,896 reads — line 31.4 MB, link 26.6 MB, book 12.6 MB (the catalog `SELECT … FROM book ORDER BY orderIndex` of the launch), zstd_dict 9.9 MB.

## Candidates (all rejected or out of scope)
| candidate | number | verdict |
|---|---|---|
| anchor query: check link_anchor from the index only (covering idx_link_source_targetorder, link row read only for anchored links), same predicates, equal result | cold+throttled 5.2 → 4.9 s (≈3.3 → 3.0 s without the cold DB open, -9 %) | rejected: < 20 % |
| links query: filter commentary types before `JOIN line tl` | 9.4 → 9.0 s | rejected: < 20 % |
| skip the preview's links | - | rejected: the preview shows the same reader with link markers (UI change) |
| separate worker slot / priority for the reader's content (`textRange`) over background `linksRange` | content 10.2 s → ~0.3-0.5 s expected (its own reads) | MAINTAINER DECISION: a third always-open worker isolate + connection (notes/btn.md §3.4 forbids a new long-lived isolate), or a queue with priorities (a running query can not be stopped) |
| shorter / no wait for anchor lines on open (3 s cap) | up to -3 s on a cold slow disk | MAINTAINER DECISION: the wait exists so the markers do not jump in after the first frame (quality) |
| per-line or per-book "has anchors" marker in the library DB | anchor query → 0 reads for books like בבא בתרא | LIBRARY: SeforimLibrary schema change, not the app |
| `phases` in recentBookOpens also for slow (≥1 s) opens that did not stall | makes the next report answer "which phase" | MAINTAINER DECISION: test "טעינה שלא נתקעה אינה כוללת שלבים ב-describe" (palmoni5) locks the current rule |

## Reproduce
wip/fix-8168 (open8168_test.dart, probe-local.diff, probe-tool.diff, probe-sqlite3-statement.diff, slowwatch.sh, coldq.sh, q_links.sql, q_anchor.sql, logs/). Commands in BODY.md.
