READY
PARTIAL unit: section A (search inside an open book) — 2 wins on perf/in-book-search-scan-btn-search2 @4f51d466c; parts B (rest of lib/search) and C (background indexing/search_feedback) NOT started — see "left" below.
branch: perf/in-book-search-scan-btn-search2 @ 4f51d466c13597e1ea7a050fcf758bfbd5e8cbc4 (from upstream/dev cd5783445; 4 commits: test+win1, test+win2; win 2 can be dropped by dropping its 2 commits)
PR title: חיפוש בספר: ניקוי שורות בלי RegExp, ואות נוספת נבדקת רק בשורות שנמצאו
NO-PR / no comments by the worker. Independent of btn-nav (perf/in-book-search-reader-lines-btn-nav): no conflict (merge-tree); btn-nav changes where the lines come from, this changes the scan — they add up.

## Wins (normal; flutter test with the real engine, v44 text, 1 core, 3 launches x 7, interleaved; medians)
| # | action | book | before | after |
|---|---|---|---|---|
| 1 | first in-book search, whole-book word (פרוזבול) | משנה ברורה / בית יוסף / מיקרופדיה תלמודית / דור המלקטים | 225 / 1,003 / 1,222 / 1,833 ms | 157 / 675 / 905 / 1,313 ms (-26..-33%) |
| 1 | cleaning all lines (part of every first search and first search after tab return) | same | 107 / 547 / 730 / 1,029 | 42 / 246 / 424 / 514 (-42..-61%) |
| 2 | typing a word letter by letter, keys 2..n summed | 42 books x 8 words | 30,465 ms | 18,879 ms (-38%); e.g. MT פרוזבול 1,763 -> 761, DM פרוזבול 3,074 -> 1,417 |
Weak profile: NOT measured with the action probe (no app build in this run). Weak-like check instead (cpulimit -l 40 on flutter_tester + taskset 1 core, 2 launches x 5, harness/weak_like_first_prozbul.tsv): first search פרוזבול משנה ברורה 498/581 -> 423/398 ms, בית יוסף 2,466/2,529 -> 1,790/1,779 ms (-29%). Both wins remove CPU work only (a RegExp pass per line; RegExp runs on lines that can not match), in the search worker isolate; nothing is added on the UI thread, no frame, no background work, no warm-up. ANDROID/Windows: pure Dart, no platform code.
Net lib lines: +76 -10 = +66 (win 1: +9, win 2: +57) — over +40: win 2 is the one to drop if the maintainers find it too much for -38% typing on big books.

## Equality (QUALITY FIRST)
- win 1: 266 books / 616,069 lines of v44: new removeSearchInvisibles == old RegExp on raw line and every cleaning stage, 0 diffs; sha256 of all cleanLineForSearch output identical before/after (836d12d9a0f41f27ec4800b0653cfa40a0f95cdb6bc1156015ba5ef4f4fe33f7); 211 lines contain invisibles. Exhaustive unit test over all 65,536 UTF-16 units.
- win 2: 1,428 (book, typed prefix) pairs on 42 books (8 words incl. final letters), results+snippet+address+offsets+lineLength+truncated identical, 0 diffs. Proof by the engine's literal_charwise_pattern (BODY). Guards: partial (in-word) only, >=2 chars, no edge space, Hebrew letters only after nikud removal, no holy-name placeholder, pattern without lookbehind, same contentId and range, previous scan complete and not truncated.
- What QA should try to break: a query whose engine pattern for Q+c is NOT phrase(Q)+..., e.g. any letter the engine expands (none found: every Hebrew letter is push_escaped_char); a holy name typed in parts (יקו -> יקוק: key null for יקוק); final letters (מל -> מלך -> מלכ: מלכ does not start with מלך -> full scan).

## Candidates looked at
| candidate | numbers | verdict |
|---|---|---|
| removeSearchInvisibles RegExp -> loop | 50-60% of cleaning (333-607 ms per big book) | DONE (win 1) |
| next key = only lines of the previous key | keys 2..n -38% | DONE (win 2) |
| RegExp flags (caseSensitive/unicode) | 0% difference (rx2.dart) | rejected: no gain |
| one RegExp over the joined book instead of per line | 0% (rx.dart) | rejected: no gain, and cross-line semantics |
| literal prefilter (contains of the query) | contains 20-180 ms vs regex 400-1200, but regex finds more (quotes, final letters) | rejected: not exact without re-implementing the pattern |
| debounce 250 ms adaptive (lead) | not measured | left: needs the real app (flicker/letter delay) |
| stripInlineNotes / removeHtmlTags / removeVolwels / collapse | 82-133 ms each on DM | fine (already loops / fast paths) |
| _buildCache listEquals + heading pass | not split | left |

## Left (PARTIAL) — continue from here
- Section A actions not measured in the real app: 1 open pane, 4 key->highlight in text, 5 list rebuild, 6 next/prev result, 7 whole words, 8 only this section, 9 clear, 10 close, 12 advanced (engine), 13 user regex, 14 PDF; weak profile for all (probe >= 68c650bb3); the double TextBookLoaded per key; two open books cache swap; debounce lead.
- Section B (lib/search rest) and C (lib/indexing, lib/search_feedback background) — not started. FILES.tsv lists what was read.
- How to reproduce: prbody harness/ (dump.py reads v44 line_content with python zstandard; *_test.dart go to test/zz_local/ of a worktree, need the engine: cargo build --release in ~/.pub-cache/hosted/pub.dev/otzaria_search_engine-7.6.2/rust, and libgtk-3-dev for native assets). Commands: `REPS=5 flutter test test/zz_local/scan_bench_test.dart`; first_test.dart with QUERY=פרוזבול, swapping lib/utils/text/text_manipulation.dart dev/branch; `WORDS=... BOOKS=... flutter test test/zz_local/narrow_test.dart` (same process compares narrowKey null vs set).

## Suite
win-1 head 1f7de8fd9 (same tree as wip 727117324): flutter test test/search test/text_book test/utils test/personal_notes test/search_feedback -> +9530 ~53 all passed.
final head (tree of 4f51d466c = wip 9536d170e+fixup): same command -> +9534 ~53 all passed (4 new tests).
