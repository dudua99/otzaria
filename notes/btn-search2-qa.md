# btn-search2 qa — in-book search: one PR from two units (24.12, coordinator)

Branch `perf/in-book-search-scan-btn-search2` @ 4f51d466c, prbody/btn-search2-fix. NOT by the session that wrote it. I read all the code and the engine's
`literal_charwise_pattern`: the pattern is a function of the normalised key, the key is letters only, a prefix match is really necessary. Accepted in principle.
1. **One PR with btn-nav**: when prbody/btn-nav-qa is READY, make branch `perf/in-book-search-btn-search2-qa` = upstream/dev + the btn-nav QA head + these 4 commits
   (rebase, no merge commit). If btn-nav is not ready yet: QA this branch alone and say so.
2. Try to break win 2 (section 0 of notes/btn.md): with the REAL engine compare narrowed against full scan for every prefix of ≥ 300 random words taken from the
   books themselves (also words with nikud, gershayim in the text such as רש"י searched as רשי, maqaf, final letters in the middle: מלךי), on ≥ 60 books incl. personal
   ones; results, order, snippets, offsets, truncated flag identical. Cases: paste of a longer word, two books open in turns (contentId), change of
   "רק בחלק זה"/range, content reloaded with display changes (nikud removal, holy-name style), canceled scan between two keys, exactly 1,000 results.
3. Real app with the action probe (perf/action-probe-btn ≥ 68c650bb3), dev against the combined branch, normal ≥5 launches, weak ≥3: open pane → first search
   (big book), then type פרוזבול letter by letter (time per key until the list is updated), memory. No action slower.
4. `lastScannedLines` is a counter in production only for tests: keep it only if there is no simpler way to prove the narrowing in a test.
5. analyze, format, ui_lint, related suites, merge-tree with the open PRs (#8046, #7939, #8120, #7528).
BODY: one Hebrew text for the whole in-book search (what the user feels first, one table of times, short proof), shorter than the two of today. Title suggestion:
"חיפוש בתוך ספר: החיפוש הראשון וכל אות נוספת מהירים יותר". `Refs #1692`. Result prbody/btn-search2-qa.

24.12 16:45 COORDINATOR: prbody/btn-nav-qa is READY @ fbe043e73 (reviewed, accepted) → point 1 applies now: build the combined branch. Its body has the numbers and proofs to shorten.


## HANDOVER 24.12 20:15 (the previous worker was stopped at 17:00Z by the usage limit; its container is gone, only what is pushed exists). Start here, do not start over.
The full progress log is claim-old/qa-btn-search2-2412-3:CLAIM.md. NEW RULE for every unit: push the probe scenario, the measuring script and each finished TSV to wip BEFORE the next long run (two units lost two hours of measurements tonight).
Combined branch perf/in-book-search-btn-search2-qa @ e637352af. Equality is finished and valid: 6,446 + 2,491 requests, 0 differences; merge-tree, format, analyze, ui_lint clean.
LOST (never pushed): the probe scenario qa_search2_test.dart, its results and the suite logs.
LEFT: (1) write the scenario again (open a book, open the search pane, first search פרוזבול in בית יוסף, then keys 2..7) and push it first; (2) dev against the branch, alternating, normal x3 and weak x3 (not x5: three launches a side are enough here, the fix-side numbers exist in prbody/btn-search2-fix and prbody/btn-nav-qa); (3) test/text_book + test/search on the branch and on dev (not the full suite, CI runs it); (4) prbody/btn-search2-qa: VERDICT + one Hebrew BODY together with btn-nav, title "חיפוש בתוך ספר: החיפוש הראשון וכל אות נוספת מהירים יותר".
