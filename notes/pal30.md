# 30.12: issues assigned to palmoni5 WITHOUT a PR (owner: palmoni5 is away; until the end of 31.12 we take them and submit)

Threads: notes/in/<N>.md, read the whole thread first. Automatic triage text is a guess, not a fact. Result prbody/<key>-fix (VERDICT.md + BODY.md, hebrew, factual).
Workers open no PR and write no comments: the coordinator does. Public repo: no private report data. Reports that need the minidump: say exactly which address / thread / register
is needed, do not invent a stack. No reproduction and no proven cause = NOT READY, no speculative fix, no blanket try/catch. No new settings.
Every temporary Windows job: time limit, tmp/* branch, delete at the end. Save progress to wip/fix-<key> after each step.
NOT in scope: #7516 (palmoni5 has flutter_inappwebview PR #95), #8447 (our PR #94), #6367 (another session).

## crash8463 (#8463): access violation in get_accName -> GetNameAsString16 -> GetName (ax_platform_node_delegate_base.cc:269), read at 0x13
The report is from 0.9.98.3 (stock engine 3.47.7). dev now uses palmoni5/flutter otzaria-3.50.1-native.2 with patches 080 (child already deleted, flutter#197435), 090, 100 (stale pointers
after a rejected update, flutter#198221), 110. Question: is this path covered? Read the engine source with the patches: who owns the node a COM client still holds after the tree node is deleted
(AXPlatformNodeWin::Destroy, delegate_ = nullptr, FlutterPlatformNodeDelegate lifetime, MSAA proxy / temp id). Reproduce in the engine's accessibility unit tests or with a small Windows job:
hold IAccessible, delete / reparent the node, call get_accName. Test on the stock engine and on native.2.
Covered -> prove it by the test on both sides, name the patch, write the closing text. Not covered -> smallest patch + test, as a branch in our own fork of the engine only if it can be pushed; otherwise a patch file in prbody.

## crash8338 (#8338): fail-fast in _invoke_watson, candidate stack TextInputPlugin::TextHook -> SendStateUpdate -> TextInputModel::GetText -> Utf16ToUtf8 (std::wstring_convert "bad conversion")
The stack is a scan, not a real unwind. Two different ideas, test both by counting, in the engine text input code:
(a) an UNPAIRED SURROGATE in the model (emoji / rare character deleted or selected by half, IME, a paste cut in the middle, a maxLength formatter or our own substring that cuts a pair) -> to_bytes throws -> crash;
(b) huge text (see #5131 / #5152, the limit in personal notes). For (a): does a lone surrogate typed or set from Dart (setEditingState) crash the current engine on Windows? Find every place in lib/ where a
TextEditingController value or selection can cut a pair (length limiters, custom formatters, RtlTextField, delete word, nikud helpers). Real path found -> failing test + root fix in our code; engine part described or patched.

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
