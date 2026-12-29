# 29.12, second list (owner: "solve all the issues, put the closed PRs in order"). Public file: no private report data.
Same rules as notes/new29.md. No PR, no comments. Result prbody/<K>-fix with VERDICT.md + complete BODY.md (hebrew).

## re8073c (#7883, PR #8073 closed 3 times; the owner approved the FULL solution, all stages in one PR)
Read all of Y-PLONI's review comments on #8073 (the last one has 4 failing scenarios, the earlier ones 4 + the backup restore), notes/re8073.md,
new28.md section re8073b and prbody/re8073b-fix. First port each of his scenarios to a failing test. Then one design: an explicit, persisted
disable/uninstall event with an id, consumed by every window and by the workspace store after a SUCCESSFUL load, never derived from comparing
lists; restore from backup and safe mode are not events. A tab with unsaved changes keeps its own warning. If one scenario cannot be closed,
NOT READY with the reason. Independent QA is a must. Biggest risk = loss of a saved tab.

## re7915 (#7625, closed PR #7915: click on a category scrolls to it)
The search engine was replaced since then. Y-PLONI wrote that the navigation decision of #7625 is still valid and listed the faults (old
continuation after a frame, scan progress on another list, categories that merged results hide). Is it possible now with the new engine at a
fair cost? Measure first (time and pages loaded to reach a far category). If yes: new implementation, his faults as failing tests first.
If not: NOT READY with numbers and a two-line hebrew answer for him.

## re8253 (#8176, closed PR #8253: page shape shows the text only with the marks)
Since then #8314 #8317 #8319 were merged (faster link window at opening). Measure again on dev: time to text and time to marks, normal view and
page shape, warm and cold, 5 runs. Then the corrected version from the last unit against it. READY only if the text is not later than dev
by more than 5% and his two findings (columns-only commentators, focus) have tests. Else the numbers and a short hebrew answer.

## 8138b (ready branch, #8298 is merged now)
fix/find-ref-tractate-initials-after-al-8138-on8298 @ f9946d5d6 (QA READY): rebase on dev, repeat the false match measure, new BODY. Small.

## 8405 in-book search shows only the first 1000 results, so a hit near the open place is not reachable
Reproduce on v44 (Beit Yosef, a common word). The list must reach every hit, or at least start around the open place; no setting. Find why
1000 was chosen (git log) and measure time and memory of the smallest design (lazy pages after the last row / window around the position).

## 8413 PDF scrolling became worse in 0.9.99+99900 (built from dev e34af2750, 27.12) against the build of 7.12 (b3c21f743)
Regression hunt: git log of the PDF reader, pdfrx patches, scroll physics and wheel handling between the two commits; measure wheel, trackpad
and drag on both (distance per notch, frames, end position). PR #8324 (trackpad scale) is open and may be a part. No report text beyond the issue.

## 8408 the option for the tabs at startup is said to be inactive
Only the first half of the issue: does the startup setting really work (all values, several windows, workspaces, pinned tabs)? Find how it can
look disabled. Bug: fix. The limit on the number of tabs is a suggestion: say only what exists today.

## 8403 + 8422 (scout, one unit "scout29")
8403: Sukkah as PDF, a commentator in the side pane shows only a small part of the page. Check on v44 which line range a PDF page gives and which
segments of each commentator are linked; app or data? 8422: the button of continuous reading exists only for Tanakh and Talmud: is that by design
(git log), and what would break if commentators had it? A table of facts, fix only if it is a clear bug.

## 8284 vowels typed in the search
Does a word typed with vowels find anything in every kind of search (smart, in-book, library, find-ref)? If typed vowels break the search it is a
bug: strip them in the one place all searches share. If the wish is a vowel-exact search it is a suggestion: say so.

## flaky29 (#5216, list of CI jobs that failed and passed on the retry)
Group all comments by test, take the ones that came back 3 times or more in the last 3 weeks, find the real cause of the top three and fix the
test or the code. No longer timeouts as a fix. ONE branch for all.

## sug29 (research only, no code)
#8417 #8416 #8414 #8410 #8404 #8398 #8376 #8374 #8366 #8365 #8352 #8348 #8341 #8328 #8326 #8291 #8290 #8289 #8274 #8184 #8170 #8041 #7689 #7209
#7096 #6974 #6433. For each: does it exist already on dev (then the exact path for the user), is there a maintainer decision (quote), and if
not: the smallest design without a new setting, size S/M/L, files, risk. Result prbody/sug29-fix: one hebrew table sorted: exists / decided and
can start / needs one yes-no question (write the question) / recommend no. Be short.

