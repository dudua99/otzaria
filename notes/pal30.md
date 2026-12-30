# 30.12: issues assigned to palmoni5 WITHOUT a PR (owner: palmoni5 is away; until the end of 31.12 we take them and submit)

Threads: notes/in/<N>.md, read the whole thread first. Automatic triage text is a guess, not a fact. Result prbody/<key>-fix (VERDICT.md + BODY.md, hebrew, factual).
Workers open no PR and write no comments: the coordinator does. Public repo: no private report data. Reports that need the minidump: say exactly which address / thread / register
is needed, do not invent a stack. No reproduction and no proven cause = NOT READY, no speculative fix, no blanket try/catch. No new settings.
Every temporary Windows job: time limit, tmp/* branch, delete at the end. Save progress to wip/fix-<key> after each step.
NOT in scope: #7516 (palmoni5 has flutter_inappwebview PR #95), #8447 (our PR #94), #6367 (another session).

NEVER write @palmoni5 (or any @ mention of them) in BODY / VERDICT / commits: they are away and will not answer. Do not wait for them: decide, or say what is missing.
The coordinator already read the reports and the minidumps. More data from a report = write exactly what you need in VERDICT.md.
Symbols of 0.9.98.3: stock Flutter 3.47.7 windows-x64-release, flutter_windows.dll.pdb 1BB4BE3D46A54495B92D87B986E47D301.

## crash8463 (#8463): access violation in get_accName -> GetNameAsString16 -> GetName (ax_platform_node_delegate_base.cc:269), read at 0x13
The report is from 0.9.98.3 (stock engine 3.47.7). dev now uses palmoni5/flutter otzaria-3.50.1-native.2 with patches 080 (child already deleted, flutter#197435), 090, 100 (stale pointers
after a rejected update, flutter#198221), 110. From the minidump: memcpy(dst fresh allocation, src=0x13, len=0x15), so the std::string of the name (21 bytes) was read from node data that was already freed / overwritten.
Return addresses: +0x8f88f5, +0x8f5752, +0x92e8df, then UIAutomationCore (31db30, d4250), OLEACC (3f47, 534d, 678b), all on the UI thread while it dispatches window messages.
The SAME report also has a hang of 321 s in the accessibility code, six days earlier (one more proof that an accessibility client is active). Symbolize it: does patch 110 cover it?
  sample 3: +0xfe5524 +0xf8222f +0x112c5 +0x10fec +0x3a3e4 +0x39739 +0x937a0f +0x8fe41e +0x903e06 +0x903e6b (x3) +0x904338 +0x91d54d +0x92818f +0x927fd4 +0x90a33a +0x90945e +0x3be75 +0x19a90 +0xdabb5
Question: is this path covered? Read the engine source with the patches: who owns the node a COM client still holds after the tree node is deleted
(AXPlatformNodeWin::Destroy, delegate_ = nullptr, FlutterPlatformNodeDelegate lifetime, MSAA proxy / temp id). Reproduce in the engine's accessibility unit tests or with a small Windows job:
hold IAccessible, delete / reparent the node, call get_accName. Test on the stock engine and on native.2.
Covered -> prove it by the test on both sides, name the patch, write the closing text. Not covered -> smallest patch + test, as a branch in our own fork of the engine only if it can be pushed; otherwise a patch file in prbody.

## crash8338 (#8338): the text in a Flutter text field ENDS WITH HALF AN EMOJI -> the engine dies while converting it
Found in the minidump (not a guess): the engine converts a UTF-16 text of 0xa05 = 2,565 units (first = r14, last = rbx, distance 5,130 bytes) and has reached its END; the conversion buffer on the stack holds the bytes
9F 91 8F F0 9F 8F BB F0, i.e. the end of an emoji with a skin tone (F0 9F 91 8F | F0 9F 8F BB) followed by a single F0, the first byte of one more 4-byte character whose second half is missing.
So the text ends with a lone HIGH surrogate. Return addresses in stack order (candidates): +0x2f6f +0x20ec +0x39b33 +0x1a6b +0x2ea1 +0x3a2b8 +0x34b3 +0x39554 +0x240d5 +0x9424a6 +0x36a2e +0x34de9 +0x34764 +0x2ab3e +0x2abce +0x2b2c5
+0x1ee46 +0x2407e +0x2759f +0x24465 +0x243b5 +0x24312 (KeyboardManager::DispatchText -> TextInputPlugin::TextHook -> SendStateUpdate -> GetText -> Utf16ToUtf8). Text typed / inserted through the keyboard path (emoji panel, held key), not a paste.
Main hypothesis to test: an emoji arrives as two WM_CHAR (high, then low); in some case (repeat, held key, VK_PACKET, a message between the halves, an interleaved setEditingState from Dart) only the high half reaches TextHook. 2,565 units = the key or the click was repeated many times.
Do: 1. unit test on the engine (TextInputModel / KeyboardManager with the message sequences) and a small Windows job with a real TextField: SendInput KEYEVENTF_UNICODE with pairs, many times fast, and with a lone high half. Does it die in 3.47.7? In the engine used by dev?
2. Fix at the root in the engine: GetText / SendStateUpdate must not die on a lone surrogate and a pair must be inserted as one unit. Patch + test, as a branch if a push is possible, otherwise a patch file in prbody. Check flutter/flutter for an existing issue / PR first.
3. Our side: is there a place in lib/ that cuts a pair in a TextField (LengthLimitingTextInputFormatter counts characters, so it is safe; look at our own formatters and controllers)? Only a real path gets a fix.
Do not write the content of the text anywhere, only sizes and character classes.
UPDATE 08:10Z (coordinator): the engine fix EXISTS: palmoni5/flutter PR #2 (patch 120, base = native.2, not merged, not released). The coordinator ports it to the old engine (Y-PLONI/flutter otzaria-3.47.9). So do NOT write an engine patch.
What is left for this item: only the app side (step 3) and how the caret gets inside an emoji in right-to-left text (flutter#181759) in OUR fields: a widget test with RtlTextField + emoji. Nothing found -> NOT READY, short.

## crashgc (#5982 + its family, #6269): heap damage found by the concurrent GC marker; released layer in ContainerLayer::PrerollChildren (arm64)
Different addresses on different machines. The only useful direction: native writers of our own. List every FFI / native code that writes into Dart owned memory or keeps a pointer after its lifetime
(search engine bindings, pdfium in pdfrx, sqlite3, super_clipboard, OpenType shaper, our runner): asTypedList on freed memory, a finalizer that frees while a list view is alive, isLeaf calls with pointers to typed data,
callbacks after isolate exit. Compare 0.9.98.3 with dev: which were already fixed? Then check the Dart SDK changelog and issues between 3.13.5 and the version in dev for marker / write barrier fixes.
A proven misuse -> minimal reproduction (ASan or page heap on a Windows job if possible) + fix. Otherwise a table: candidate | code line | excluded or not and why.

## home7892 (#7892): the card "machshevet yisrael" breaks into two lines
PR #7857 (the "new implementation") was closed on 20.12, so nothing waits for it. Read prbody/7892z-fix:VERDICT.md: replace SizedBox(width: 18) with AppTokens.spaceSM in the folder card, padding if really needed.
Measure at the widths of the reporter's screen and at others: no other card gets worse, long names, info button, text scale 1.3, dark. Widget test that fails before. Before/after pictures are needed: write REAL SHOTS NEEDED in BODY.md
if you cannot take real ones, with an exact recipe.

## gersh5303 (#5303): FrankRuehl DP (frank.otf) has EMPTY glyphs for U+05F3 / U+05F4
Copying is correct (proved). Open question is our own screen: is this font shipped or offered by the app, and does the reader show the geresh / gershayim with it? An empty glyph also blocks the font fallback.
Check with a glyph test on the real font files, all fonts the app ships. If they are missing on screen: root fix (font table without the two empty glyphs so that fallback works, if the license allows changing it; or the display code),
test over all shipped fonts. If the font is not ours -> NOT READY, one line. Do not change the copied text.

## pdf5538 (#5538): end-to-end PDF performance plan
Read the last status in the thread (28.11): 39 tasks done; partial: M01, M02, Q02, S02; follow-ups T01-T10. For each of these 14: is it still open in today's dev and in the pinned pdfrx? Table: task | state today | where the change belongs (otzaria / pdfrx) | gain, measured.
Then do the ones that belong to otzaria and have a measured gain, one commit per task with before/after numbers, on perf/pdf5538-3012. Changes that belong to pdfrx: only a description, no pin to a personal fork.

COORDINATOR 30.12: old engine PR opened: Y-PLONI/flutter, branch dudua99:fix/text-split-surrogate-pairs-3.47.9 (port of palmoni5/flutter#2). #8338 is closed by palmoni5/flutter#2 only after an engine release + releases.json update in otzaria.

## regex8514
Follow-up of hang8514 (read prbody/hang8514-fix BODY.md first). Proven: the UI isolate was inside a Dart `RegExp` match (irregexp bytecode INTERPRETER, so no compiled code) called from a microtask, 33 s, in a build equal to dev. The caller is unknown (18 app.so frames, no symbols available: the CI run is not reachable).
Goal: find the RegExp by measuring, not by guessing.
1. Ledger: every RegExp in lib/ and in our own packages (otzaria_*, packages/*) that can run on the main isolate after an `await` / in a `then` / microtask, on text whose size depends on a book, a page, a note, a clipboard or a query. TSV: file:line, pattern, input, max size, sync/async caller, main isolate yes/no.
2. For every row that can be superlinear (nested quantifiers, `.*?` with a missing terminator, lookbehind, alternation over many terms, a scan restarted per match, building one huge alternation): run it on real library v44 text and on worst-case text, sizes n, 2n, 4n. Report the growth and the time. Remember that a loop of many cheap matches over a whole book also looks like this stack.
3. Compare the async frame count and the order (InvokeClosure -> 18 Dart frames -> RegExp) with each candidate's call depth: this only ranks candidates, it does not prove.
4. A candidate that takes >= 1 s on a realistic input on the main isolate is a bug of its own: failing test (time growth or match count, not wall clock) -> root fix -> branch fix/regex-main-isolate-8514 from upstream/dev. The PR body says "Refs #8514" and states openly that the link to the report is not proven.
5. Nothing found: NOT READY + the ledger. Do not invent.

## regex8514-qa (coordinator review of 8d9ef12f5, 09:20Z)
Gap to prove and fix: `_pluginRefresh` is cleared in `whenComplete`, i.e. some microtasks AFTER the do/while check and the emit. A request that arrives in between (a stream listener of the emit, another microtask) raises the generation but gets the finished future: that refresh is LOST. dev has no such gap.
- Write a failing test first: a listener of cubit.stream that adds a record and calls refreshPluginEvents on the first emit; the new record must appear.
- Fix: clear `_pluginRefresh` synchronously before the emit (try/finally around the loop inside the loader), no new flag.
- Also: a load that fails while a newer request is waiting. On dev the newer request loads by itself. Keep that: the newer request must not be lost because the older load failed. Test it.
Push the fix commits to fix/regex-main-isolate-8514 and say so in the verdict.

## swap5994
#5994 (42 s, 0.9.98.3) + the report attached 30.12 (7.9 s and 9.6 s). NEW clue: the disposed state in the new report is `_SelectableAnimatedBuilderState`. In Flutter 3.47.7 and 3.50.1 this class exists only in material/navigation_bar.dart and navigation_drawer.dart, NOT in the selection code (the automatic triage is wrong about SelectionArea). Our only user is the bottom NavigationBar of lib/navigation/view/main_window_screen.dart (tag f6921637a3 line 4083, dev bcaafd11b line 4306).
So the tree that is thrown away contains the bottom bar: the main window switches between the narrow and the wide layout.
1. When does the switch happen? width/height/orientation thresholds; window minimised or restored (size 0 or very small on Windows), snapped, moved to another monitor, sleep/lock, reveal. Check what size Flutter gets when a Windows window is minimised.
2. Does the switch also dispose the CONTENT (reader, tabs, library), or only the bar? Count unmounted elements and disposed states per switch, with 0 / 3 / 10 open tabs and a tool open. A subtree without a stable key / GlobalKey that moves in the tree is rebuilt from zero.
3. Time of one switch for N, 2N, 4N elements (TickerMode listener removal is linear per listener, so the total is quadratic). Release/profile numbers if possible.
4. If the content is disposed: that is the root cause candidate. Failing test (content State survives the switch) -> minimal fix -> branch fix/layout-swap-5994 from upstream/dev. Also #8418 if it is the same root.
5. If dev already keeps the content: prove it on the tag vs dev and name the commit -> ALREADY FIXED.
Two causes = two branches. No guessing: numbers.

## NOTE 30.12 10:15Z
palmoni5 opened PR #8519 (Fixes #8514) today at 09:12Z, so palmoni5 is working again. Before starting AND before finishing any item check the open PRs (body of new PRs, not only the assignee). Never write a mention.

## swap5994-qa
Independent QA per QA.md of prbody/swap5994-fix: branch fix/layout-swap-5994 @ 3f7c6826b (lib/theme/app_density.dart). Check hard:
- start minimised / first frame at 0x0 (then `_shown` is empty): the first real size must be picked up and nothing stays at 0;
- only one dimension is 0; restore on a monitor with another size or devicePixelRatio; text scale or brightness changed while minimised: after the restore the values are the live ones;
- phones: keyboard insets, rotation, split screen: identical to dev; `MediaQuery.of` now depends on every field: count rebuilds of the app subtree while the keyboard opens (must be 0 more than dev);
- secondary windows, windows whose constraints are smaller than MediaQuery.size (OverflowBox must not overflow or shift the page, RTL alignment);
- focus, open dialogs/menus/tooltips and semantics after a minimise + restore; ExcludeSemantics toggling must not rebuild the subtree;
- cost while minimised: frames and layout at the full size must not be higher than dev.
Fails-before proof. Result prbody/swap5994-qa.

## sem5994
The report attached to #5994 on 30.12 has a second stall (28.12, 9.6 s): PipelineOwner.flushSemantics, deep recursion _RenderObjectSemantics.updateChildren <- _collectChildMergeUpAndSiblingGroup (~20 levels, repeating), 38 h after launch, version 0.9.98.3. Question: which screen gives a semantics tree so big or so deep that one flush takes seconds, on today's dev? Read #8480 and the merged semantics fixes first and do not repeat them.
Measure with semantics ON: reader (long book, side panes open), search results, library panel, find panel, settings, calendar, printing preview, plugin store: number of semantics nodes, flush time of the first frame and of one small change (hover, tick of a counter), for N, 2N, 4N rows. A small change that revisits the whole tree is a bug. Fix only with a measured gain, failing count test first. TABLE.tsv always.

## min30
Owner: "no work that runs for nothing". What does the app do while it is MINIMISED or fully hidden, for 10 minutes: frames produced, timers, polling, animations, WebViews/plugins, index checks, memory. Measure on Linux/profile or with a fake clock + frame counter; list every source with file:line and why it is needed. Remove or pause only what no user can notice (sound, reading aloud, downloads, reminders, plugins that ask for background work must go on). Build on fix/layout-swap-5994 knowledge but branch from upstream/dev. One perf branch, one commit per change, TABLE.tsv.

## idxmem8521
#8521 (10.6 s, 0.9.98.3, 16 GB machine at 93%, process private 4.4 GB while indexing; thread text in notes/in/8521.md). UI thread idle in GetMessageW: the machine was paging. Question: how much memory does indexing take on TODAY's dev (the engine and the index pipeline changed since 0.9.98.3), and is there an APP-SIDE limit we fail to use?
1. Which engine and which version ran in 0.9.98.3 and which in dev. Do not touch any engine repository (no PR, no patch there). If the cause is in the engine: only write the text for an issue, do not open it.
2. Measure on library v44/v45, full indexing: peak RSS / private of the process, split into Dart heap, native engine, PDF text extraction, SQLite; number of merge threads and writer heap size as passed by the app. 2 cores / 8 GB and 4 cores / 16 GB if possible.
3. Does the app already lower the load when the free memory is low (indexing resource sampler)? Does it work for memory and not only CPU? Test it with a fake sampler.
4. Fix only with a measured peak reduction and total indexing time not worse than +5%. No new setting. TABLE.tsv.
5. Already good on dev -> ALREADY FIXED with numbers and the commit.

## perf30-joinB
#8320 was merged 30.12 (~11:25Z) and #8306 28.12, so two finished pieces can go in. Owner's rule: many commits, ONE PR.
Branch perf/reader-rebuilds-3012 from the newest upstream/dev (check that it contains #8320 and #8306):
1. The 5 commits of perf/hidden-tab-font-load-hidden3 @ b65417696 that sit above #8320 (prbody/load-hidden3-fix, -qa): font change no longer rebuilds background tabs.
2. The 4 commits of load-settings. Variants: perf/reader-dialog-rebuild-on-8306 @ df67e23a5 and ...-on-8320 @ 9b017053d (prbody/load-settings-fix, -qa): opening a dialog / a workspace update no longer rebuilds all open readers.
FIRST check for every commit that dev did not already get the same change (git log -S; on 30.12 one of our waiting commits was already in dev and its cherry-pick came out empty). Drop what is already there and say so.
Resolve the focus lines by hand: keep the logic of #8320 and #8306. No squash, commits stay separate and in Hebrew.
Re-measure on the new dev with the tools named in the two verdicts (at least 3 alternating runs per side, normal + weak): font size change; opening History / Bookmarks / Workspaces with 15 tabs; scroll and tab switch must not get slower.
Tests: every new test fails on dev and passes on the branch; the file lists of both QA verdicts, -j 1 or 2.
merge-tree against all open PRs. BODY: one table (what was wasted, before, after), Refs #1692, short. The one behaviour difference of load-hidden3 (a background tab with its own zoom when the global size changes and returns) must be in the BODY as an open point.
Result prbody/perf30-joinB-fix. No PR.

## plug8531
#8531: when a folder is called exactly "אוצריא" the plugins "do not see the page"; renaming the folder (for example אוצריא98.3) fixes it. Thread in notes/in/8531.md. Which folder is meant is not known: portable app folder, data root, or library folder.
"Do not see the page" most likely = the plugin asks for the current book / page / text and gets nothing or an error (not a blank WebView): check both.
1. Every place in lib/, packages/ and the plugin bridge that looks for the segment `אוצריא` or `otzaria` in a path, splits a path at it, or strips a prefix up to it: lastIndexOf / indexOf / contains / split / RegExp / p.relative. Also in the JS SDK sent to the plugins, and the category or book id/path that the bridge returns (he_categories_enricher.dart:139 is one such place; follow its callers up to the bridge).
2. Real test: temp dirs `<tmp>/אוצריא/...` against `<tmp>/אוצריא98/...` for data root, library root and a personal book inside them; run getCurrentBook / getCurrentPage / getText / navigation / asset serving for a text book, a PDF and a personal book. Differences = the bug. Test on Windows style paths too (p.windows context, drive root `D:\אוצריא`).
3. The library itself has a root folder with this name (library/אוצריא/...), so two segments with the same name in one path is the prime suspect.
4. Fails-before test, root fix (last or real root instead of the first match), branch fix/plugin-folder-name-8531, `Fixes #8531` only if the reported situation is reproduced; else NOT READY + the exact question for the reporter.
Result prbody/plug8531-fix. No PR, no comments.

## flaky30
Seen 30.12 on #8311 (Linux shard 3/5), same base green on dev, so timing only: test/printing/printing_screen_divine_names_test.dart (settle() waits a fixed 40 x 10 ms of real time; should wait for the condition) and test/find_ref/find_ref_format_safety_test.dart "אין מיפוי אמין" (pumpFormatUntil limit). Make both wait for the condition with a generous bound, no weaker expectation. Prove with a loaded CPU (stress on all cores), before and after, 20 runs each. Goes into the ONE test PR, not a PR of its own. Result prbody/flaky30-fix.

## idxsize8533
#8533: index of a folder of personal PDF books was 8 GB, and after re-indexing with a build of dev (0.9.99, new engine) it is 11 GB and still growing. Thread in notes/in/8533.md. The build is somebody's fork build, but nothing suggests different indexing code.
Measure, do not guess: the same corpus in both engines, otzaria_search_engine 7.0.1 as 0.9.98.3 used it, against SeforimSearchEngine v0.3.5 as dev uses it, with the options of the app for USER documents (PDF pages: one document per page), not only library books.
1. Corpus: about 3,000 to 10,000 page-sized Hebrew documents (text from the library DB split into pages, as PDF extraction would give them). Two sizes, to show that the ratio is stable.
2. Table: total size on disk, size per file type / per field (positions, stored text, fast fields, term dictionary), number of segments, before and after the final optimise; size while indexing is running (old + new side by side).
3. If the new index is larger: which field or option does it, since which commit, what it is good for, and whether the app needs it for PDF pages. Also check that deleted / replaced documents of a re-index are really merged away, and that an old index directory is deleted after the move to the new engine (left-over old index files = a real bug).
4. A fix in the app → branch fix/index-size-8533 with a fails-before test. A cause in the engine → NOT READY + exact numbers and file/line for the engine repository. No PR, no comments.
Result prbody/idxsize8533-fix.

## fs0x0
Check on real Windows (GitHub Actions in the fork, windows-2025, same method as min30): F11 full screen, then minimise by the taskbar / Win+D (ShowWindow SW_MINIMIZE or WM_SYSCOMMAND SC_MINIMIZE sent to the HWND; windowManager.minimize() does nothing in full screen). Does the Flutter view get 0x0? By the code of window_manager it does (last_state is STATE_FULLSCREEN_ENTERED, so SIZE_MINIMIZED is not swallowed). PR #8525 depends on it, and its description says it was not measured. Measure dev and the branch fix/layout-swap-5994: view size, number of rebuilds of the app, theme.changed events. Result prbody/fs0x0-fix with the numbers only; the PR text is updated by the coordinator. No PR, no comments. Delete temporary branches or list them.

## idxsize8533 — result
Steady state is not larger (+1.4%). The growth = orphan segment files of the user index when it is reopened while merges of the closed writer still run; fixed in the engine's master (007abe70), not in v0.3.5 that dev pins. Waits for an engine release + pin by the maintainers. Files already orphaned are not deleted in master either. Our small branch fix/index-size-8533 deletes the three book-order files of the old index → needs QA.

## perf30-new2
Same job as perf29-new (notes/round29.md), for everything merged into dev since 29.12 12:00Z (`git log --since=2026-12-29T12:00Z --first-parent upstream/dev`): for every merge that touches lib/ — what it loads, listens to, rebuilds or writes, when, and whether anybody needs it at that moment. Measure 0.9.98.3-style user actions on the merge base before 29.12 against the newest dev (launch with 15 tabs, open a book, switch tabs, library panel, find-ref letter by letter, print screen): anything more than 10% slower or with more queries / rebuilds → find the merge, fix at the root without losing what it gave. Skip hunks of open PRs (perf/reader-rebuilds-3012b, #8518, #8525, #8535, #8536 are ours). One branch perf/new-3012, commit pairs, TABLE.tsv. Nothing found = say so with the numbers.

## src8433
Maintainer Y-PLONI on PR #8433 (30.12 14:27Z): the change is approved, and in addition the sources in the biography card must sit under a fold button; the links must NOT be visible by default ("the program is offline first").
Work on the PR branch itself: fix/biography-source-label-bio29 (head af6107172b; rebase on the newest upstream/dev, keep the commits).
1. lib/tools/biographies/widgets/biography_card.dart: the "מקורות" row becomes a fold header, closed by default, using the fold widget / style that the card or the app already has (look for the existing expander in this card and in the shared widgets first; no new design, no new setting, no colour overrides). Open/closed is per card, not stored. Closed = no link in the widget tree.
2. Keyboard: Tab reaches the header, Enter/Space toggles. Screen reader: expanded/collapsed state and the label. RTL arrow direction by the rule of the repo (RtlIcon / OtzariaIcons).
3. Every place that shows the card (biography screen, dialog from a book, print/copy/share if there is one, plugin API stays as it is). Copying the text of the card must not lose what it gave before.
4. Tests, first failing: closed by default, opens by tap and by keyboard, labels as before after opening; another card opens closed. Update the test of the PR to open the fold first.
5. Real screenshots (REAL app, same place and window as the ones in the PR): R. Shlomo Zalman Lifshitz closed and open, light, plus R. Yochanan open. Push to qa-shots/src8433-real and give the links and the text for the PR body. Do not look at the images.
Result prbody/src8433-fix (BODY.md = the full new body of the PR, short). Independent QA is a separate row. No push to the PR branch: push to fix/biography-source-fold-src8433, the coordinator moves it. No PR, no comments.

## all8440
Y-PLONI asked on PR #8440 (30.12 14:25Z): how expensive would it be to show ALL results, or at least all of them in 85-90% of the normal books (except very long books or a very common word)? They want raw numbers. Measure only, no code change in the PR branch.
Library v44, real engine, Linux profile build; normal and weak (2 cores).
A. Distribution. For all books of the library and about 40 queries (10 rare, 15 normal single words, 10 two-word phrases, 5 very common such as "כתב", "ו", "אמר"): the number of hits per book. Table: the share of (book, query) pairs with hits > 0 that fit into 1,000 / 2,000 / 3,000 / 5,000 / 10,000, for all books, for books by length (up to 5,000 lines, 5,000-15,000, above), and by the kind of query.
B. Cost at a limit of 1,000 / 3,000 / 5,000 / 10,000 / none, both paths (simple search in the worker, engine path), in Beit Yosef, one middle-size book and one tractate of the Talmud: time to the first list, time of the longest UI block (conversion, grouping, first build), memory of the results, time of a scroll to the end of the list and of a click on a far result, and typing a further letter while it runs.
C. Which part is expensive: search, text of the snippets, transfer between isolates, grouping, widgets. Is a list with lazy snippets (only line numbers for all, text only for visible rows) possible with what exists, and about how many lines of code.
D. A recommendation in three sentences: the limit that covers 90% and what it costs.
Result prbody/all8440-fix: VERDICT.md + TABLE.tsv + ANSWER.md = the comment for the maintainer, Hebrew, at most 12 lines plus one table, starting with the answer. No PR, no comments.

## swap5994 — closed
PR #8525 was closed 30.12: measured on real Windows (prbody/fs0x0-fix), the engine drops 0x0 metrics (Shell::ValidateViewportMetrics), also when minimising from full screen. Minimising rebuilds nothing. Do not resubmit. The disposed bottom bar in the report of #5994 needs another explanation (a real change of width/height across the threshold).
LESSON: a widget test that sets 0x0 by hand proves nothing about Windows. Measure the premise in the real app before a PR.

## Y-PLONI 14:30Z — "זיהויי שווא / פספוס" (8481 8466 8459 8511) + 8507: answered 14:37Z
- 8481: measured on all 8,068,680 lines of v44. 0 false positives. Two misses in the shared `AppFonts` rule (also in the book today): a font counts as supporting if it maps ANY taam (34 of 88 Hebrew Windows faces lack only U+05A2; 368 lines in 14 books), and meteg / sof pasuq / paseq (missing in Rubik) are not in the pattern (41,855 / 1,776 / 42 lines without taamim). Asked whether to open a separate PR → WAIT-MAINT, no code before an answer.
- 8507: link-target reports always go to Otzaria by contract, also for Sefaria books. Asked whether to open an issue → WAIT-MAINT.

## seg8506 (30.12, maintainer comment on our open PR #8506, issue #8493)
Nathaniel, about the "after" picture: "it looks like two unrelated rows". He is right: `_buildTwoRows` in `lib/widgets/controls/segmented_control.dart` draws two separate SegmentedButtons with an 8 px gap.
Continue the PR branch fix/segmented-label-word-break-8493 @ 7e1782bed on a NEW branch fix/segmented-label-word-break-8493b, rebased on the latest upstream/dev.
1. First prefer ONE row: the segment padding is 12 on each side, so at the default panel width (318) the word "קטגוריה" (48.8) misses by about one pixel. Before going to two rows, measure the row with the tighter padding (8 = AppTokens.spaceSM) and use it if no word breaks. The padding that is drawn and the padding that is measured must be the same function. Verify the real numbers, do not trust mine.
2. Where two rows are still needed, they must read as ONE control: no gap, one outer frame with a shared line between the rows, rounded only at the outer corners. Prefer the simplest code; no new setting, no new public option if it can be avoided.
3. All users of twoRowsWhenClipped (settings_card, search_dialog, search_results_export, error_report_dialog): keyboard arrows, Tab order, selected frame ("white" theme), touch targets, RTL corners, text scale 1.0/1.15/1.3/2.0, dark theme.
4. Tests: default width stays in ONE row without a broken word; narrow width = joined rows. Keep the 15 existing tests. Goldens only if they really change: say which.
5. Real app pictures of the same panel, before (dev) / after, at 350 and at a narrow width with two rows; pushed to qa-shots/seg8506-real. BODY.md = full new PR body.

## re8446 (30.12, our open PR #8446, approved for testing, conflicts since dev 283ae3762 = #8157 and maybe #8079)
Branch fix/close-disabled-plugin-tabs-7883-v3 @ c615c61a5d90abd1b5f84f9eb1aa8984c38852fe. Conflicts: lib/tools/open_tool_tab.dart, test/plugins/bloc/plugin_system_bloc_correction_drafts_test.dart, test/plugins/bloc/plugin_system_bloc_uninstall_notifications_test.dart.
Rebase on the latest upstream/dev into a NEW branch fix/close-disabled-plugin-tabs-7883-v4 (do not push to -v3). Read #8157 first: it adds a bulk removal of unused plugins. The point of #8446 is that EVERY explicit disable / removal writes to the journal and closes the tabs, with the warning; so the new bulk removal must go through it too (test first: it fails before). Nothing of #8157 may be lost.
Tests: everything under test/plugins, test/tools, test/workspaces, test/settings/panels and test/settings/services, branch against dev. BODY.md = the full PR body, updated (keep "Fixes #7883"), with one paragraph about the bulk removal.

## hang8537 (30.12, [תקיעה] 15.6 s, a plugin tab was open; read the public issue first)
Public stack: flutter platform channel -> flutter_inappwebview_windows_plugin -> EmbeddedBrowserWebViewCore::PostWebMessageAsJsonInternal -> base::JSONWriter -> NumberToString. So the UI thread sat in WebView2 WRITING json of one message to a page.
What the coordinator checked in dev 283ae3762: `otzaria_rpc` returns `_successResp(result)` (plugin_bridge_handler.dart:543); only storage.get returns JavaScriptHandlerJsonResult (#3471). The method is NOT known. One plugin tab was live and several background plugins too, so do not assume it was the visible one.
The triage says the fix is JavaScriptHandlerJsonResult. DO NOT TRUST that: the stack shows WebView2 itself re-serialising what it was given, so a ready JSON string passed to PostWebMessageAsJson may cost the same. Measure first.
1. Read the Windows plugin source of the pinned flutter_inappwebview: how the reply of a JavaScript handler reaches the page (ExecuteScript / PostWebMessageAsJson / CallDevToolsProtocol), and who else calls PostWebMessageAsJson.
2. On a windows-2025 runner (time limit in the workflow, repo dudua99/otzaria, tmp/ branch) measure UI-thread time of one reply of 1 / 5 / 20 / 50 MB, number-heavy and text-heavy: Map as today; JavaScriptHandlerJsonResult; the same JSON as a STRING that the page parses with JSON.parse; chunks. Raw numbers.
3. List the bridge methods that can return large or number-heavy data without a limit (getBookContent, search, semantic.nearest, database query, network.fetch, storage...), with the size of a realistic answer on the library.
4. Fix at the root for ALL methods if the numbers support it, without changing what a plugin receives (same types, null, big ints, NaN, Unicode line separators, `</script>`); a failing test first. If the root is in flutter_inappwebview, say so (branch in that repo's fork, never a pin to our fork in pubspec). If no realistic method reaches seconds, say NOT REPRODUCED and add only what the report lacks (plugin id + method + reply size, once, when a reply is large), no private text in the log.
Rules: no PR, no comments, never tag palmoni5.

## re8535 (30.12, PR #8535 closed by Y-PLONI 15:4xZ; issue #5994)
Our own QA missed both, because its far-scroll tests used roots of equal height. What the maintainer found (read his full comment on PR #8535):
A. After a manual scroll the active heading may be outside the build window. Arrow down from the search field, and moving with the arrows at the edge of the cache, can only focus rows that are already built. The existing focus target is lost, including the behaviour fixed in #3247.
B. The automatic scroll to a far heading guesses by the height of the built rows and gives up after 4 jumps. With branches of different heights the target may never be built; the highlight was already updated, so a further move inside the same heading does not retry. Example: the seifim structure of Mishna Berura, 697 roots with subtrees of very different sizes.
Direction he checked: the existing ScrollablePositionedList reaches a root by INDEX (solves B). The full fix also needs focus order by the TREE MODEL, and moving the focus after the target row is mounted (solves A).
Do:
1. Start from fix/alt-toc-lazy-semantics-5994 @ 1ab625a9a, new branch fix/alt-toc-lazy-semantics-5994b on the latest upstream/dev. Remove the estimate (_jumpTowardEntry) entirely.
2. Tests FIRST, on real shapes: roots with 0, 3, 40 and 200 visible descendants mixed, 697 roots; the active heading is a deep descendant inside a tall branch (its root is built but the row itself is far below: index alone is not enough). They must fail on the closed branch.
3. Keyboard: arrow down/up from the search field and inside the list, across the cache edge in both directions, Home/End/PageUp/PageDown if they exist today, after a manual scroll away from the active heading, with expanded and collapsed branches, several structures, chips mode, RTL. Compare key by key with upstream/dev: the same focused heading after every key press.
4. A failed scroll must be retried or must not mark the heading as handled.
5. Keep the gain (21,129 -> 32 semantics nodes per scroll) and measure again; also opening the panel and expand all.
6. Look first whether another tree in the app already solves focus by model with a lazy list (nav side panel, library tree, TOC) and reuse it. If the complete change becomes large, say so in VERDICT.md with the size and the parts, before polishing.
Rules: no PR, no comments, never tag palmoni5.

LESSON for QA of any lazy list: item heights in tests must differ as in the real library, and every key press is compared with dev when the target row is not built.

## new30d (30.12 15:24-15:57Z)
- width8544: long book in the combined view (Shulchan Aruch at siman 259 in the report), opening the commentators pane narrows the text and another, much earlier siman (143) is shown. Reproduce on dev with the real reader and real rows (heights differ!) at several depths, right after a long wheel scroll and also at rest; close the pane again; font size and window width change the same way. Commits after the reporter's version that may have fixed it: 09dff26c2, edad7117b, 78d3feb09. If dev is fine prove it with a test that fails on the 0.9.98.3 code; related: #1542.
- bio8543: hang of 7.6 s "went through the biography names". The triage says fixed in dev by ec1339862 (#4705, is in dev). Prove or disprove: the biographies screen on dev with all ~4,300 cards, fast scroll, jump by letter, leaving the screen; longest frame before/after. No closing, no comment.
- ws8542: "when I open something in one of my workspaces I am moved to the workspace Chavruta, and at almost every small message the screen goes empty". In the diagnostics the current tab is the plugin tab named Chavruta, the screen was the settings, 9 of 14 tabs are plugin tabs. So perhaps a plugin tab takes the selection back (focus restore, wake after suspend, the plugin asking to be shown) when something else is opened. Look for every path that can select a plugin tab or switch a workspace without a user action; try with a test plugin. The empty screen is a separate known family (#7427, #4476, PR #6882).
- inbook8440b: from the all8440 measurement: in the test harness an in-book search that goes through the engine (option "grammatical prefixes") got 0 results because the request of the panel has empty facets; the same request sent straight to the engine with facet "/" gives 27. Only a harness problem, or also in the real app? Check with the real app on a real library and index. If real: branch fix/inbook-engine-facets-3012 with a test first.

## re8446 — dropped (17:10Z)
Y-PLONI force-pushed fix/close-disabled-plugin-tabs-7883-v3 himself (875d01fcf, on dev 1276864e5, one commit). It is his version now; -v4 is not needed.

## jitter8546
The reporter's build contains the earlier fix a9e31c371 (#7661, checked: his commit is ahead of it), so this is a different cause. lib/indexing/indexing_work_status.dart, indexingWorkStatusItem: `detail` is "progress x/y" and, only while pdfTotalPages != null, also " · PDF extraction: a/b pages". Between two PDFs pdfTotalPages is null, so the line gets longer and shorter with every file; if it wraps, the panel changes height (hypothesis, prove it). The page numbers also change width on every update, and pdfPhase retry changes the label. Reproduce with the real work-status panel at the real width: record its height and the positions of its buttons over a run of several PDFs (1 page, 1,200 pages, scanned, retry). Fails-before test: height and button positions stay the same for the whole run. Prefer a small change (one steady layout) over a new state. Check normal and compact density, text scale 1.3, a second panel under it.

## new30e (30.12 17:08-18:35Z)
- wincontrast30 qa: check what the author did not: (1) the FULL app on windows-latest. "Actual app / windows x64" in the plugin resource workflow already starts the real app there: copy its data/scenario setup, the author's 3 minute timeout was a missing scenario. (2) real screenshots for the PR: reader with commentators, settings, search results, a dialog, a menu, in Night sky and in a custom yellow on black, before (dev) and after. Artifacts are blocked for the coordinator: push the PNG files to a branch qa-shots/wincontrast30-real, never look for them as artifacts. (3) toggling while a book is open: reading position, text selection and open dialog survive. (4) second window. (5) cost when the option is off: no extra rebuild of MaterialApp, no GetSysColor call. (6) isContrastScheme compares a whole ColorScheme per heading: measure while scrolling in contrast mode. (7) light theme builder used for a dark contrast scheme: anything that checks AppThemeData.dark only? (8) disabled buttons, chips, switches, checkboxes, sliders, progress bars, focus ring: visible in all four Windows themes. Time limit on every job. The high contrast setting is system wide: only on a cloud runner, never on a person's computer.
- re8535c: state after QA: branch @ 8ed1af548, 76/76. Left: after a manual scroll far from the marked row, focus enters the marked row (built but not laid out) and the arrows do nothing. The failing test is ready: wip/qa-re8535 @ 9abc68e06. Direction from QA: when focus enters a row that is not laid out, first bring its branch into view (jumpTo(index) of the root, then ensureVisible), then move. Take the test into the branch, then compare again key by key with dev: Tab, PageUp/PageDown, Home/End, chips, RTL. Also do what neither round checked: author points 2-4 (node count and cost measured again, conflicts with open PRs, 697 roots). If the change becomes large, stop and say so with numbers.
- hl8552: no reproduction steps, no error in the report. Same machine type works for a friend, so an option or a state of the book. On dev with the real reader and a real library: single word in a long book (Shulchan Aruch Yoreh Deah, 4,507 lines, partially loaded, 4 commentators, split view), then with each search option (prefixes, suffixes, spelling, typos), nikud on/off, result opened from the pane by mouse and by Enter, a second search in the same tab, after switching tabs. Table: option -> in the list yes/no -> highlighted yes/no. Fixes already in dev that may cover it: 93547f21, c8dd03a0. If everything is highlighted on dev, say NOT REPRODUCED with the table, no fix.
- key8555: rule already decided by the team (#6626, #6688): a shortcut does not fire while typing. lib/plugins/view/plugin_sdk_scripts.dart:78-153 (__otzariaIsEditableTarget, _forwardHostShortcut). Check with a real WebView: input, textarea, contentEditable, the same inside an iframe (same origin and srcdoc), open and closed shadow DOM, focus still on a Flutter widget when the plugin's box is clicked, key repeat, Hebrew and English layout. Fix only a case that really fails, in the shared rule, not per plugin.
- 8554 (tab title shows only the place): intended behaviour below 24 px, waits for a maintainer decision. No work.
- 8550: fixed in dev by 8652a42a3 per the triage. No work.

## new30f (30.12 19:10Z)
- find8558: checked in library v44, table book_acronym: the alias ב"י DOES exist for בית יוסף (book 3900, only ב"י and בי"ת), so it is not simply missing. But ב"י is also attached to בן יהוידע על סוכה (2540) and על בבא קמא (2532), and בי without quotes only to six other volumes of בן יהוידע (2544 2531 2535 2546 2553 2534); בית יוסף has no בי. Two separate questions: (1) data: the aliases of בן יהוידע are random per volume and look wrong -> Otzaria/SeforimAcronymizer, like #8301 / PR 150 there (check HEAD of that repo first, v45 was built from its release 20261229; the wide comparison as in prbody/8301-fix). (2) app: with the three candidates, why does "ב"י יוד צט" not prefer the only book that has Yoreh Deah siman 99? Trace _detectBooks and the ranking; see 32517dea5 and 3d1c58b1a (#7955). Also "בי יוד צט", "ב"י יו"ד צט", "ב"י או"ח א", "ב"י חו"מ". Say clearly which part fixes the report alone. If only data: verdict LIBRARY with the patch, no app code.
- 8557 (jump to a heading by typing, without the side pane): a suggestion without approval. No work.
- 8367 (index folder size): the reporter re-indexed: library 14 files 1.76 GB (fine), user 60 files 17.7 GB and still growing "also when the app is closed" (before: 82 files, 27 GB). Our run with the same attached database: about 3 GB, 15 files. Asked 30.12 19:2xZ for the file list with in-meta / in-managed flags, whether otzaria.exe is still alive, and the size of the personal books. WAIT-REPORTER. Suspects: orphan segments (SeforimSearchEngine 108), a closed app whose process keeps merging, large personal PDF files.

## segall8506 (30.12 19:35Z)
Nathaniel on PR #8506 (19:24Z): the place we fixed is the least of it, other places have the same bug and will not be solved this way. (His picture does not open for us; we asked which screen. Read the PR for his answer.)
Cause as far as known: the measuring runs only with twoRowsWhenClipped (page shape panel, search_dialog, search_results_export, error_report_dialog, narrow SettingsSegmentedTile). All other users of AppSegmentedControl (about 60 calls: git grep -nE 'AppSegmentedControl|SettingsSegmentedTile' lib) get no measuring, and any control with 2 options never gets it (options.length <= 2).
Do:
1. Start from the PR branch fix/segmented-label-word-break-8493 @ 4d82c54b6 (check that nobody pushed since), new branch fix/segmented-labels-everywhere-8493 on the latest upstream/dev.
2. TABLE.tsv first: every user of the control x width (the real narrowest and default width of its panel/dialog; settings on a 360 wide phone) x text scale 1.0/1.3 x Hebrew/English: word broken / label cut / fine. Real fonts, not the test font: the first case was lost by 0.1 px.
3. One rule in the shared control, not per place: a word is never broken. Order: normal padding, tight padding, joined two rows, and for 2 options or when even that does not fit, one option per row in the same frame. No smaller font, no ellipsis on a word that fits another layout. No new public option if possible; if every user can use the rule, remove twoRowsWhenClipped.
4. No layout cost for controls that fit: measure once per width/text/scale, not on every build. No change of a single pixel where the labels fit today (goldens).
5. Intrinsic sizes: a control that is measured in a LayoutBuilder cannot stand inside IntrinsicWidth/IntrinsicHeight/AlertDialog content; check every dialog in the list.
6. Real screenshots before/after of every place in the table that was broken (qa-shots/segall8506-real).

## linkroute8507 (30.12 20:10Z)
Y-PLONI on PR #8507 (14:29Z, 19:59Z): reports about things that belong to Sefaria should be passed on to them; "open a PR, here and in the website too".
Today: a report of kind link_target always goes to Otzaria (packages/otzaria_report_contract/README.md; website docs/text-corrections/CONTRACT.md 2.6, src/lib/errorReportLogic.js getEmailRecipients, src/lib/corrections/report-email.js). Only text reports of a book with source_folder ~ /sefaria/i go to Sefaria.
Facts, counted in library v44 (table link x connection_type x source of both books):
- LINKER = links made by OUR linker: 1,070,045 of them are between two Sefaria books. So "the book is from Sefaria" alone is WRONG: it would send Sefaria reports about our own links.
- COMMENTARY Sefaria -> non-Sefaria 576,375 and TARGUM 6,012: ours as well.
- all other types between two Sefaria books (COMMENTARY 1.85M, OTHER 1.55M, EIN_MISHPAT 137k, REFERENCE 116k, RELATED 83k, MESORAT_HASHAS 46k ...) look like links of Sefaria.
Rule to prove, then implement: a link belongs to Sefaria only if BOTH books come from Sefaria AND the connection type is not LINKER. Prove it in the generator of Otzaria/SeforimLibrary (public): does anything of ours (manual links, dibur-hamatchil matching, approved-target-corrections, links repaired by us) also write other types between two Sefaria books? If yes and it cannot be told apart in the database, those stay with Otzaria. When in doubt: Otzaria.
App (branch feat/link-report-origin-8507 on the latest upstream/dev, NOT on the branch of #8507): the report already carries connectionType and namespaces (source o/u/d:), but not the text provider of the target book. Add the smallest additive field(s) for it in lib/models/link_target_report.dart + the contract package (README, fixture, tests). connectionType must be the RAW type of the database: check that no code normalises it on the way to the Link model. Links from a report on MISSING links have no type: they stay with Otzaria. Personal books, attached databases and PDF: Otzaria. Queued reports of older versions must still be accepted and sent.
Website (Otzaria/Otzaria_Website, default branch, read its CLAUDE.md first; tests with vitest): validation accepts the new field and still accepts reports without it (-> Otzaria); getEmailRecipients gets the decision from ONE function next to link-target.js; same primary/cc convention as text reports of Sefaria, but Otzaria must ALWAYS get a copy, because link corrections are also collected on our side (registry of approved target corrections); report-email.js has two special cases of link_target (sourceOnly, sourceRecipients): keep them right; the mail to Sefaria must be readable for them (refs of source and target, link to sefaria.org, no internal ids, no address of the reporter beyond what text reports already send). The fixture file is byte-identical in both repositories by contract. Digest/signature fields of link_context: check that a new field does not break the content digest of old clients.
Order of merging: the website first (tolerates both), then the app. Write that in both bodies.
Tests: table of cases (type x provider of both books x problem kind x old client) on both sides. No real mail anywhere, no real report data.
Delivery: push the app branch; the website change as website.patch (git format-patch) in prbody, with the base commit in VERDICT.md. The coordinator opens both PRs.

## qa3012 (30.12 20:15Z, points from the coordinator's code review; small fixes may be pushed to the branch)
- re8535c: two rounds found a new gap each time, so do not repeat the author's list: build your own. Unequal branches, chips mode, several structures, collapse the marked branch while the focus is in it, heading search while the marked row is far, holding an arrow key (key repeat) across the cache edge, mouse click after a far jump, resize of the panel, book change during the jump, RTL and LTR. Every key compared with dev. No endless frames at rest, no focus stolen from the text while reading.
- winmotion30: (1) SystemMotion.messageDuration(null) returns null: which duration do messages without an explicit one get, and are they extended too? If not, the setting works only for part of the messages. (2) messages with a progress/indefinite duration must not change. (3) SystemMotion.init sits in main(): AGENTS.md "Startup Path" - justify that it is needed before the first frame or move it after reveal; measure. (4) AnimationControllers created before the value arrives, or while it changes: end state correct, no page stuck half open. (5) remote desktop and virtual machines have this off by default: list what looks different then (drag preview, page swipe, splash). (6) merge with feat/windows-contrast-theme-3012 (PR #8564): both touch flutter_window.cpp/.h and app.dart; whichever merges second needs the resolution ready.
- jitter8546: (1) the minimum height stays after the WINDOW is resized: narrow -> text wraps to 3 lines -> wide again leaves empty space; the key holds only the text scale, add the available width. (2) two doc comments stand together above _steadyKey, one of them belongs to _SteadySize; at most 2 lines each. (3) opening/closing the details of one row (_expanded) must shrink the card. (4) a job that ends while another continues. (5) cost: a post frame callback per update of the progress, twenty a second.
- width8544: 26 scenarios without a jump. Open suspects: a navigation that stays active (isNavigating cancels the anchoring), page shape, PDF companion. No more work until the reporter answers.

## srcalign8433 (30.12 20:15Z)
Y-PLONI on PR #8433 (20:07Z): the change is good, but "הצג מקורות" is not level with "מקורות" (he drew a line under them). Measured in his picture: the letters of the label start at y 23, the letters of the button at y 29: the button is about 6 px LOWER, although the branch has an alignment fix (row(..., baseline: true)) with green tests.
Likely cause (prove it): a horizontal RenderFlex reports the HIGHEST baseline of its children, and in the label (Icon + Text, centred) and in ActionButton.ghost (text + ExpandingChevron) that can be the baseline of the ICON font, not of the text. In widget tests the icon font is not loaded, so the numbers there differ from the real app; the test also allows a deviation at text scale 2.0 for the same reason.
Do: branch fix/biography-source-label-bio29 @ 89208c779 (check that nobody pushed since; the maintainers push to our branches). First reproduce with the real fonts (OtzariaIcons, the Fluent font of the chevron, Noto Sans Hebrew) loaded in the test, and in the real Linux app; print baseline of label text and button text in both. Then a fix that does not depend on icon baselines. Prefer simple: ActionButton.inline (dense, made for an action inside a line) and one row where label and button are centred on each other, the opened links below in the value column, instead of the baseline parameter. The text of the button should also look like the other values of the card (size), not bigger. Difference of the two text baselines <= 1 px at text scale 1.0, 1.3, 2.0, DPR 1, 1.25, 1.5, closed and open, compact and normal density.
Tests: the existing three alignment tests must load the real fonts, or they prove nothing. Rebase on the latest upstream/dev. New real screenshots (closed + open) that replace the ones in the body (they were taken before the alignment), measured numbers in the body.

## new30g (30.12 20:15Z)
- reb8428: branch feat/notes-screen-compact-rows-7982 @ 0b82ef457. Conflict only in lib/personal_notes/view/personal_notes_screen.dart. dev (0214a7037c, mmichaelush) added to the old card a MetaChip with NotesMessages.notePlaceIsEstimated + tooltip noteEstimatedPlace(note), the same text in the view dialog, and showEstimatedPlace(note) when opening. Rebase and carry ALL of it into the compact row (a chip in the chips line). Prove nothing of dev is lost: list each added line of dev and where it is now; a test that the chip appears in the compact row. Body: update the numbers.
- pdf8565: lib/library/models/library.dart getCompanionBook: when the shelf of the book has no PDF, it searches the WHOLE library by normalized title and takes the first (same source first, then any). So for a chumash without its PDF files, any PDF named "בראשית" (a personal file, another set) is taken as "the same book" and the reader jumps to it. There is already getUnambiguousCompanionBook (66c64b6b00, 25.12) for the find-ref button. Go over ALL callers of getCompanionBook/getCompanionBooks (reader button, preview panel, find ref, Talmud open format, printing, PDF screen back to text, plugins) and write a table of what each expects. History first: 6f2664e9cc (Yerushalmi/Bavli), 095368b00f. Do not break: a personal PDF that a user added on purpose for the text of the same name (is there a test or an issue for it?), Talmud Bavli, a book with its PDF on another shelf of the same source. Reproduce with a library of two unrelated books with one name. If the right rule is a product decision, write the options with examples and stop (NOT READY).
- speed8560: report data (public triage text only): 15,509 books, 7,137 personal, 3,938 PDF, engine 0.3.5, last five searches 713, 788, 917, 289, 1320 ms, exact mode with grammatical prefixes and suffixes. No engine changes and no engine PR. Measure the path in the app on a synthetic index of that size with many personal documents: how much is the engine, and how much is ours (facet counts, catalogue, snippets, highlight, sorting, first paint). First result on screen, not only the end. Compare with the last official release if it can be built. Anything of ours above 50 ms is a candidate; the engine part goes to notes only. Known already: idxsize8533 (segments, engine issue 108).

## qa8506all (30.12 20:25Z)
- PR #8506 stays as it is (Y-PLONI wants it on its own); this branch becomes a SEPARATE PR after 8506 is merged. So: rebuild the branch on the latest upstream/dev without the merge commit: the two commits of 8506 first (or none, if it is already merged), then ours.
- The picture of Nathaniel-260 is at notes/img/8506-nathaniel.png (327x152). Do NOT open it as an image. Read its text with tesseract (heb.traineddata from github.com/tesseract-ocr/tessdata_best, enlarge x4 first), find the selector with these labels in the code, and prove that exactly that place is fixed at its real width. If the text cannot be read, say so.
- Real app, before/after (Hebrew UI): the 7 places listed in BODY under REAL SHOTS NEEDED, plus the place of the picture. The real width of every pane or dialog, also the phone width 360: the author measured only selector widths of 240-480.
- Rows of one option each: is it clear that it is ONE selector with one choice; which option is selected; arrow keys, Tab, Space, screen reader (selected, position); RTL; compact density; text scale 1.3 and 2.0; mouse hover; focus ring not cut.
- Height grows when a selector moves to rows: nothing below it is cut or overflows (fixed-height dialogs, settings rows, toolbars, popups).
- No flicker between the two layouts while a pane is being resized: at one width there is one answer, and a change of the selected label (bold?) must not change the layout.
- The cache of 256: the key must hold the font family, weight, letter spacing, text scale, icons and direction. A font change in the settings must measure again.
- 17 calls with computed labels were not measured: measure them.

## re8564 (30.12 20:55Z)
Y-PLONI closed #8564 (20:47Z). His finding, checked in the code and correct: the palette maps secondaryContainer = COLOR_HIGHLIGHT and onSecondaryContainer = COLOR_HIGHLIGHTTEXT, but shared components paint the text of a selected row with onSurface / onSurfaceVariant / primary. Yellow theme: yellow on yellow, 1:1. The four built-in themes: 1.44 to 1.91:1. Reproduce: select a heading in the table of contents (lib/widgets/lists/nav_tree_tile.dart ~312-337); move with the arrows in the library results (lib/library/view/library_rows.dart ~199-231). The same pair is in find-ref, the tools panel and the plugins picker. He tried a narrow fix (tabs and the navigation button): titles of selected rows were still unreadable. What he requires: check the PAIRS in the shared selection components, and verify on Windows with a built-in theme AND the custom yellow theme.
Branch: start from feat/windows-contrast-theme-3012 @ 3a2c1889f, new branch feat/windows-contrast-theme-3012b on the latest upstream/dev.
1. Detector first (must fail on 3a2c1889f): a reusable test helper that walks every RenderParagraph and every icon of a pumped tree, reads the colour of each text span, renders the tree WITHOUT the text to get the real background pixels under it, and reports the ratio. Threshold 4.5 for text, 3.0 for icons and disabled text. Do not compute the background from the theme: that is exactly what was missed.
2. Run it for the 5 palettes on: each shared component in every state (normal, hover, focus, pressed, selected, selected + hover, selected + focus, multi selected, disabled, current search hit, drag target), and on the real screens: reader with TOC, commentators pane, library (rows, tiles, preview), find-ref, search with filters, settings, tools panel, plugins picker and store, calendar, notes, history, bookmarks, dialogs, menus, tabs strip, title bar, snack messages, tour card, update banner. Table: place, state, ratio before, ratio after.
3. Fix at the root: whoever paints AppSurfaces.selectedRow / secondaryContainer (also with alpha: 0.4, 0.55, 0.82, blended over the window) must take the text and icon colours from one paired source. In the normal themes nothing may change, pixel for pixel (golden or image comparison against dev in light, dark, and the special variants). Prefer one helper used by all over if-contrast branches in each file. Think also of the other direction: primary text (a link colour) on the selected row, a count badge or chip inside a selected row, the match highlight inside a selected row, ripple and focus fill (known and left open in the first round: ThemeData.focusColor, disabled at 38%, window buttons): close these three too if it is cheap.
4. grep for every direct use of secondaryContainer, primaryContainer, primary.withValues and fixed colours in lib/, and go through ALL of them, not only the ones he named.
5. Windows run on the GitHub runner as in the first round, full app: Night sky and the yellow theme, with screenshots of SELECTED rows: TOC heading, library result by arrows, find-ref result, tools panel, plugins picker, before (3a2c1889f) and after.
Body: start from prbody/wincontrast30-qa BODY.md, add what was closed and why, and the table of pairs.
