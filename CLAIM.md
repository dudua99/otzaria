claimed: 2026-12-21T12:47:58Z by worker 99-U1
what: fix-7925
instructions: FIX.md + notes/7925.md + notes/in/7925.md
wip: wip/fix-7925 (not yet)
next: read notes
progress 2026-12-21T12:49:13Z: wip/fix-7925 465a1c1f70: test (fails on dev: U+0E001 expected vs U+0F3AD) + fix in buildParallelEditionsAction (iconOf). branch fix/parallel-edition-icon-7925
next: suites test/book_common + text_book_screen/pdf toolbar tests branch vs base, analyze/format/ui_lint, merge-tree, real shots (need non-companion parallel edition data)
progress 2026-12-21T12:53:01Z: suites branch 690/0, base 689/0; analyze/format/ui_lint clean; merge-tree dev + 38 open PRs no new conflict. Running real shots (harness /root/shots/shots_7925_test.dart injects a hebrewbooks edition via ParallelEditionsService @visibleForTesting hooks; book 'תשובות הרמב"ם')
done: prbody/7925-fix 8306108520e02a0d19c0befa2143bd4717b01fc2 2026-12-21T12:57:41Z (READY; branch fix/parallel-edition-icon-7925 465a1c1f70; shots qa-shots/7925-real 2f4f87b9f675fd861788b4cc594c8bf844a47448)
