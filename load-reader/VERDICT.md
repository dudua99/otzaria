READY
load-reader (worker 00-A, 27.12). Branch perf/reader-loads-load-reader @ 84217ca52 on upstream/dev 5d32e38bf, 2 commits: 981f8f77a test (fails on dev), 84217ca52 fix. lib net -1 (+6 -7), text_book_bloc.dart only.
PR title: ביצועים: חלון התוכן שנטען זה עתה מספיק עד שהגלילה מתקרבת לקצהו
Root cause: isContentWindowSufficient (84fdad04c, kept by 6dc6fb414) asked the loaded range to reach 60 lines BEYOND the wanted window, but a load brings exactly that window -> a fresh window never sufficed: every visible-lines update re-read core + 120 behind + 260 ahead (3 requests) and, when one new line came with it, a new contentVersion = full reader rebuild. Until the warm-up covers the book; ALWAYS in split view (allowBackgroundWarming: !isSplit) and in the library preview. Plus the first window (80/180) was smaller than the regular one, so the start of every book was read again twice right after opening.
Fix: the threshold is a margin inside the window (reload when < 60 loaded lines behind or < 200 ahead); the new condition is implied by the old one, so nothing is ever read more. First window = regular 120/260 (two constants removed).
Numbers (deterministic counts, real v44):
| action | dev | branch |
|---|---|---|
| harness: open בראשית / ברכות / משנה ברורה, range reads | 9 / 11 / 34 | 5 / 7 / 30 |
| harness: scroll 200 steps right after opening משנה ברורה@9000: reads, states | 618, 413 | 37, 219 |
| harness: same in שו"ע או"ח@2500 | 500, 378 | 24, 219 |
| harness: 5 tab hide/show, ברכות / משנה ברורה | 20 / 44 | 5 / 29 |
| real app normal: scroll just opened משנה ברורה@9000, content requests / content re-applies / UI-thread CPU ms (cold, warm) | 390, 402 / 130, 134 / 8,073, 8,798 | 18, 18 / 6, 6 / 6,975, 6,689 |
| real app normal: open בראשית, content requests / re-applies / states (cold, warm) | 16, 11 / 6, 3 / 19, 14 | 5, 5 / 0, 0 / 16, 12 |
| real app WEAK, scroll just opened משנה ברורה@9000, 3+3 interleaved launches, median [range]: ui_cpu_ms / max_build_ms / ui_block_ms | 8,546 [8,420..9,017] / 97 [88..103] / 230 [196..284] | 7,236 [7,176..7,525] / 65 [13..68] / 193 [123..208] |
| real app NORMAL, same action, 3+3 interleaved: ui_cpu_ms / max_build_ms / ui_block_ms / rss_mb | 10,086 [9,817..10,334] / 34 [33..35] / 76 [76..85] / 828 | 7,905 [7,864..8,122] / 22 [19..26] / 52 [50..52] / 848 (warm-up no longer starved, more of the book loaded) |
Only 3 launches per side (not 5): the deterministic counts carry the proof; QA should repeat the weak/normal pairs with weak_pairs.sh (5 per side).
Tests: test/text_book (-j 2, real code, both worktrees clean): branch 4,166 pass / 1 skip / 0 fail; dev 4,163 / 1 / 0 (+3 new). New file on dev: 2 of 3 fail (1,408 re-read lines; 30 vs 9 requests), the 3rd (loads ahead near the edge) guards the fix.
analyze / format clean on touched files, ui_lint exit 0, baseline unchanged. merge-tree vs all 44 open PRs: no new conflict (#6319 #6220 conflict with dev already, same as before).
Ledger: LOADS.tsv (14 loads of the area with who uses them). Other candidates, NOT done (numbers in LOADS.tsv): (a) Shamor Zachor catalog at the first reader open: 587 statements, 250-380 ms CPU in a fresh isolate, only for the icon of one toolbar button -> load-tools / owner; (b) commentators list query 40-180 ms per open: SQL rewrite 80->60 ms only, needs a covering index in SeforimLibrary (load-db); (c) tab show re-warms the whole book after the hide released it (משנה ברורה 28 chunks per show) - memory policy 55fbd0aa5, maintainers; (d) a pending content reload runs before the previous range is applied and reads the window once more (seen once per reload in the harness) - small.
Links (load-links, 00-D) not touched.
Reproduce: wip/fix-load-reader load-reader/ (README.md, run_harness.sh + lr_open_probe_test.dart, load_reader_test.dart + sqlite3-ledger.patch + local-ledger-lib.patch for the real app, split_ledger.py / split_events.py, weak_pairs.sh).
