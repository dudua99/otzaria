claim: 2027-01-01T07:33:55Z fix-func44 by worker 00-B
instructions: notes/jan01.md split41/func44 + func40/func41 sections + notes/dec31.md func32
progress 2027-01-01T07:36:41Z: base = origin/refactor/func43 @ 5b32e57c7 + merge origin/refactor/split40 @ af454e4d2 (local branch refactor/func44). Excluded: files of 78 open PRs + our refactor/perf branches since 27.12 + the stack.
candidates (files < 800 lines, so not split41's): _CategoryQueryResolver._facetsForName (174), buildSelectedTextCopy (200), buildDafPrintPdf (194), personal_notes_search_sql _readPage (163), NotificationService.requestPermissions (141)
next: read each, do 3-5, one commit per method
progress 2027-01-01T07:40:51Z: wip/fix-func44 @ 9bd3c5deeb: 3 commits (requestPermissions 141->19, _readPage 163->85, _facetsForName 174->134)
next: related tests branch vs base 439a34939, analyze, format, ui_lint, split_check, merge-tree, prbody
done: prbody/func44-fix cbe5dc14f (READY, branch refactor/func44 @ 9bd3c5dee) 2027-01-01T07:48:45Z
