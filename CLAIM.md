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