## 8401b (#8401, after prbody/8401-fix: two real ways to an endless scroll were proven in a widget test)
Continue from wip/fix-8401 @ 1d65c0769. The user step for (b) is simple: a mouse click on a commentator below the text while the arrow is held;
for (a): the opposite arrow is pressed and its KeyUp goes to another window. Both match the report ("only a restart stops"). Turn both into
failing tests through the real reader (CombinedView), check also PDF, page shape and the side pane, then the root fix that the last unit
describes: remember only arrows this widget itself received, and stop the hold when the focus goes to a descendant that handles arrows. Keep
key repeat and the change of direction. BODY: Refs #8401 and say honestly that the reporter's own steps are not known.

## flaky29b (#5216; the coordinator read the logs of 28 failed "Test (shard)" jobs, 14.12 to 27.12)
About 20 of 28 are not tests: exit 100 (apt), 22 / 35 (curl) or a checkout problem of the runner, mostly 15-16.12 and 24-27.12. Real test failures:
- test/text_book/view/page_shape/page_shape_super_commentary_wait_test.dart: 16.12 ("החלפת האב היחיד ... משמרת את הטור bottom", "מפרש שמור שאינו
  ברשימה ... אינו נתקע") and 27.12 ("... bottomRight", "משחזר מפרש על יחיד בטור left"). That run also passed the 32 minute limit.
- test/semantic_search/semantic_drive_files_test.dart: 22.12 and 25.12, "ביטול אינו משחרר כונן לפני שקריאה חוסמת באמת חזרה".
- test/reports/link_target_report_dialog_test.dart: 27.12, "a preview reports the book containing the anchor" main=true/false, hung 10 minutes twice.
- once each: test/data_providers/custom_folder_add_worker_test.dart (16.12), test/utils/file/plain_text_book_off_main_isolate_test.dart (21.12).
First three: find the cause (repeat under CPU load, --concurrency as in CI, random order), fix the cause in the test or in the code. Not a longer
timeout, not a retry. Check git log whether one was fixed since. ONE branch. Say in VERDICT which fix is a real bug of the app.

## 8138c = section 8138b above (the old key has an old result; take the branch ...-on8298 @ d7c6a14dd or f9946d5d6, the newer one)
## re8253c = section re8253 above (the old key has an old result: prbody/re8253-fix, branch fix/page-shape-initial-links-8176-v3)

## re8307 qa
Y-PLONI found a second fault: choosing an outdated entry of the list is refused, but it still changes the target of PageDown (page 1, outdated
choice of page 5, PageDown goes to 6 instead of 2). The result does not mention it: test first, fix if it is still there. Take the REAL SHOTS.
The Android check is done by the coordinator.

## lib8399 (library data, SeforimLibrary, branch otzaria)
"ביאור הגר"א על שולחן ערוך אורח חיים": 0 of 9,476 links have an anchor, in the other three parts 95-99%. The book has three levels in OC (siman,
seif, letter) and two in the others. Make the anchor step handle three levels, count before / after, verify 30 random anchors against the text.
Patch + body in wip/fix-lib8399 and prbody/lib8399-fix, no push to that repo. Do not touch the linker.

# Added 29.12 13:00 (resume)
## 8429 (search in the library shows links to the HebrewBooks site although a local folder is set)
No milestone, bug, owner approved new issues. Read the triage in the issue body. Path: DataRepository.findBooksAndCategories, FileSystemData.getHebrewBooks
(folder scan, PdfBook when a file is found). Find the real cases where a book that IS in the folder still opens the site: file names (number only, prefix,
subfolder, upper case .PDF, "Hebrewbooks_org_123.pdf"), folder set after the list was cached, folder on a slow or missing drive, a second window. Failing test
first. If a book is not in the folder and therefore stays a link, that is by design: say so in VERDICT with the numbers and write one short question for the reporter.
## Shots rows (8412s, re7915s, re8073cs, re8307s)
Code and QA are done. Only REAL SHOTS before / after of the built Linux app with library 44, per the "REAL SHOTS NEEDED" comment in prbody/<K>-qa BODY.md.
Push the images like in earlier rows, put pinned links into the BODY, remove the comment, result in prbody/<K>s-fix (VERDICT.md + full BODY.md). No code changes.
If the shot shows a fault: NOT READY and describe it.
