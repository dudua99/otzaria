claim: fix-8220b
worker: 00-W5
started: 2026-12-27T05:02:43Z
instructions: FIX.md + notes/ms27.md section 8220b
plan: reproduce #8220 (saved tab of a renamed book = blank page) as failing test, root fix, result prbody/8220b-fix
heartbeat: 2026-12-27T05:05:27Z
done so far:
- dev already has a verified rename table (lib/data/official_book_title_renames.dart, ypl c95be017c, PR #7940 rejected id-only lookup because of book splits e.g. 3875)
- id 1984 is NOT in the table; its title changed in the v42->v43 delta (patch-v42-v43 upsert_book 1984 'חידושי הרמב"ן על בבא בתרא', 952 lines); 1984 absent from v40-v41 and v41-v42 patches; 2463 IS in the table
next: read v41 full DB title of 1984 (old side), check every rename in v40..v44 deltas vs table, failing test, add verified entry; plus check empty-content blank page path
heartbeat: 2026-12-27T05:18:25Z
wip: wip/fix-8220b 5c11a284a64dc0e576b6f055158081fd46fbdc49
done so far:
- branch fix/renamed-book-saved-tab-8220: test+fix 1984 table entry (verified v41 db + patches 41-42,42-43,43-44), test+fix notes migration marker includes table length, test+fix official book with 0 lines -> TextBookError
next: related suites branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, BODY/VERDICT
heartbeat: 2026-12-27T05:24:34Z suites running (/tmp/w/suite.sh: flutter test -j 1 test/text_book test/tabs test/personal_notes test/data on branch then base worktree)
heartbeat: 2026-12-27T05:41:21Z branch suite at +3503, 0 failures so far
heartbeat: 2026-12-27T05:57:56Z branch suite +6549 ~4 -0; fix branch pushed fix/renamed-book-saved-tab-8220 @ 5c11a284a; base suite running
heartbeat: 2026-12-27T06:17:43Z base suite running
done: prbody/8220b-fix f4db107d6d9789fa13dddf0518674e2f660ba397 (branch fix/renamed-book-saved-tab-8220 @ 5c11a284a, READY)
