claim fix-7686a
worker: 99-U9
started: 2026-12-21T06:31:58Z
instructions: FIX.md + notes/7686.md + prbody/7686-fix (owner option א)
next: read notes
wip: wip/fix-7686a ada91555c
done so far:
- failing tests committed (4 fail on dev a1ec75174: in-book smart/regular fuzzy x2, global new fuzzy, existing tab fuzzy); 2 guards pass
next: fix in lib/search/view/search_dialog.dart _buildModeSelector showFuzzy + auto switch to exact on semantic bloc stream
wip: wip/fix-7686a 4da49b2c6 (test ada91555c + fix 4da49b2c6); 6/6 new tests pass on branch
running: related suites (list: grep -rl SearchDialog test + test/text_book/*search*) -j 1 on branch and ../base (dev a1ec75174 + new tests)
next: counts -> analyze/format/ui_lint -> merge-tree vs open PRs -> fix branch fix/in-book-fuzzy-mode-7686 -> prbody/7686a-fix (no shots? visual = selector change; shots per SHOTS.md)
done: prbody/7686a-fix 87e7f35 (fix/in-book-fuzzy-mode-7686 @ 4da49b2c6) 2026-12-21T06:52:15Z
