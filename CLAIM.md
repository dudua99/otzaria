claim qa-hang-sem
time: 2026-12-29T17:57:23Z
worker: U10 run
what: independent QA of prbody/hang-sem-fix (QA.md + notes/hang29.md)

2026-12-29T18:07:22Z instructions: QA.md + notes/hang29.md (hang-sem) + prbody/hang-sem-fix. done so far: new test fails on dev (3984) passes on branch 7cbdd580e. next: own scenarios (focus after dialog/panel, AdaptiveSidePane twin ModalRoute.of dependency, background load under dialog), suites branch vs dev.

2026-12-29T18:10:55Z finding: page-shape books in background tabs still rebuild (SimpleTextViewer._isFocusInAnotherRoute -> ModalRoute.of(context)): 3954 background rebuilds with 4 tabs on branch. next: test (page-shape variant of the dialog test) then fix on fix/dialog-rebuilds-background-tabs-8418.
