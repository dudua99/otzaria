# 01.01.2027
The rules of notes/dec31.md stay. No new work on crashes or hangs, none on accessibility, no issue that is assigned to another person.

## shots8669
Branch fix/calendar-no-reminder-8669 @ ef222c944d, QA READY. The comment REAL SHOTS NEEDED in prbody/rem8669-qa:BODY.md says what to show: before (dev) and after, real app on Linux under Xvfb, Hebrew. Publish in qa-shots/8669, put the picture links into BODY.md instead of the comment, result prbody/shots8669-fix with the whole BODY.md.

## rep8626
#8626: read the issue, find the book and the line in library v45 (and v44), compare with the source text of Sefaria/Otzaria: is the word missing in the data, lost in the import (SeforimLibrary) or only in the display (a mark or tag swallowed)? The display is ours: fix with a failing test, branch fix/missing-words-8626. Data or import: say exactly where, with line id and the raw text, and which repository. #8662: which books, are they in the library under another name? No comments.

## rep8366
For each of #8366 (search result narrowed to the Talmud still brings others), #8352 (notes), #8414 (quick copy): reproduce on dev with library v45 as the reporter wrote. A fault: failing test, smallest fix, one branch per issue (fix/<short>-<number>), result prbody/fix<number>-fix. Not a fault but a wish: one line with the smallest possible change and the question to the maintainers. Look first whether it is solved already (commit). No comments.

## union0101
perf/round-0101 @ 65bc22bddf on dev b9993cfda. flutter analyze; full suite -j 2, in parts if the time is short, every part also on dev; only failures that dev does not have count. Name the pair of commits that causes one.

## speed43 / speed44 / speed45
Quality first: nothing the user sees may change. Read the older TABLE.tsv files first, do not measure again what they settled. A counting test that fails on dev before every change. Only work that is really removed, no cache that only hides it.
- speed43: opening a second window, moving a tab to another window, switching a workspace with 20 tabs, restoring at the start.
- speed44: opening every tool for the first and second time, every letter typed in gematria, dictionary and acronyms, changing a unit in the measures.
- speed45: the app open for 10 minutes with a text book, a PDF and the calendar, no input: which timers, pollers, streams, database reads, file checks and frames run, what for, and what can wait or stop. One core. Table: source (file:line), how often, cost, needed or not and why.

## toldot8662
Otzaria/toldot-gedolei-yisrael, data/entries/Q4669081.json, fields.works: missing are Yad Avraham (Shulchan Aruch, Yoreh Deah), Yad Eitan and Nachal Eitan (Mishneh Torah). The library v45 holds them under author 1353. Read the rules of that repository first (sources, editions, decisions of editing, queue) and how our merged PR #14 was made. Every work needs a real source that says it is his: no source, no entry, say so. Check how the titles must be written so that bookForWork of the app finds the books. Only this entry. Run the checks of that repository. Branch data/works-maskil-leeitan-8662.

## prcheck0101
For every open PR of dudua99 (not 8436, and the accessibility ones 8576 8595 8597 8598 8601 only to read): is there a word of a maintainer without an answer or not done; is the body still true after later commits; does it still do what the issue asks; is the fix perhaps in dev by now in another way; merge-tree and analyze after a merge with the newest dev. Table: PR, state, what is missing, who has to act. Repairs only as a proposal with a branch wip/prcheck-<PR>.

## speed46 / speed47 / speed48
Same rules as speed43 to speed45; older TABLE.tsv files first.
- speed46: every letter in the search field of the library, every filter, sorting, hidden books, a library with personal books.
- speed47: first opening of every settings page, every switch and slider: what is rebuilt, saved or read more than once.
- speed48: start after the library file was replaced: what is read, checked, hashed and built again, in which order, what blocks the first frame (AGENTS.md, startup path). Measure and a table first; code only where work is really not needed.

## dead0101
As dead32: proof for every removal (references in lib, test, tool, integration_test, plugins API, dynamic use by name). Nothing that a plugin can call. One commit per subject.

## sweep0101
Table of every open issue without a PR: number, kind, why nobody works on it, proposal. Crashes and hangs (owner stopped them), accessibility (a maintainer stopped it) and issues assigned to others: only the number. Real faults with milestone 0.9.99 or label bug: reproduce on the newest dev, write a proposed row.

## wait0101
Every WAIT-MAINT, WAIT-REPORTER, WAIT-USER in QUEUE.md: read the thread to the end. ANSWERED (quote, what follows), SOLVED (commit and proof), STILL WAITING. No reminders, no comments.

## fresh0101
Read the merges 30.12 to now, ours as well. Only faults that a failing test proves; no style, no crashes or hangs of the reports, no accessibility. At most five, the worst first, each with the test on wip/fresh-<n>.

## speed49 / speed50 / speed51
Rules of speed43 to speed45, older TABLE.tsv first. Count what is built, read or saved more than once. speed50: 1,000 notes, 1,000 bookmarks, full history. speed51: what is saved twice at closing; nothing that could lose data.

## func40
As func39. If only widget trees are left: say so with the list and stop.

## tests0101
The failures that return in every QA (root, pwsh missing, release/installer, flaky timing): cause of each, and a proposal. All test repairs go into ONE PR. Branch wip/tests-0101. No test is weakened or skipped to make it pass.

## When a push of a result is refused
Do not look for another way. Write the exact message and the verdict in two lines into the claim if that push is allowed, and stop. The coordinator reports it to the owner.

## dev at cc6608c2c does not compile one test
test/tzurat_hadaf/daf_selection_actions_test.dart uses DafBookLayout.pairs, removed by #8577. The repair is in #8584 of Y-PLONI. Not a fault of your branch, do not open a PR for it. PR #8678 (perf/round-0101) has a new head: rebased, speed44 46 47 added.

## fix8445 / fix8617 / fix8157
Proof and place: prbody/fresh0101-qa, parts 1, 3 and 2; the failing tests are on wip/fresh-1, wip/fresh-3, wip/fresh-2. Bug procedure of AGENTS.md: test first, smallest repair at the root, all callers.
- fix8445: behaviour wanted in #7625 stays: a click scrolls to the category without filtering. A click while the results load must not be lost: keep the last click and do it when the loading ends; a new search or a new click replaces it. Never filter instead of scrolling without saying why.
- fix8617: the library HAS such headings (v44, tocText): "פרשת נצבים וילך", "פרשת חקת בלק", "פרשת תזריע-מצורע", "פרשת דברים ואתחנן"; and names of two words: "פרשת לך לך", "פרשת שלח לך". 122 table entries, 16 in alt_toc. Both portions must be found, also with the joining letter, also parent and child heading. What #8617 repaired stays repaired.
- fix8157: what the dialog shows and the user approves is what is removed. The protection against a plugin that came into use after the list was made stays for the unused-only removal.

## union0101s
Full suite of the branch and of dev cc6608c2c or newer, analyze, format, ui_lint, split_check of each of the twelve (split33 to split38, func35 to func40), merge-tree with every open PR, above all our #8510, #8641 and #8678. One BODY.md for the joint PR in Hebrew: table file, lines before, lines after, where it went; second table for the methods. Renamed private names: list them. Refs #1692.

