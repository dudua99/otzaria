# New issues 28.12 (owner: "many new issues, fix them"). Milestone NOT required.
Flow = FIX.md: read the issue itself (gh or web page, its triage block names files), reproduce first, failing test first,
history of the function (git log -S / -p: which commit broke it), root cause, smallest diff, permanent test. No new setting,
no comments, no PR. Real screenshots for every visible change (notes/linuxshots/SHOTS.md). dev = 68c5cad04 or newer.
A suggestion that needs a maintainer decision, library data, or not reproducible = NOT READY with evidence, never a guess.

## 8372 English UI: punctuation at the wrong end of Hebrew titles
Chrome is LTR in English (ChromeDirectionality). Hebrew names of tabs, workspaces, books ("... he:", "seder A'") get the base
direction LTR, so the final sign jumps. Look for a shared existing helper for text direction by content before writing one.
Cover: tab titles, workspace names, tab tooltip, side list of tabs, drag preview, history/bookmark rows, dialogs that show a name.
English names must stay LTR. Same position (alignment) as today, only the inner direction changes. Shots: English UI, before/after.

## 8371 restore from backup on a new computer did not bring the settings
backup_service.dart restoreFromBackup / _restoreSettings / isPortableSettingKey. Make a real round trip: change 20 settings of every
type (theme, font, sizes, language, shortcuts, page shape), full backup, clean profile, restore, restart. Which are lost, and why:
filtered as not portable, overwritten by the running blocs at exit, read before the restore, first-run wizard/tour writes defaults,
merge mode chosen by default on a clean profile? Look at every way to restore (first-run screen, settings, automatic backups).

## 8357 popup commentary window: lines scroll at different moments + scrollbar covers the text
Only the popup that opens on a marker (hover). (1) scrollbar over the text: give the content the same gutter the other panes have.
(2) lines "stop at different moments": compare with #4278 / #8199 (pixel snapping of the reader) and see if the popup goes through
the same path. Measure positions per frame in a widget test with fractional scroll offsets at 100/125/150%. Fix (1) even if (2) is
not reproduced; say it clearly in the VERDICT.

## 8353 no selection handles when selecting by press-and-drag with a finger/pen
touch_selection_handles.dart (_isTouch), pen_selection_gestures.dart, drag_preserving_selection.dart. Handles are shown only for
PointerDeviceKind.touch. Test: finger long-press (works), pen drag, pen long-press, finger double tap + drag, trackpad (no handles),
mouse (no handles). If pen has a selection without handles: show them also for stylus. Do not change what a finger drag does (scrolls).

## 8351 touchpad pinch over the commentaries changes only the main text
text_book_screen.dart TouchPinchScaleRecognizer -> UpdateFontSize. What do Ctrl+wheel and the zoom buttons do over the commentary pane
today (commentary font size)? The pinch must do exactly what Ctrl+wheel does at the same place. If Ctrl+wheel also changes only the
main text: NOT READY, MAINTAINER DECISION with the facts.

