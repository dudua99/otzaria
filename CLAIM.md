claim: 2026-12-22T08:59:10Z worker 99-U1
instructions: FIX.md + notes/7860.md + notes/in/7860.md
next: read notes, write failing test
heartbeat: 2026-12-22T09:13:13Z
finding: main case ALREADY FIXED on dev by 504a510c0 (PR #8013, #7966) — saveLastTyping in _applyEditToTarget. Remaining gap: semantic edit paths (_submitSemanticSearch edited branch; edit->new semantic tab; semantic edit->new regular tab) do not save last typing.
branch: fix/semantic-edit-last-typing-7860 (local); tests in test/semantic_search/semantic_search_dialog_test.dart group "issue #7860"
next: run failing test, fix, push wip/fix-7860
done: prbody/7860-fix 9bb8a866a (2026-12-22T09:32:11Z) — READY, branch fix/semantic-edit-last-typing-7860 @ 84b8744f4