## lib7929
Y-PLONI 30.12: not in "לימוד יומי", put it in "ספרות עזר". Find where the category is set (otzaria-library or SeforimLibrary), look first for an open PR of Bshlomecha. Patch and proof with a built catalogue or the script of that repository. Nothing else is moved.

## solved0101
For each: read code and tests in dev, SOLVED with commit and a test that fails without it, or NOT with the reason. 7887 7876 7254 7881 stood on the list "do not close": say exactly what is missing for the reporter.

## speed52 / speed53 / speed54
Rules of speed43 to speed45, older TABLE.tsv first.

## bug8683
Report 0.9.99, library 45, Windows: when the Name is shown in another form, the cantillation marks of the Tanach disappear; with the other names (the setting for names that are not erased) they stay. The reporter did not say which form. Place: lib/utils/text/text_manipulation.dart, _holyNameReplacement. Reproduce every form on real verses of the library text (all marks, also meteg, sof pasuk, maqaf) as a table: form, marks before, marks after. Read the history: is the loss in a form a decision (the comment there says so for one form)? A form that has letters to carry the marks must keep them: that is a repair, tests first. A form that drops them by a written decision: no change, two options for the maintainers in the result. Also copy, print, export, search highlight and the note anchors: positions must not move. Write the Name only as the code does, never in the title or the texts of the PR.

## limud7929
lib/library/bloc/library_state.dart:257 (placeholder) and lib/search/utils/search_catalogue_order_helper.dart:24. Users with library v45 and older still HAVE the shelf: what do they see after the change? Only if nothing gets worse for them. Otherwise write when it can be done.

## fresh0101b / fresh0101c
Rules of fresh0101: only what a failing test proves, at most five, each test on wip/freshb-<n> or wip/freshc-<n>.

## speed55 / speed56 / speed57
Rules of speed43 to speed45, older TABLE.tsv first. speed55: look at the open PRs #8584 and #8682 first, do not touch what they change. speed56: #8676 is open, do not touch the touchpad.

## func41
As func40; the candidates are in its TABLE.tsv.

## tests0101 and QA on root
RECIPE.md of prbody/tests0101-fix: ordinary user, zstd, pwsh, clean PATH. Use it from now on for full suites.

## dev does not compile one test (01.01)
test/tzurat_hadaf/daf_selection_actions_test.dart:275 on dev 1c6c0fe91 (DafBookLayout.pairs). Every branch meant for a PR carries this one line repair (cover instead of pairs), as its own last commit, until #8584 or the revert #8690 is merged. Check dev first: if it compiles again, leave the line out.

## noteline0101 / noteedge0101 / notemove0101
Proofs: wip/freshb-2, wip/freshb-3, wip/freshb-4; mechanism in VERDICT.md of prbody/fresh0101b-qa (read it, it corrects the scout in two points). One problem = one branch, the failing test of the scout is the first commit. Our open work on the same files: none; #3036 and #8337 of mmichaelush touch the files, not these functions: small diff, merge-tree against both. notemove0101: first decide from the code what the user should see when the book file is missing (the same refusal as loadFailed?); if it is not clear, no code, write the two options.

## outline8225
Proof wip/freshc-2, mechanism in prbody/fresh0101c-qa. Compare the active entry for a path of any length. Keep: opening the chain when the entry really changed, two level behaviour, search in the outline.