## 8378 find-ref: "siman elef KH" does not find the heading "siman A KH" (Radbaz)
Thousands in headings: "A KH" = 1025. Which spellings do the headings of v44 use for numbers over 1000 (count per book)? Then a small
rule in the query side only: the word "elef"/"alpayim" (and A' with geresh) before a number = the thousands letter, only when the
heading set of that book has such a form. No false hits: "elef" in book names stays a plain word. Compare 200 regular queries.

## 8379 find-ref: "rosh BBM daf KH" gives nothing
Two parts: (a) the abbreviation BB"M / BBM without quotes = Bava Metzia, and the same for BBK, BBB (see SeforimAcronymizer #144, #150,
#151: is it there already, merged, in library v44?); (b) the Rosh on Shas is numbered by siman, "daf KH" must not kill the book hit:
the book should still be offered. Data belongs to SeforimAcronymizer = patch as evidence only; the app part (b) = a fix here.

## 8367 index folder grew from ~10 GB to ~28 GB, "merging 0/0", economy mode, with the attached unofficial database
0.9.99 = the new engine (otzaria_search). Measure on Linux with v44 + a big attached DB: size of the index dir over time, temp files,
old generations not deleted after a finished job, after a cancel, after a kill in the middle of merging, after a second run.
What removes leftovers and when? App side = fix here; engine side = NOT READY with a patch note, no PR in any engine repo.
Also: is there a check of free space before the merge, and does the user get a clear message?

## 8360 + 8377 + 8355 data scout (read only, one VERDICT)
8360: Rabbeinu Chananel on Shabbat in v44: share of its lines that have a link to the Gemara, per daf; compare with other tractates.
8377: commentary from an attached database shows "." : does the app drop content (html only, nekudah as placeholder) or is the line "."
in the database itself; can the app skip a commentary segment that has no letter at all, as open PR #7939 does for empty ones?
8355: biographies: which works have a `books` mapping in the published package, and whether "zichron zot"/"zot zikaron" exist in v44.

## 8373 + 8370 small texts in the English UI
8373: the label of "save in queue" in the report form: "Save for later", and every other "queue" string next to it in the same words.
8370: the keyboard-layout suggestion (typed with the wrong layout) is hidden when the UI is English (bef906f84). Why was it hidden?
If only because the sentence was not translated: show it in English too. If it was a decision of a maintainer: say so, NOT READY for it.

## 8380 smart search did not search (scout)
Library 41, offline mode, 4 GB memory, the approximate-search dictionary failed to install. Simulate: no lexical.db, no vectors, index
being built. What does the user see when smart search cannot run: a clear message or an empty screen? Fix only a silent failure.

## 8349s shots
Open PR #8349, head pushed 28.12: the id was removed from the message and from the tooltip (maintainer request). Repeat the same two
"after" captures (notes/linuxshots/SHOTS.md, states in prbody/8333a-*), push to qa-shots/8333b-real, BODY.md with the new links. Run the
two changed test files + test/settings/l10n + test/design_system.

## 8027u consistency of the notes screen (open PR #8027, issue #7982)
Maintainers 22.12: "comfortable for the user, but not consistent"; both agree. Compare the cards of the PR with bookmarks, history,
search results and reports lists of the app (component, width, padding, action buttons, expand button). Rework the PR so it uses the same
shared component and the same button places as the closest existing screen, keep what the issue asked for. Branch = the PR branch, plain
fast-forward commits, real shots: the new screen next to the existing screen it now matches. Result prbody/8027u-fix.

## re8073b (closed PR #8073, issue #7883): the full solution Y-PLONI described on 25.12
Read notes/re8073.md, prbody/re8073-fix and the closing comment. Two stages, two branches:
(A) re8073b: workspace saves become operations on the current state of the database (not a JSON frozen before the queue), so a late write
of another window cannot bring back a tab that was removed. Tests for UpdateCurrentWorkspaceTabs, SetWorkspacePinned and workspace switch.
It must be a fix that stands alone (find the user-visible case that is broken today and prove it).
(B) only after A: closing the tabs on disable/remove. Say the size of B in the VERDICT, do not write it yet.

## re8292 (closed PR #8292, issue #8276)
The PR was closed because the second message was never found. Install the plugins that open links from the public store list, open a link,
answer slowly, answer twice, two links in a row: is there any order of events that shows the two messages of the report? Only then a fix.

## 8367b second round: the index folder of 28-31 GB, the exact setup of the report
Facts of the public report: Windows, updated on 24.12 from 0.9.98 (old engine) to a build of dev, library v44 (index "current"), one
attached database = the unofficial books, latest release, 3,378 books, 1.6 GB, linked; personal documents in the index: 3,417;
economy mode; "merging 0/0", job "build"; before that day the folder was ~10 GB, at the end 28.7 GB; 2,612 files. Read prbody/8367-fix first
(library index alone is clean), do not measure that again. Measure what was NOT measured:
(1) the USER index with that attached database (the public release file): size after indexing, number of files, one more run, a run after
the database file changed, economy mode on and off. 2,612 files = many segments that never merge?
(2) the update path: an old Tantivy index at the root of the index folder + the new one: is the old one deleted after the build
(removeForeignIndex), and when it is locked or the free space is too small?
(3) Windows cannot delete a file that is still mapped: simulate it (chattr +i or a patched delete that fails while a reader is open) in
commits and merges of the user index: do the old files pile up on every commit, and who deletes them later?
Fix only in the app; a finding in the engine = facts in the VERDICT, no PR there.

## 8373s shots
English UI captures for branch fix/english-save-for-later-8373 @ 5a886b3e1, the states in the REAL SHOTS comment of prbody/8373-qa BODY.md,
per notes/linuxshots/SHOTS.md, push to qa-shots/8373-real. Then prbody/8373s-fix: VERDICT first line READY, BODY.md = prbody/8373-qa BODY.md
with the comment replaced by the before/after images pinned to the commit.

## 8355m data: more biography works linked to books (repo Otzaria/toldot-gedolei-yisrael)
prbody/8360-fix: 192 of 6,200 works have `books`; 618 unmapped works have a book with the identical title in v44. Closed app PR #5660 shows
the danger: same title, another book. Prepare a data patch only for works where the title is identical AND the author of the book in v44 is
the same person as the biography entry (proof per row: ids, names, dates), and "zichron zot" -> "zichron zot (Lublin)". Everything doubtful
goes to a separate list, not to the patch. Follow the rules and the validation of that repo. Result prbody/8355m-fix: the patch, the count,
30 random rows checked by hand. No push to that repo, no PR.

## 8378r narrow the reading of a single letter as a thousand
Branch fix/find-ref-thousands-8378 @ 0de2168c2 (QA READY). Before the PR: "siman A B" is a common way to write siman 1, seif 2, so in Sefer
Chasidim, Ta'amei HaMinhagim and the other books that write thousands only as "TT.." or "elef .." the letter must NOT be read as a thousand.
Rule: tokens typed as letter + number get the other spellings only when the headings of that book write thousands with a letter themselves
(Radbaz 3-6 in v41). Typed "elef KH" and typed "TTRKH" stay as in the branch. Tests: Sefer Chasidim "siman A B" gives exactly the dev result;
all Radbaz cases stay. Same 218 real queries, dev against branch. Update BODY.md (drop the open question). Plain commit on the same branch.
Result prbody/8378r-fix with the complete BODY.md for the PR.

## 8312b calendar: the buttons stay at the bottom (maintainer request on open PR #8312, 28.12)
Nathaniel-260 on PR #8312: "make it attached to the bottom permanently". Today the daf-yomi button and the new parasha button are the last
children of the scrolling column in calendar_times_panel.dart, so with many zmanim they are scrolled out of view, and in a tall window they
float right under the times. Wanted: both buttons in a fixed footer of the times panel, always visible at its bottom edge, and only the part
above them scrolls. Check every layout that uses the panel (wide side panel, narrow / phone layout, where the panel may be inside another
scroll view with unbounded height: there keep them as the last items), short window 1280x600, large text, compact density, a Shabbat without
parasha, english UI. No new setting, no new color. Widget tests: buttons visible without scrolling in a short panel; they sit at the bottom in
a tall one. Branch: feat/calendar-parasha-link-8227 (head of PR #8312), plain commits, push to that branch. REAL SHOTS before/after (tall and
short window) and the full updated BODY.md in prbody/8312b-fix.

## 8387 names under the icons in a narrow window (issue by maintainer Nathaniel-260, 28.12)
Text of the issue: "no uniform line height, and a long word is cut". The attached image is 432x97 px, which fits the bottom NavigationBar of
the narrow layout (do NOT open the image). Start: lib/navigation/view/bottom_nav_labels.dart (allFit measures against
barWidth/labels.length), _buildBottomNavBar + _buildBarDestinations in main_window_screen.dart; pinned tools and plugins add destinations with
long names. Reproduce at widths 360-600 with 0-4 pinned tools, hebrew + english, text scale 1.0/1.3, both densities, selected and unselected:
find where a label wraps to two lines, is cut, or makes icons sit at different heights (onlyShowSelected still shows a long selected label in
a narrow slot; the font of the bar may load after the measurement; pinned icons may have another size). One line per label, never cut in the
middle of a word without an ellipsis, all icons on one line. If the bottom bar is clean in every case, look at the other narrow places that
show icon + name (tools screen, reader "more" bar) and say what you checked. Check overlap with open PRs #8306 #8046 #8156 first. FIX.md flow,
REAL SHOTS at 432 px. Fixes #8387 only if reproduced.

## 8393 Maharsha is not offered as a commentator on Tosafot (data, SeforimLibrary)
Measured on v44 (table link, Maharsha Chidushei Halachot <-> Tosafot of the same tractate, baseProvenance 0):
- type COMMENTARY in 9 tractates: BB, BK, Berachot, Gittin, Makkot, Ketubot, Pesachim, Kiddushin, Shevuot.
- type OTHER in 19 tractates, so the pane does not list it: BM 420, Beitza 77, Bechorot 115, Chagiga 116, Chullin 206, Yevamot 214, Yoma 301,
  Megilla 54, Moed Katan 102, Menachot 67, Nidda 258, Sota 120, Sukka 102, Sanhedrin 279, AZ 114, Eruvin 445, RH 180, Shabbat 722, Taanit 33.
- none: Horayot, Nedarim. Maharam on Tosafot is COMMENTARY in all 17 tractates.
Job: in Otzaria/SeforimLibrary (read its current main first, and open PRs) find where the type comes from (Sefaria link csv? a type rule in the
generator?) and why the 19 differ; fix at the source of the decision so that same-tractate Maharsha links to Tosafot become COMMENTARY with the
right direction (Tosafot = base). Check that a line of Maharsha on the Gemara / Rashi that only mentions Tosafot is not turned into a
commentary: sample 40 of the OTHER links by hand and report the share that is right. Do the same count for the other super-commentaries on
Tosafot and Rashi (Maharshal, Pnei Yehoshua, Maharam Schiff, Rashash, Korban Netanel...) and report where the same split exists; fix them only
if the same rule covers them. Test in that repo + before/after counts. A patch in wip/fix-8393 + prbody/8393-fix (body for a SeforimLibrary PR,
Refs Otzaria/otzaria#8393). No push there, no PR. Do not touch the linker.

## 8390 plugin gets empty text for a book that is open (Shulchan Aruch OC, plugin "ve'ata kitvu" com.user.otzaria-notebooks 0.20.2)
Reporter (0.9.99+99900, Windows, v44): with SA OC open in a tab the plugin shows empty lines; closing the book -> text appears; opening again
-> empty again. So the app side depends on "book is open". Start: getBookContent in lib/plugins/bridge/plugin_bridge_adapter.dart (branch with
readerState = _openReaderStateFor(book) -> PluginDivineNamesFilter.resolve / spansFor -> _filteredBookContent in compute), the raw text cache by
UID, PluginBookContentGate. Also the per-line / range / toc / links calls of the bridge that use the open reader state. Reproduce with a real
book of v44 (SA OC has inline notes, siman/seif marks, divine names) and a real TextBookBloc open on it, every reader state: notes on/off,
nikud removed, divine names setting on/off, book partly loaded (lazy lines: is the open reader's content list still made of empty
placeholders? that would give exactly "empty lines"). FIX.md flow: failing test first, history, root cause. If the plugin is public, read its
code for the API it calls. If nothing on the app side returns empty text, say which API and state is still untested.

# After the merge of #8306 (28.12 16:12Z merge: dev = 6e2933a3e)
Library, find-ref, search scope, bookmarks, history and workspaces are now side panels / menus; library_browser.dart, grid_items.dart,
category_preview_panel.dart, search_scope_menu, workspace_switcher_dialog, list_icon_badge are gone. Old notes that name these files: look for
the new place first (git log --follow, git show --stat 5acf9a271 b0845628c 6e2933a3e). Work on the current upstream/dev.
Rules for every "re" row here: rebased work goes to a NEW branch wip/re-<PR>, never to the head branch of the open PR (the coordinator moves
it). Say in VERDICT.md the head sha, what changed against the old head, tests on dev and on the branch, merge-tree against our other open PRs,
and give the complete updated BODY.md.

## re8386 (PR #8386, #8373 "Save for later" in the english UI)
Only conflict: lib/settings/l10n/settings_catalogs.g.dart (generated). Rebase the 3 commits on dev, take settings_en.arb as merged, run
`dart run tool/generate_settings_l10n.dart`, amend the generated file into the commit that changed the arb. Also look whether #8306 added new
strings about the same queue that need the same wording. Small job.

## re8299 (PR #8299, #8277 official shelf before books only when the query opens a word of its name)
library_browser.dart is deleted. The same order is now in lib/library/view/library_result_filters.dart (shelves before books, about :35; check).
First reproduce the issue on the new panel with a failing test, then put the fix of the PR there (the helper in data_repository.dart may stay),
and move the tests of the old grid test to the new panel's tests. If #8306 already solved it, prove it and say so: then the PR is closed.
REAL SHOTS of the new panel before/after.

## re8027 (PR #8027, #7982 notes screen, both maintainers want it like the other list screens)
The finished work is wip/fix-8027u @ b92e8a4eb on the old design. #8306 replaced the rows of bookmarks / history / workspaces with
CompactListRow and rewrote ItemsListView. Adapt the notes screen to the new shared row and group header: reuse what #8306 has, do not bring
back GroupedListRow or ListIconBadge, no second style. Keep the note actions (edit, open in the book, relocate, delete, expand/collapse), the
full text on demand, narrow screen, english UI, both densities. Smaller diff than before is the goal. REAL SHOTS: notes next to history in the
new design, light + dark. State clearly what a maintainer should decide, if anything.

## 8348 order of the books in the library (0.9.99)
Read the issue itself first (gh or web). It waited for #8306 because the library screen was replaced. Check on the new library panel whether the
order the reporter complains about is still there, where the order comes from (library data or the app), and fix only an app bug. If it is
the order field of the library data, write exactly which rows and which repo (SeforimLibrary / otzaria-library) and stop.

## merge8306 (check, no code unless something is broken)
These open PRs of ours touch files that #8306 changed and still merge without a text conflict: 8397 8396 8385 8384 8382 8349 8320 8319 8318
8309 8308 8307 8298 8144 8079 7417. For each: merge into dev in a worktree, `dart analyze` on the touched files and their users, run the tests
the PR adds or changes + the test files of the touched widgets. Report per PR OK / BROKEN with the reason (deleted class, renamed test helper,
new caller that needs the same fix, a string that #8306 changed, a behaviour of the new panels the PR should also cover). For 8349 and 8079
also regenerate the l10n catalog and see that the result is identical. A BROKEN one with a small fix: put it on wip/re-<PR>. Table in VERDICT.md.

## load-panels (speed of the new panels of #8306, owner's speed round)
Read notes/load27.md fully (method, thresholds) and prbody/load-library-fix:LOADS.tsv (the old screens). Real v44 + index, 15 text tabs, normal +
weak. Measure the NEW library panel, find-ref panel, search panel + scope, bookmarks / history / workspaces menus and the page-size book
preview: first open, second open, typing letters, open folder, switch panel, close. What is read and built at launch for a panel nobody
opened, what stays alive when it is closed, what is read twice, how many rows are built, what every key press costs. Compare to the numbers
of the old screens (dev 68c5cad04). Then the best 1-2 fixes over the threshold, smallest diff, counting test first. No user-visible change.
A regression of #8306 against the old screens comes before anything else.
