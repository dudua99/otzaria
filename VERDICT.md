SCOUT DONE
No branch (nothing worth a PR in btn-findref on dev b872addec). Scenario + raw TSV + ledgers: this branch and wip/fix-btn-findref.

Area: lib/find_ref (19 files), lib/history, lib/bookmarks (44 .dart files, 18,833 lines; FILES.tsv), 39 handlers -> 21 rows in ACTIONS.tsv (handlers of one control and pure notifier/setState controls grouped, see the 'group' rows).

Measured with the action probe (perf/action-probe-btn @ 7bdcdab4a; scenario findref_test.dart in this branch; real library v44 + index; 1 launch, cold + 3 warm + builds rep):
| action | normal warm reaction / ui_block ms | weak warm reaction / ui_block ms | widgets built |
|---|---|---|---|
| find-ref open | 97 / 22 | ~2,300 / 221 (96-802) | 3,923 |
| find-ref typing 'ברכות ב' | 214 / 17 | ~3,200 / 179 (117-186) | 1,737 |
| find-ref typing long query | 187 / 22 | ~2,900 / 169 (97-187) | 1,717 |
| find-ref open result (בראשית א) | 155 / 75 | ~4,300 / 682 (220-1,302) | 19,902 |
| history open (200 seeded rows) | 97 / 25 | ~2,200 / 814 (113-835) | 9,859-11,845 |
| history typing 'ברכות' | 181 / 30 | ~2,900 / 178 (102-191) | 2,625 |
| bookmarks open (empty) | 90 / 28 | ~2,000 / 97 | 1,148 |
(weak = 40% of one core, no GPU: llvmpipe software drawing dominates reaction/content; per notes/btn.md §7 only UI block, rebuilds and before/after deltas are trusted.)

Candidates:
| candidate | number | verdict |
|---|---|---|
| history: one whole-list rebuild per resolved legacy 'title N' row (HistoryLocationResolver.notifyListeners -> HistoryView.setState) | history open with 0 vs 20 legacy rows: 11,845 vs 11,761 widgets, UI block 26 vs 27 ms | rejected: measured, no effect |
| find-ref: book-title catalog scan + O(hits) ranking on the UI isolate (BookTitleIndex.searchBatch, reference_books_cache.dart:1340-1460; find_ref_repository.dart:1828-2077) | p24-findref measured 8-45 ms per letter; normal UI block while typing 17-22 ms | out of scope: already scouted and dropped by p24-findref; both files are hunks of #8106 #8068 #8014 (ours) |
| find-ref: whole-dialog setState once per row whose commentators finish loading (find_ref_dialog.dart:459-498) | whole typing action builds only 1,737 widgets; the longest block is the results frame, not these | next (unproven gain); needs a per-row notifier, would touch the row builder 1530-1600 held by #8046 and #7911 |
| find-ref: every visible row rebuilds on each key (Listenable.merge with _typedQuery, normalizeQuery per row, _openTabShowing per row; dialog:1535-1600) | ~10-15 rows per key | next, after #8046/#7911 (same hunks) |
| find-ref: HiddenLibraryStore().load() (2 jsonDecode) ~4x per row + per key | sub-ms each | rejected: < 20 ms on weak |
| find-ref open result: 19,902 widgets / 75 ms block | cost is opening the text book | out of scope: btn-reader |

Probe debt: the finder _resultRow('ברכות') of 'find-ref typing' still finds nothing (other actions use the same finder and work); content of that row is therefore '-' and only reaction/block/builds are used.

Observation for btn-idle / the probe: on weak the longest UI block is bimodal in several unrelated actions (find-ref open 96 or 802 ms, history open 113 or 835 ms, open result 220 or 1,302 ms) with the same build counts: an ~0.7 s stall that is not tied to the action (GC or background work hitting the measured window). Worth one look with the timeline before blaming any button.