## wal8689
Reproduce with the real close path (window_listener _closeWritableDatabases, UserStateDatabase.close, closeWithCheckpoint): which connection is still open (writer isolate, second window, reader)? Measure: size of -wal after the close, is there data in it that is not merged? Linux first, and a small windows-latest run on a tmp/* branch if Linux does not show it (time limit, no orphan runs). If the files stay empty and nothing is lost, say so plainly: then it may be no fault. Never touch the 15 seconds watchdog.

## toc8627
Run the two tests of wip/freshc-1 on the head of #8627. Pass: a branch with only the tests on top of that head. Fail: the smallest repair on top of that head. Do not push to the PR branch.

## bar8397
Nathaniel-260 asked whether the heights in the bottom bar are equal. Widget test that measures the height and the baseline of every label and icon at 320, 360, 420, 600 and 900 px, text scale 1.0, 1.3 and 2.0, before and after the branch of #8397. Table and screenshots to qa-shots/bar8397 (only links in the result). If they differ: the smallest repair on a wip branch.

## fresh0101d
Rules of fresh0101c, its BODY.md lists what was read. At most five faults, each with a failing test on wip/freshd-<n>.

## split39 / func42
Base: refactor/round-0101 (not dev), because twelve branches are waiting there. Files and methods not touched there or by func41. Rules of split33 and func32.

## keyed8239
Proof wip/freshd-1; mechanism and a tried repair in VERDICT.md of prbody/fresh0101d-qa: the condition on the library version is needed, a set of the installed version must not offer a button that does nothing. Our open #8510 moves semantic_search_repository.dart in parts: merge-tree against it, smallest diff.

## zoombar0101
Found by speed56 (its VERDICT.md, last finding). First prove it in the real app on Linux (openbox, window manager, a book that opens fitted to the width). Not reproducible: say so, no code. Read the history of UpdateZoom and SetShowZoomBar. Base: perf/pdf-0101 only if the repair touches the same lines, else dev.

## uploads0101
Found by tests0101: PluginFileServer writes to systemTemp/otzaria_plugin_uploads, one fixed name for every user. Reproduce with two ordinary users. Who reads this path (plugins, clean up at start, second window)? Keep what they rely on. The queue is for a fault: if a second user on one machine is the only case, still a small repair, no new setting.

## fresh0101e
Rules of fresh0101c. Merges into dev from 30.12 00:00Z on. Leave out: crash and hang work, accessibility, the linker. Look at the open PRs first (#8584, #8682, #8690). Each test on wip/freshe-<n>.

## speed58 / speed59 / speed60
Rules of speed43 to speed45; older TABLE.tsv first (speed52, speed53, perf29, perf30). Leave alone what 8678 and the READY-WAITS speed rows change.

## split40 / func43
Base: refactor/split-round-0101 (the open PR) plus split39 and func42 if they are ready. Files and methods not touched there.

## sweep0201
Like sweep0101 (its TABLE.tsv first). Every open issue without an open PR: new words of a maintainer, a reporter who answered, a milestone that was set, a fault that dev repaired meanwhile (name the commit and prove it with a test). Table: issue, state, what to do next, who. Leave out: crashes and hangs, accessibility, the linker, issues of palmoni5, 1.1.0.

## fresh0101f
Rules of fresh0101c, each test on wip/freshf-<n>. At most five faults. Leave out crash and hang work, accessibility, the linker.

## tmpdirs0101
Found by uploads0101 (#8697): otzaria_font_faces, otzaria_update and more. Same repair as #8697 (uid in the name on Linux). Base: fix/plugin-uploads-private-temp; move pluginUserTempDir to a general place only if that stays a small diff. First prove with two users which of them really fail; a folder that works for both stays as it is.

## speed61 / speed62 / speed63
Rules of speed43 to speed45; older TABLE.tsv first. New base: the head of #8678 (perf/round-0101), not dev: everything of the last rounds is there.

## split41 / func44
Base: refactor/split-round-0101 plus split39, split40, func42, func43 as far as they are ready. Files and methods not touched there.

## android8234
The branch waits since 29.12 only for a check on Android (line 2 of VERDICT.md in prbody/re8307s-fix, read also re8307-qa). Y-PLONI closed #8307 because the two parts of the back button took touches on less than 48x48.
1. Bring the branch to the newest dev on a new branch fix/pdf-back-touch-targets-8234 (cherry-pick, no force), plus the one line repair of the dev test while dev does not compile.
2. Android: the container has no KVM, ubuntu-latest of GitHub Actions has. One workflow on a tmp/android8234 branch (orphan, only on push to that branch, timeout-minutes 60, permissions: contents read, no secrets), API 34, integration_test with real taps: both parts of the button, edges and corners, next to the divider, RTL, both densities, PDF and text book. First the test on the code of the closed #8307 (it must fail there), then on the branch.
3. Full related tests, BODY.md with the two complaints of Y-PLONI and how each is answered. Fixes #8234. Delete the tmp branch; if the delete is refused, say so.
If the emulator does not start in two runs: stop, write what failed, and say so plainly.

## pairs0101
Heads of every open PR of dudua99, each pair: merge-tree, and for pairs that touch the same lib file a merge plus dart analyze. Table: pair, conflict yes/no, which should go first. No push to a PR branch.

## fresh0101g
Rules of fresh0101f. At most five faults, each test on wip/freshg-<n>.

## flaky0101
From the runs of Otzaria/otzaria and the comments of the bot in #5216. Each test: how often, which system, cause in the test or a real race in the app (proof: slow the read or the timer on purpose, as in #8678 for personal_notes_own_write_read). Repairs of tests on ONE branch tests/flaky-0101, one commit per test. A real race in the app: no repair, a line in the result. Leave out crash and hang work.

## speed64 / speed65 / speed66
Rules of speed43 to speed45; older TABLE.tsv first. Base: the head of #8678.

## split42 / func45
Base: refactor/func44 plus split41 when ready. Files and methods not touched there.

## 09:20Z, for everybody
- A scout or check row that ends without a code branch needs NO qa. Do not claim qa-fresh*, qa-pairs*, qa-sweep*. Take a free row.
- #8693 is now at 72f0b74ed6 and holds split39 to split41 and func42 to func44. New split and func rows: base = that head (plus split42 / func45 when ready).
- #8620 is built on reader-commentary-pane (#8606 of Y-PLONI), at his request. Its conflict with dev is expected. No rebase.

## indexrace0101
Found by flaky0101 (read its BODY.md). The run reaches the opening of the engine while the library update holds seforim.db, and ends in IndexingError "seforim.db is held for an external write". First show what the user sees in the app (message, state of the index after the update, does the index get built afterwards by itself). If the user sees nothing wrong and the index is built afterwards: no change, say so. Else: failing test, root, smallest repair (the run is stopped and comes back after the update, like a full replacement does with withIndexingSuspended). Not a hang row: if it turns into one, stop.

## seif0101
Found by fresh0101g: lineOpensWithSeifLetter (inline_section_markers.dart:23) does not know "(ג\')" or "(ג׳)" next to "סעיף ג". Count in the library first (v44, or v45 if you can get it) the lines that open with a letter and a geresh in brackets under such a heading. Zero lines: no change. Else failing test with a real line and the smallest repair. Every added marker form must not hide a mark that is not the number of the section.

## fresh0101h
Rules of fresh0101f. At most five faults, each test on wip/freshh-<n>.

## speed67
The last lines of TABLE.tsv in prbody/speed62-fix: 16 builders without buildWhen. Base: perf/settings2-0101 (uses SettingsState.changedForReader). For each place first a test that counts. A field that the place shows must still rebuild it: one positive test per place.

## speed68
Timers, listeners, streams and periodic reads that run while nobody touches the app. Older TABLE.tsv first (btn rows of December). Count per minute, for each: who needs it. Remove only what no one needs; no change of what the user sees.

## speed69
Rules of speed43 to speed45. From the click to the first frame of the menu: text book, daf, PDF, tabs, library.

## split43 / func46
Files and methods not touched by an open PR or by split42 / func45.

## 09:35Z, split rows: the baseline
The CI job "ui_lint baseline growth" fails when a record moves to another file in tool/ui_lint/baseline.json, even if the sum is the same. Code that has a record there STAYS in its file. The split of app_info_dialog.dart (7ff16c3916) was reverted in #8693, now at bcb90552c1. split42, split43: base = bcb90552c1, do not change baseline.json, and check before the READY: `git diff <dev> HEAD -- tool/ui_lint/baseline.json` is empty.

## 10:25Z, for everybody
- dev compiles again (32216a1b29 holds the cover line). New branches: no repair line any more.
- #8678 is now at 19862762c7 and holds speed59, 62, 64, 65, 66. New speed rows: base = that head.

## libback8708
Backspace went up a folder on purpose: cb95a46107 (issue #899). 5acf9a271a (the panels of Y-PLONI) removed it. First read the PR of 5acf9a271a and #899: was it removed by decision? If yes: no code, say so. If not: failing test, then the smallest return in lib/library/view/library_panel.dart: only when the search field is EMPTY; an open folder that is marked closes, otherwise the mark moves to the parent folder. With text in the field Backspace deletes text, always. Also check that nobody else takes the key before (the reader behind the panel, IME, key repeat must not close half of the tree after deleting text: a held key that emptied the field does not go on to the tree). The list stays a tree (#8492 was decided). Nothing for the arrow left, nothing for screen readers. Fixes #8708.

## tocamud6457
Read prbody/fresh0101g-qa. toc_filter.dart _amudQueryKey reads the word "עמוד" as a Hebrew number (120). Test is on wip/freshg-1. Look for other heading words with the same fault (a word that is itself a number in descending order: "רמז", "קמה"): list them, repair by rule and not by a list when that is possible. Refs #6457.

## scope8706
On dev, real app or widget test, library v44 or v45. #8706: open the filter of the search with the default "כל הספרים", mark one folder: is exactly that folder chosen in one click, in the panel and in the page of the scope? Name the commit that did it, and whether a test keeps it. #8705: where is "שמור את הבחירה הנוכחית" shown, can a user who never saved find it while everything is chosen? No code. Result: FIXED with the commit, or what is missing.

## fresh0101i
Compare the keys, menus and buttons of the old library screen, source finder and search dialog (the parent of 5acf9a271a) with the panels of dev. Table: what was, is it there today, was it dropped by decision (link). No code. Not accessibility.

## speed70 / speed71
Rules of speed43 to speed45; older TABLE.tsv first.

## split44 / func47
Files and methods not touched by an open PR or by the rows before. baseline.json stays as it is.

## 10:25Z STOP: code organization
Y-PLONI (maintainer) in #8693: stop the PRs of code organization. All split*, func* and their qa rows are STOPPED. Do not take, do not continue, do not push. A running session of such a row: write what you have to your wip branch and take another row. Speed rows and issue rows go on.

## shots8590
#8590 (fix/segmented-labels-all-controls @ e25f43b7cd) has pictures of the control alone. Needed: the real app, Hebrew UI, light theme, whole dialog in the picture, dev against the branch, same window size: the crash prompt dialog, the link of a personal note, the export of the tikkun (both choices), the list of books, the editor of a text correction. Text size 1.0 where dev breaks there, otherwise 1.3, and say which. Push to qa-shots/real8590 (pictures only). BODY.md: one table per screen with absolute links. No picture from a private book or a private note.

## 11:10Z, speed rows
#8678 is under automerge (Y-PLONI pushed two commits to it himself, head f56d592962). Nobody pushes to it. New speed rows: base = f56d592962, or dev when it is merged. He took the notes panel change (speed59) out: do not offer it again. Learn from it: a small saving that needs new state and a second comparison is not wanted. Only changes that remove work without new state.

## noidx8711
Clean machine, no library, version 0.9.99+99900: the app opens and a red message says that the index failed. First reproduce in the real app (Xvfb, empty data folder) and write the exact message and which call showed it. The triage points at _resolveStartupIndexing (main_window_screen.dart:1368) and IndexingRepository.hasUnindexedBooks (indexing_repository.dart:547): needsLibraryBuild is asked before the question if there are books. Look who changed it (#8213 is the suspect). Repair at the root: without a library no run starts. Must stay: an index that really failed is shown; the library that is installed a minute later in the same session is indexed without a restart; a user with only personal books and no library is indexed. Fixes #8711.

## firstrun0101
Same empty start. Every message, dialog, button and tool: what fails or shows an error that means nothing for a user who has no library yet. Table, at most five faults, each with a failing test on wip/firstrun-<n>. Not accessibility, not crash or hang.

## rerepro0101
8544 8237 7209 8670 7881 7254 7876. For each: what was tried before (notes), one NEW way, result. Reproduced → say how, it becomes a bug row. No comments, no mails.

## fresh0101j
Rules of fresh0101f. At most five faults, each test on wip/freshj-<n>.

## wordrange0101
TABLE.tsv of prbody/fresh0101i-fix line 1. Was it dropped by decision in #8306 (text of the PR, its comments in notes)? If not: what can the user of 0.9.98 do that the user of dev cannot, with an example query and the counts of both. No code.

## speed72 / speed73 / speed74
Rules of speed43 to speed45; older TABLE.tsv first; and 11:10Z above.

## 11:25Z
- #8510, #8641, #8693: Y-PLONI answered "do not open, do not close". They stay as they are, nobody pushes to them.
- #8701, #8613 are merged. palmoni5 answers issues again: an issue assigned to palmoni5 is not ours.

## re8697
#8697 (head be4a86ccb8, branch fix/plugin-uploads-private-temp) was closed at 11:27Z. Read the comment of Y-PLONI there. His findings: a UID in the name separates names, but does not set the permissions and does not check the owner; an existing folder is taken as it is; when /proc can not be read the code goes back in silence to the shared names. What he asks: passing folders use the private creation that the repository has already (find it: otzaria_update, otzaria_small_update, Directory.systemTemp.createTemp).
New branch from the newest dev. Only otzaria_plugin_uploads, otzaria_plugin_remote_files, otzaria_font_faces. No UID, no /proc, no user_temp_name.dart. Check before: who relies on one fixed name over two processes of the same user or over two runs (second window, clean up after a crash, the remote file cache between runs)? If a folder must be stable, it belongs in the application data folder of the user and not in /tmp; say which and why. No folders left behind: a run that ended and a run that crashed are both cleaned, without touching a folder of another user. Tests: mode is 0700, a folder that somebody else made before is never used, two real users. Keep the diff small. Title and BODY new, with one line: in place of #8697, the DB backup is not in it.

## dbbackup0101
No code. otzaria_db_backup: a backup that is found again after a crash, so it needs a stable and private place, and a safe passage for backups that older versions left in /tmp (owner, type, symlink). Write the possibilities (next to the library, application data folder, ...) with the space they need, what happens when the disk is another one (rename against copy), and what the old versions left. At most one page, with a recommendation.

## 11:40Z
#8656 was closed by a maintainer (not planned), #8671 and #8709 answered by palmoni5, #8689 "not sure that this is a problem" (palmoni5): none of them is ours.

## plan7883
#8677 was closed 11:45Z like #8073 (twice) and #8616. No new code before the plan is read by the coordinator. Collect from the comments of Y-PLONI in the three PRs EVERY finding, one line each (about 12). Then the smallest behaviour that answers the decision in the issue ("close the tabs of a plugin that was disabled") and meets each line. Candidate to check first: a window closes a tab only after it learned that the disable or the removal really succeeded, and only when that instance has no unsaved changes; every other tab stays as today with "the plugin is disabled". No approval registry, no pruning of saved workspaces, no new event between windows. For each finding: does it disappear, or not, with file and line in dev and in #8686 (open, touches the same flow; build on it). If some finding stays: say so, and give the question that should be asked in the issue. At most one page.

## 11:55Z
#8627 is merged (the two extra tests d16524bfc did not go in, leave them). #8674 (window_manager) is merged.

## full7881
Start from prbody/rerepro0101-fix (BODY, TABLE) and wip/fix-rerepro0101:win7881/. The distortion was reproduced on a real windows-2025 runner: after leaving full screen the picture is smaller or moved, with black bars, worse each round, while all window rectangles are right; unmaximize/maximize repairs it. Find the cause: which call of our code or of the window_manager fork leaves the surface at the old size (compare: the same steps with the plain Flutter template and the same engine; with the fork before Otzaria/window_manager#10; with the version 0.9.98.3 of the reporter; with dev after #8674). Then the repair at the place that is broken. If it is the engine itself and the template shows it too: write a minimal reproduction, search for an existing flutter issue, no workaround without the coordinator. Look if the runner has a software renderer and say if that alone can explain it. Measurement in numbers (size of the black area), pictures are not opened. Every job with timeout-minutes, tmp branches removed when possible.

## years8670
The two failing tests are in wip/fix-rerepro0101:test/zz_rr/p8670_test.dart. "Repeat for N years" has to end N years after the start, like the upload to Google in the same application already does. Look at the history of _occurrenceInEffect for why calendar years were chosen (maybe a decision, then stop and say so). Hebrew dates: N Hebrew years, a leap year, 29/30 of a month. What happens to events that users saved already: nothing in the file changes, only the end that is shown. The widget, the notifications and the upload have to agree. Refs #8670, not Fixes: the reporter did not say yet that it is this.

## nolib0101
prbody/firstrun0101-fix has four failing tests (wip/firstrun-1 to -4). One problem: "no library yet" is shown as an error. Use the state that the finder has since 8c909eaa0, one shared place, no new text when one exists, no new setting. With a library nothing changes; a user with only personal books can still search them; when the library arrives in the same session the tools work without a restart. A real failure to read is still an error.

## dbbackfix0101
Read prbody/dbbackup0101-fix and follow its recommendation (<dbDir>/.otzaria_db_backup). One difference to decide first and write down: does the folder next to the library survive the full and the delta update, and "delete the library"? Old backups in the temp folder: keep the passage small; if the safe passage needs more than about 40 lines, say what is lost when an old orphan is only left where it is, and choose the small way. Test on two disks is not possible here, so test that no copy is made (rename only). In place of the second half of #8697.

## hist0101
TABLE.tsv of prbody/speed72-fix line 4. A test with the real blocs: is it so, what does the user see, since when? No code.

## fresh0101k
The list is at the end of prbody/fresh0101j-fix. Rules of fresh0101f.

## bm8237
"סי' שא" against "סימן שא", and a bookmark in reversed visual order. How many real PDF books in the library have such bookmarks? Without numbers no change. No code.

## speed75 / speed76
Rules of speed43 to speed45; older TABLE.tsv first; 11:10Z above (only work that is removed, without new state).

## 13:10Z
Opened: #8719 (8711), #8720 (8670), #8721 (in place of #8697), #8722 (DB backup), #8713, #8714. #8678 head is 0b92e019ed now, under automerge: base for speed rows, nobody pushes there. #7883: the plan was sent as a question to Y-PLONI; no code before his answer. 8715, 8716, 8717, 8718: crash or hang reports, do not touch.

## android8234b
Read prbody/android8234-fix. Only the taps are open. Use flutter drive (output in real time), or adb shell input tap with the coordinates that are computed from the size of the view and a page number written to the title or to a debug log that comes out with adb logcat. Branch fix/pdf-back-touch-targets-8234 @ d5fade15e1; rebase on the newest dev first and drop 0865514317 (dev is repaired). Result: a table, every point of the button, regular and compact: what opened. When all is right: BODY for a new PR in place of #8307. Delete tmp/android8234 or say that it could not be deleted.

## histws0101
prbody/hist0101-fix, tests in wip/fix-hist0101. The first way there (no capture in the listener of reading_screen while isChangingTabs). Check that the tab that is left is still captured with the right workspace.

## next7839
prbody/fresh0101k-fix and wip/freshk-1. Only depth == 0. Look at the other users of the same listener.

## flake0101
Job 164552124550 of run 53099584742 in Otzaria/otzaria (public log). After 36 seconds the fake download is still "downloading". Find what it waits for (not only a longer timeout). Repeat 20 times on windows-latest in the fork before and after. It goes into #8691 as one commit, by the coordinator.

## smoke0101
List of our merged PRs: gh is blocked, use git log --first-parent dev since 30.12 (Merge pull request ... from dudua99). For each one: one action in the real app (Xvfb, library v44 or v45) that shows that it works, and no new line in errors.txt. Table. A fault becomes a failing test on wip/smoke-<n>. Accessibility items: only look, no change.

## sweep0101c
Not: crash, hang, accessibility, suggestions without a yes of a maintainer, assigned to palmoni5, and all that is in QUEUE.md as WAIT. For each issue one line: fixable now / waits for whom / already repaired (commit). At most ten with "fixable now", with the cause in the code.

## speed77 / speed78
Rules of speed43 to speed45; older TABLE.tsv first; 11:10Z above.

## caldate0101
lib/tools/calendar/helpers/calendar_date_helpers.dart: _tryParseHebrewTokens, hebrewNumberToInt, hebrewYearToInt add up letters without a check. Proved on dev with parseCalendarDate(currentJewishYear 5787): "אחד ניסן" → 13 Nisan, "חג ניסן" → 11, "זה ניסן" → 12, "בא ניסן" → 3, "טוב אדר" → 17, "אב אב" → 3 Av, "ו ניסן הבא" → year 5003 (1243), "ו ניסן הזה" → 5012, "ו ניסן שנה" → 5355. Wanted: null (the dialog says that the date is not valid), never another date.
Must stay: "חי אלול" and "ח\"י אלול" (18), ט\"ו and ט\"ז, final letters (תש\"ך, תש\"ם, תש\"ף), years in another order (תרח\"צ, ער\"ב, תשע\"ר kind), short years (פו), with ה in front. Existing rule for numbers: readsAsHebrewNumber (find_ref_text_matching.dart); use it for the day, plus חי, and do not write a third parser. For the year a smaller guard: a full year has hundreds. "שנה" as a year is a correct spelling (355): say what you do with it. Also look at who else calls gematriaToNumber on text that a user typed (git grep), one line for each. "ל אייר" → 29 Iyar: only report, do not change. Smallest change that does it.

## 14:15Z
Y-PLONI answered in #7883 at 13:39Z: accepted. The new PR for #8234 is open (branch fix/pdf-back-touch-targets-8234b). dev is ce32edec45 (tzurat_hadaf 0.13.2).

## fix7883
Build exactly prbody/plan7883-fix (BODY.md), on the head of #8686 (b62ba3cdda, branch fix/bulk-uninstall-approved-8157). What was promised in the issue: (1) one warning before the action, with the open tabs of the plugin in all windows and the edits that are not saved; (2) a second check just before the write: an edit that was not in the warning stops the action; (3) each window closes its tabs only after the disable or the removal was really saved; (4) saved workspaces are not touched. In safe mode: the choice is only saved, tabs stay. A test for each of the 20 findings that applies, with the number of the finding in the name. No approval registry, no new event between windows. Say at the end for each finding which test holds it.

## sel8412
Read the text of the issue and of #8461. Was "external link" and "history" done? If not: what happens there today, was the old behaviour a decision, how large would it be. No code.

## poem8137
Otzaria/otzaria-library, MoreBooks, the book "תורת המנחה": "סיום הספר" (64 lines, 16 verses of 4) and the end of the introduction to "תלמוד תורה" (48 lines, 12 verses of 4). Every quarter of a verse is a line of its own. In the issue the maintainers answered with the scan of the book (hebrewbooks 61429, page 25) and a picture (29.12), so they want the form of the print. If the page and the picture can not be reached: one line for a verse, quarters divided the way that other poems of the library do it (find three examples in the library, with the exact HTML). Branch in the fork of otzaria-library when it is reachable; if not, a patch file in prbody. No word may change: prove it with a comparison of the text without spaces.

## smokepdf0101
TABLE.tsv of prbody/smoke0101-fix, all the rows that were not checked and are possible on Linux (library v45, an index built here for a small library, PDF books of the Talmud).

## todo0101
git grep for TODO, flutter#, flutter/flutter, "להסיר כש", dependency_overrides and forks in pubspec. For each: number, is it closed, in which version, do we have it (Flutter 3.50.1). Table. Remove nothing.

## speed79 / speed80
Rules of speed43 to speed45; older TABLE.tsv first; 11:10Z above.

## 16:30Z
dev is b4e7207779: #8649 #8675 #8676 #8684 #8685 #8686 #8691 #8692 #8696 #8698 #8699 #8700 #8710 are merged. #8678 is still open, nobody pushes there. Speed rows go on top of its head and wait.

## shots7883
The code is ready and QA passed. Real app (Linux, Xvfb), a plugin that is enabled, a tab of it in the main window and one in a second window. Shots: (1) the switch "disable": the warning with both tabs; (2) the same when the plugin reported edits that are not saved (ui.setUnsavedChanges with a message); (3) the delete dialog with the lines of the tabs; (4) after "המשך": closed in both windows, and only after the write. And by hand: cancel changes nothing; an edit that is made while the warning is open stops the action with the message; Ctrl+Shift+T does not bring the tab back; enable again works. Any fault = NOT READY with the steps. Shots to qa-shots/real7883, links by full commit hash in prbody/shots7883-fix:BODY.md.

## shotsnolib
The four states of the comment "REAL SHOTS NEEDED" in prbody/nolib0101-qa:BODY.md, dev and branch, same size. Then install a library in the same run: the message must go away without a restart. Shots to qa-shots/realnolib.

## lang8725
installer/otzaria.iss:149 and otzaria_full.iss:116: in an upgrade Inno keeps the language of the earlier install (UsePreviousLanguage), a decision of 354bb58e84. Somebody who installed before there was English has "Hebrew" stored without having chosen it. Find out: what exactly is stored, since which version, and what the download assistant and the silent update of the app pass (/LANG?). Which smallest change gives English on an English Windows and does not change the language of somebody with a Hebrew Windows? Do not lose a choice that the user made. If there is no safe rule: say so and write the question for the maintainers in Hebrew, without code. Test like the existing installer tests.

## merge0101
Full flutter test -j 2 on dev b4e7207779, every failure compared with the known list (root, files without main). Then the real app: one check for every merged PR, and the places where two of them touch: note anchors (#8692 #8698 #8699), plugins (#8686), library update with the index (#8700 #8710), find (#8675 #8685), PDF navigation (#8676 #8696).

## pdfrx390
TABLE.tsv of prbody/todo0101-fix. pubspec.yaml 229-235 pins Otzaria/pdfrx b6f5330 until espresso3389/pdfrx#939 is released; it says 3.9.0 has it. First compare the pin with 3.9.0: every commit of the pin must be in it, also the ones that are not #939. One missing = stop, NOT READY. Look at the open PR Otzaria/pdfrx#26 too (for #8332): it goes on the fork and may be the reason to stay. Then pubspec and only the needed lines in pubspec.lock, tests of pdf_book and printing.

## lindestroy
TABLE.tsv of prbody/todo0101-fix, flutter#192873, lib/core/windowing/multiview/multiview_flag.dart. #8578 (Flutter 3.50.4) is open: does it touch the file? Remove only after 50 times open and close of extra windows, with a PDF and with a plugin in them, on a profile build without a crash. Code that goes away is the whole gain.

## wincheck0101
TABLE.tsv of prbody/smoke0101-fix, rows "only Windows". windows-latest in the fork, a time limit for the job, real actions like in win7881. Workflow file only on a tmp/ branch, delete it at the end or say that it must be deleted.

## firstup0101
Data folder made by 0.9.98.3 (settings, tabs, workspaces, notes, bookmarks, history, plugins), then dev on it: nothing lost, no message that is not true, errors.txt empty. Also a library folder with an old index. Every fault: steps, commit, wip/firstup-<n>.

## sweep0101d
Every open issue with the milestone 0.9.99: who does it wait for, is there an open PR, does it still happen on dev. Not crash, hang, accessibility, file splitting; not the ones assigned to others. First a list of those that can be solved now.

## speed81 / speed82
Rules of speed43 to speed45 and 11:10Z: only work that goes away, no new state. Older TABLE.tsv first.

## mrg8144
Branch feat/jump-to-commentator-8126 @ 3f217aee90 (the button "עבור למפרש", #8126). #8606 moved the commentary pane of splited_view_screen.dart to the shared ReaderCommentaryPane / CommentaryPaneController. Merge dev into the branch (no rebase, no force push) and move the jump to the controller, so that there is one place for it. Same behaviour as before in both modes (beside and below), and in every view that now uses the shared pane. All tests of the branch must pass, plus the tests of commentary_pane. Push the result to wip/mrg8144 only; the coordinator moves it to the PR. Say which screenshots of the PR are still right.

## 17:05Z
## qa-lang8725
The fix turns off UsePreviousLanguage, a decision of 354bb58e84 with a test. Look for who loses: a Windows that is not Hebrew and not English, a user of a Hebrew app on an English Windows who installed by hand with /LANG=hebrew, the silent update of the app, uninstall texts, the full installer after the normal one. Does the language of the installer change the language of the app, or anything else that is stored? Run on windows-latest (tmp/ branch, time limit): install an old version with Hebrew stored, then upgrade silently, read the registry value and the log of Inno.

## stack0101
gh is closed for you: take refs/pull/N/head of our PRs 8590 8593 8600 8660 8678 8713 8714 8719 8720 8721 8722 8726 8729 8730 8731 8732 8733 and merge all on dev in this order, in a wip/ branch only. Table: which pairs conflict, and after every conflict that you solved the smallest solution. Then analyze and the full suite once. A test that fails only together is the finding.

## en0101
Since 0.9.98.3: new user texts in lib that do not go through settingsText although the screen around them does (dialogs, tooltips, menu items, snack messages have their own catalogs: not a fault). Table with file, line, commit, text, and if it belongs to one of our PRs. No code; no new translation rules.

## speed83
Rules of speed81.

## 18:25Z
dev is 8bd2d6a126. Merged: #8598, #8606, #8611, #8578 (Flutter 3.50.4 with a patched engine: pubspec asks for flutter >=3.50.4, so update the Flutter of your machine first), #8678. Branch every new work from this dev. Speed PR now open: #8737 (speed67 69a 74 75 76 78 80). Speed rule stays: only work that goes away, no new state, no second comparison. Not crash, hang, accessibility, file splitting.

## re7372
feat/report-missing-link-7372 @ 55393a38d: two own commits on top of the #7976 commits, which are merged as #8079. Cherry-pick only the two own commits on dev (8 files conflict: report_messages.dart, settings_en.arb, settings_catalogs.g.dart and more; the arb wins, regenerate the catalog). Website part Otzaria_Website#417 is merged 28.12; whether it is deployed you cannot see: say what happens in the app when the server does not know the field yet. Real app screenshots before and after, in qa-shots/. Body with Fixes #7372.

## chk8257
#8257: after a restart only the tab of the smart search is open, Ctrl+Tab and Ctrl+W do nothing. #8179: Ctrl+K moves to another workspace only when the text has the focus. Find out which merged commit should solve each of them, and reproduce on windows-latest (fork, time limit for the job) on the commit before it and on dev. Result per issue: FIXED with the commit, or NOT with the steps. No code.

## smoke0101b
Like smoke0101: real app, Hebrew, library. Commentary panes after #8606 (beside, below, page shape, daf), tools and extensions screen after #8611, the places of the table in the body of #8678, a PDF with notes. errors.txt must stay empty. Every fault: steps, commit, belongs to us or not.

## en0101b
TABLE.tsv of prbody/en0101-fix, only the rows that belong to our PRs. First check in the running app in English that the text is really shown to the user; a text that is data stays. context.settingsText + settings_en.arb, regenerate, flutter test test/settings/l10n. No new translation rules. Before and after screenshots of two screens.

## navtabs0101
Found by speed82: lib/navigation/bloc/navigation_bloc.dart about line 28. Prove by a count test that the tabs are read twice, then git log for the reason of the second read. Only remove; if the second read has a reason, write it and stop.

## toursel0101
Found by speed83: TourCubit.recordInteraction(textSelected) is called on every move of a drag. What does the user see of it (a tip that comes too early, or one that never comes)? If nothing is seen and it costs nothing: NO CHANGE. Otherwise the smallest fix, with a test that fails first.

## lindestroy2
VERDICT.md of prbody/lindestroy-fix and wip/fix-lindestroy. Same 50 times open and close on a profile build, now with Flutter 3.50.4. If it still fails: one line, stop. The crash of a window with a plugin tab on close is not part of this.

## speed84 / speed85 / speed86
Rules of speed81. Older TABLE.tsv first, do not measure again what is decided there.

## open0101
Our open PRs: 8734 8735 8736 8737 8733 8732 8731 8730 8729 8726 8722 8721 8720 8719 8714 8713 8660 8600 8593 8590 8588 8482 8440 8428 8397 8322 8144 7939 7417 (not 8510 8641 8693). stack0101 took an older dev; use its table. For each: merges clean with dev, and does its change still sit in code that runs (a file that #8606 or #8611 replaced)? Table only, no push.

## 19:15Z
dev is 0f5df3b1c4 (#8621: no "עיון" in the rails, "חזרה לקריאה" in the settings). Otzaria_Website deploys from master on every merge, so #417 (missing_link) is live. Same limits as 18:25Z: not crash, hang, accessibility, file splitting, no new setting; speed = only work that goes away.

## cnt0101
Found by firstup0101: since e34af2750 (#8213) IndexingRepository._runIndexing loses the count of _buildLibraryIndex. Failing test: wip/firstup-1 @ 600d6665b, test/zz_firstup/first_build_counts_test.dart (give it a normal place and name). Smallest fix. Look for who else reads the counts (banner, snack, completed event).

## win8734
Fork, tmp/ branch, time limit for the job. #8734: a tab of a plugin open in two windows, disable and remove: one warning, both closed. #8735: start without a library. #8730 #8731 #8729: the steps of each body. Delete the tmp/ branch or say that it must be deleted.

## libupd0101
Real app (Linux is enough), v44 with a built index, notes and bookmarks in 5 books whose lines moved in v45. Update through the way of the app. Nothing lost, places right, index updated only where needed, errors.txt empty. Every fault: steps, commit, wip/libupd-<n>.

## idxtime0101
TABLE and BODY.md of prbody/firstup0101-fix. Same machine, same library, old and new: where does the time go (reading the books, the text, the engine, commits), and what does mode=automatic reason=lowCpu choose? Is part of it in lib/ (work that can go away) or all in SeforimSearchEngine? Engine: no code, no PR, no issue; write the measurement. The issue list #106 of the engine may already have it.

## speed87
VERDICT.md of prbody/speed81-qa: pdf_book_screen.dart about line 4621, 4 builds and 3,952 widgets for a switch there and back. Only what reads _isPdfVisible in build needs it. Without new state; if that is not possible: NO CHANGE.

## speed88
Older TABLE.tsv first (personal books, refresh). 5,000 files in 300 folders. Only what is done twice or for nobody.

## flaky0101
gh is closed for you: use the git history of test/ and the notes, and run the candidates 20 times under load (-j 4 and a busy core). Table: test, how often it fails, cause. Fix only tests that wait for a fixed time or a fixed number of pumps, all in ONE branch fix/flaky-tests-0101. First look what #8732 (open) already fixes.

## otherrepos0101
Website, otzaria-library, plugins, icons, updater, otzaria_mcp. NOT: linker, search engines, OCR, SeforimLibrary pipeline of other sessions. Table: issue, can we solve it, how big, is there an open PR. No code.

## firstup0101b
As firstup0101, with: personal books, an attached library, a PDF with notes, smart search vectors, two windows open at the end, a Hebrew path of the data folder. Do not repeat what was checked.

## 20:15Z
dev is 0f5df3b1c4. New PRs: 8739 (#7372) 8740 8741 8742 8743. Limits as in 18:25Z.

## pdftwice0101
Finding 1 of prbody/merge0101-fix (runs run2 run3 run4, integration_test/merge0101_test.dart): "Loaded 125 of 125" twice, onViewerReady fires again, _loadOutlineAndTitlesInBackground replaces tab.outline and every node opens. First the reason of the second load (git log: since when), then remove it. If it has a reason: an outline that did not change must not be replaced. Check also with pdfrx 3.9.1 (branch fix/pdfrx-390): maybe gone there. Failing test first.

## winpdfrx0101
Fork, tmp/ branch, time limit for the job. dev against the branch of #8741. Real PDF of 100 pages or more; printing to "Microsoft Print to PDF" only until the preview. Delete the tmp/ branch or say that it must be deleted.

## lowpath0101
prbody/wincheck0101-qa, section for the maintainers: LibraryPathsOverlap, GetLibraryIndexPath, PathStartsWith, IsPathUnder. Based on #8738 (fix/installer-old-library-8485, its probe already has the Lowercase of Inno). Show first a real case that a user can meet (two Hebrew folders, which message he gets). If no case can be met: NO CHANGE. Case-insensitive for ASCII must stay. Inno on windows-latest for the proof.

## typos0101
otzaria-library, files as in TABLE.tsv of prbody/otherrepos0101-fix. Look at every place in the file; correct only what the issue shows and the sentence proves. Result: a git patch per issue in prbody (format-patch), the coordinator pushes. Our open PR otzaria-library#3206 must not conflict.

## raillabel0101
lib/widgets/navigation/nav_rail_item.dart: only the IconButton has onPressed, the Text below has none. Was the word clickable before (git log -S, the NavigationRail of Flutter before it)? If yes: which commit, and that it is a regression. If never: say so, WAIT-MAINT. No code.

## smoke0101c
Like smoke0101b. The rows of the table of #8678 that were not checked, the reset of #8673 on a copy of the data folder, "חזרה לקריאה" of #8621 wide and narrow, a second window. errors.txt must stay empty.

## speed89
Update v44 to v45 with an open book and a search tab: what is read, built or closed again after the swap, and what of it is for nobody. Rules of speed81, older TABLE.tsv first.

## stack0101b
refs/pull/N/head of 8726 8729 8730 8731 8732 8733 8734 8735 8736 8737 8738 8739 8740 8741 8742 8743 8144 8397 8428 on dev in this order, wip/ branch only. Like stack0101.

## flaky0101 (addition 20:20Z)
Seen on 01.01 in "CI Automation Tests" (run 53191914014, attempt 1, green on attempt 2): .github/scripts/pr-label-rerun.test.cjs:272 "a run that never finishes cancellation is not rerun", 24.3 s, the status of the child process is null (killed by its time limit under load). Look at the time limit of the helper at line 155.

## 21:10Z
dev is d568bacbfc (#8679: shortcuts by topics, recording in the row; counts of ui_lint moved). New PRs: 8744, otzaria-library 3208. 8428 merged with dev again. Limits as in 18:25Z.

## railtap0101
prbody/raillabel0101-fix. One tap area for the whole item (icon and word), onTap once only, tour keys and MergeSemantics stay, the tooltip stays on the icon. Failing test first: tap on the word. Check the second rail (workspaces, tools) if it uses the same widget. This is a bug and not accessibility work: nothing else there. Real shots are not needed if nothing looks different at rest; say how the hover looks.

## idxwait0101
prbody/libupd0101-fix finding 2, wip/libupd-2 @ 50025fa8f. Measure in the real app first: how much of the 210 s is there without the integration test binding. Then take away the wait for a book that the batch already did. No new state, no second comparison. Overlaps #8742 and #8719.

## oldvectors0101
prbody/firstup0101b-fix. Only the text: a folder with a set of the old format must not say "הנתונים עוד לא הורדו". Hebrew and English, in the style of the texts next to it. No automatic download (decision of the maintainers), no new setting. No change in the engine.

## idxapp0101
prbody/idxtime0101-fix, last part: two runs of the app, normal and economy, and where the time goes (opening again after each of 40 commits, the order of the catalog, the UI). Table, no code.

## tourclose0101
prbody/libupd0101-fix finding 3, wip/libupd-3 @ 01297098a: _tourFinished in main_window_screen.dart. First: can a user meet it in the real app? If not: NO CHANGE. Root cause, not a try/catch and not firstOrNull without a reason.

## speed90
Opening the page, typing in its search, recording one shortcut: what is built and read. Rules of speed81, older TABLE.tsv first.

## speed91
didChangeAppLifecycleState and window focus listeners all over lib (git grep): which setState or read runs when the user only moves to another program and back. Only changes that remove work without new state or a second comparison (finding in prbody/speed87-fix). Take care: crashes and hangs are not our work.

## smoke0101d
Like smoke0101c: record, clear, a shortcut that is taken, reset, restart, shortcuts really work afterwards, also those that were set before #8679. English too. errors.txt must stay empty.

## 22:15Z
dev is d568bacbfc. New PR: 8745. 8737 got speed87. A speed change without a saving that can be measured in time or in built widgets is not submitted (speed88). Limits as in 18:25Z.

## railtap0101 (note for the QA)
The comment in nav_rail_item.dart tells history (779e0b85f): AGENTS.md forbids it. Shorten it to what the code does now, 2 lines at most. The new indentation makes a diff of 130 lines: if a small wrapper (one place, no new file) gives a short diff, prefer it.

## oldvectors0101 (note for the QA)
Shots: no real set of 2 GB is needed. A small file with the header of the old format that the engine answers with "oxv" is enough. Settings and the panel of the smart search, Hebrew and English.

## pdfctrlc0101
prbody/winpdfrx0101-fix, "לא הוכרע". Harness wip/fix-winpdfrx0101. SendInput with scan codes, check first with a key that surely works (Ctrl+F). dev only. Job with a time limit. If it works: say so, no code.

## enrest0101
prbody/en0101b-qa, "להחלטת המתחזקים": the two texts "השינויים נשמרים לספר זה" and "יחולו על ... בכל שולחנות העבודה". Based on fix/english-texts-0101 (#8740). If #8740 is still open when it is ready: say so, the coordinator adds it to #8740.

## pluginbridge0101
prbody/stack0101b-fix. Is it only the environment (root, missing library)? If yes: NO CHANGE and one line in TABLE.tsv. If a user can meet it: a bug row.

## speed92
Like speed87, on the branch of #8737 (perf/round-0101b). Numbers of built widgets for page change, zoom, opening and closing of the side panel.

## speed93
Rules of speed81, older TABLE.tsv first (speed52 speed65 speed76). #8678 and #8737 are in.

## speed94
What is built in the first book when the second one opens, and for every move of the divider.

## bmlib0101
prbody/libupd0101-fix finding 1, wip/libupd-1 @ 1ed3c4d5a. No code. Table: what is saved in a bookmark and in a history row today (maybe the heading or ref is already there and is enough to find the place without a new field), how NoteLocator works, how many of 200 places of v44 would be found in v45 by each way. Since when (git log) and open issues on it (search "סימניה" with closed ones too).

## 23:15Z
dev is d568bacbfc. New PRs: 8746 8747. 8737 got speed89 and idxwait0101, 8740 got enrest0101. fix/english-texts-0101c is deleted. Limits as in 18:25Z. Do not write names of rows (speed.., ..0101) in the subject of a commit.

## oldvecshots0101
No set of 2 GB is needed: a small folder with the header of the old format that SemanticEngine.vectorsFormat answers with "oxv" (see segment_set in the engine and dev/engine-tests/ffi/sss.rs). Real app on Linux, before (dev) and after: the card in the settings and the panel of the smart search, Hebrew and English. Then the two panels of #8740 in English. qa-shots/ branches, ready lines for the bodies.

## speed95
prbody/idxapp0101-fix: the meter paints the window about 10 times a second, and the ring of isFinalizing takes 2.7 of 4 cores in software rendering. Is a RepaintBoundary around the meter enough (no state, no comparison)? Count painted layers and measure CPU in the real app with a slow build of the index, before and after. How it looks must not change. Every place that shows the meter.

## cnttwo0101
prbody/speed93-fix, "ממצא של המנוע". Compare with 0.9.98.3 on the same library (time until the count is done). Look if it is already in the issues of KleiKodesh SeforimSearchEngine (#106, #110 and newer). No issue and no PR there: text for an issue in prbody (English, Today / Expected, measurements, no solution).

## openupd0101
prbody/speed89-fix, the two notes at the end. Can a user meet them, what does he see, since when. No code; a proposal for a row if it is a bug.

## speed96
ReadingScreen saves history and tabs on every inactive (fd9b73c3b). What is written when nothing changed, how long, and is there already a mark that says that nothing changed. Data must never be lost: if there is doubt, NO CHANGE.

## speed97
setState and wide listeners of TextBookScreen on: change of the program, minimize, opening and closing of the side panel, shortcuts. Rules of speed81.

## enpanel0101
prbody/enrest0101-fix, last lines. Based on fix/english-texts-0101 (#8740). Only settingsText and the arb, Hebrew stays the same letter by letter. A list of the texts first.

## smoke0102a
Merge like stack0101b, add 8744 8745 8746 8747 and the new head of 8737 8740. Real app: real use of every change, errors.txt empty.

## 00:20Z 02.01
dev is d568bacbfc. 8737 got speed91 and speed92 and is closed for more: the next speed changes wait for a new round (branch from dev, or from perf/round-0101b when it touches the same lines). Limits as in 18:25Z. Run `dart tool/ui_lint_cli.dart --check` also after moving code to another method: its baseline knows the name of the method.

## updopen0102
prbody/openupd0101-fix, note 2, has the steps. First in the real app with the patch v44 to v45: what does the user see, and are commentaries next to the wrong line. Then the smallest fix on the way of fc1091b24 (#4609): the place in the book is kept. A book that did not change must not be loaded again. A second window too.

## enpanelshots0102
States in the BODY of prbody/enpanel0101-fix. Before is #8740. qa-shots/ branch and ready lines.

## speed98 speed99 speed100
What speed87 speed91 speed92 found in the PDF screen: setState of the whole screen for one reader, a wide listener for one button, didChangeAppLifecycleState. speed97 has the text book screen: do not do it twice. Rules of speed81, older TABLE.tsv first.

## zoomjump0102
prbody/speed92-fix, "להחלטת המתחזקים". Since when, what does a user see (frames), the smallest fix. No code.

## gesturewin0102
Seen on a real Windows on dev too: "גלילת trackpad עם scale מרוצד", three values, PathAccessException when the folder otzaria-pdf-input-* is deleted. Who holds the file: the document that was not closed (then it is a fault of the test, or of the app)? windows-latest. No try/catch around the deletion. It goes to the one PR of test fixes, not alone.
