# 31.12

## hang8547
Public text of #8547 (read it on the public API): repeated UI hangs of 7 to 11 seconds in 0.9.98 on Windows 11 Home with 4 GB RAM. Main isolate: PluginCorrectionSessionService._rejectEditDuringProcessQuit <- PluginSystemBloc._endCorrectionSessions. One sample only, so the name can be where it was caught and not where the time goes.
1. What calls _endCorrectionSessions, how often, on which thread, with what data size (sessions, plugins, files). Is there a loop, a synchronous wait or file access? Does it run at start, at exit, on every plugin event?
2. Measure on dev and on the tag of the report, with many plugins and many sessions, memory limited (cgroup 1 GB). Which later commit changed it (git log -S)?
3. Real cause -> failing test, fix at the root. No cause provable -> say so with the numbers; no guess fix.

## lib7988b
Bshlomecha (maintainer) on #7988, 27.12 13:25Z, asks us to open the PR in SeforimLibrary: the change was already merged in otzaria-library#1942, but only in get_from_export.py, so it never reached the database. Include also: 'הפלאה שבערכין' (same structure) and the chapter names of 'תקון מדות הנפש' from section_titles.json. In find-ref the entries should come AFTER the names of books: check how the ranking treats about 8,300 new headings, one-word entries above all, and say what is needed there.
Start from the patch in prbody/lib7988-fix, rebase on the newest upstream of SeforimLibrary, tests first. Counts before and after per book (headings, lines, links that point to a heading), and that no other book changes. PRIVATE REPOS rules of LIB_BUILD.md. The coordinator opens the PR.

## lib7050
Nathaniel-260, 24.12: check again only after the change of the library design. It is on dev now (reporters already write about the new library). Does the library still jump when the books of a HebrewBooks folder are added in the second load phase? Reproduce on the latest dev with the test of branch fix/library-hebrewbooks-second-phase-7050 @ 74216215b (find the exact name with git ls-remote). Still there -> port the fix as small as possible, new branch, table before/after. Gone -> which commit solved it, proof, and the issue goes on the closing list.

## audit31
The owner sees 228 open issues without an open PR and wants them solved. Go over your part one by one and give EVERY issue one line in TABLE.tsv: number, title, class, proof, next step.
Classes:
- FIXED: solved on dev. Commit + a check you ran yourself (test or real code path), not only a similar title. Goes on a closing list, nobody closes anything now.
- FIX NOW: a real bug that needs no decision by a maintainer. Reproduce it first. Up to ~60 lines: do it at once, one branch per issue with a test that fails before (FIX.md), branch name + SHA in the table. Larger: write the section for the queue (cause with file:line, what to do).
- ANSWERED: we marked it WAIT and a maintainer or the reporter has answered since. Quote the answer with its time, and what it frees.
- WAIT-MAINT: a real decision is missing. One short question in Hebrew that can be answered with yes/no or a/b, plus our recommendation. Check first that it was not already asked.
- SUGGESTION: a wish without approval of a maintainer: no code. One sentence: does it exist already (exact path in the app)?
- LIBRARY: text or data of the library; which repository, how large the change.
- REPORTER: cannot be reproduced; what exactly is missing.
Look at old notes first (git grep the number in notes/ and prbody branches): old results with a ready branch that never became a PR are the best finds: rebase, run the tests, put them in the table as FIX NOW with the SHA.
Order: 0.9.99 bugs, other bugs, the rest. Push TABLE.tsv after every 10 issues. Check open PRs for overlap before every fix. Never mention palmoni5 with an @. No comments, no PRs.
Part a: 8574 8565 8563 8561 8559 8558 8557 8554 8550 8542 8537 8532 8531 8530 8527 8526 8521 8508 8501 8490 8489 8487 8483 8479 8475 8474 8468 8467 8458 8455 8454 8450 8449 8442 8429 8422 8420 8418 8414 8413 8412 8410 8408 8404 8403 8401 8399 8398 8393 8389 8380 8377 8375 8374 8371 8370 8366
Part b: 8365 8363 8360 8355 8353 8352 8351 8348 8341 8333 8331 8330 8329 8328 8327 8326 8291 8290 8289 8284 8280 8276 8275 8257 8237 8234 8231 8228 8210 8204 8201 8197 8188 8186 8184 8181 8179 8177 8176 8170 8168 8166 8159 8152 8137 8132 8085 8080 8077 8066 8060 8043 8041 8037 8016 8006 7979
Part c: 7976 7975 7948 7947 7944 7942 7929 7891 7887 7881 7878 7876 7874 7870 7868 7867 7845 7835 7783 7695 7689 7679 7671 7625 7560 7494 7397 7390 7318 7261 7254 7209 7194 7096 7036 7033 6980 6974 6695 6433 6351 6272 6269 5994 5982 5595 5589 5565 5538 5498 5322 5303 5216 2877 2835 1478
