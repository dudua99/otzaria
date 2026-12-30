claim: crash8338
time: 2026-12-30T07:55:42Z
worker: 99-U1
instructions: WORKER.md + FIX.md + notes/pal30.md crash8338
next: read notes
heartbeat: 2026-12-30T08:35Z
done so far:
- keyboard path (KeyboardManager -> EncodeUtf16) never inserts a lone surrogate (engine HEAD source); Dart jsonEncode escapes a lone surrogate as \ud83d and rapidjson rejects it -> setEditingState cannot carry one.
- remaining real path: Dart selection offset INSIDE a surrogate pair (setEditingState accepts it), then TextHook -> AddText inserts between high and low -> GetText (wstring_convert) aborts. flutter/flutter#181759 (open): RTL TextField, caret between emojis lands inside a pair.
next: flutter test with real fonts (NotoColorEmoji) to prove RTL getPositionForOffset/tap returns an offset inside a pair; engine unit test patch for TextInputModel.
heartbeat: 2026-12-30T09:05Z
wip: wip/fix-crash8338 94b1544 (engine patch crash8338-engine.patch + harness/build.sh native gtest + probe/ widget tests)
done so far:
- widget test (Rubik+NotoColorEmoji, TargetPlatform.windows): tap in RTL TextField sends setEditingState collapsed offset 14 of 15 (inside the last emoji pair).
- native harness with the engine's own TextInputModel + fml: SetText(caret 14) accepted, AddText("x"), GetText -> std::range_error wstring_convert::to_bytes -> abort.
- patch: fml Utf16ToUtf8/Utf8ToUtf16 replace invalid with U+FFFD (no wstring_convert), TextInputModel SetText/SetSelection snap out of pairs. 10 new tests fail before, 185/185 pass after; 40,000 fuzz cases = python decoder. Files identical in native.2 source 6d5933cd.
next: try real Linux app repro (apt gtk3-dev), then BODY/VERDICT -> prbody/crash8338-fix
done: prbody/crash8338-fix 381e8e3
