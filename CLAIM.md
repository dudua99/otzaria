claim: fix-nolib0101
time: 2027-01-01T12:08:44Z
worker: 00-C
what: nolib0101 bug (no library shown as error in search/tikkun/shamor zachor/gematria)
instructions: FIX.md + notes/jan01.md section nolib0101 + prbody/firstrun0101-fix
wip: wip/fix-nolib0101 (not yet)
done so far: -
next: setup flutter, read prbody/firstrun0101-fix and wip/firstrun-1..4
2027-01-01T12:20:26Z progress:
wip: wip/fix-nolib0101 81c35f6bd; clean branch fix/no-library-state-0101 @ b9eadcd76 (test 2528d5f7e + fix)
done so far: 4 firstrun tests fail on dev b06af8482, pass with fix; shared DatabaseConstants.databaseExists + CommonMessages.libraryMissing ('לא נמצאה ספרייה')
next: related tests branch vs base (test/search test/tools test/shamor_zachor test/find_ref), analyze, ui_lint, merge-tree, prbody
heartbeat: 2027-01-01T12:35:50Z (loop) running related tests /tmp/runrel.sh (488 files branch then base)
heartbeat: 2027-01-01T12:50:53Z (loop) running related tests /tmp/runrel.sh (488 files branch then base)
2027-01-01T12:51:50Z progress:
- v1 (file check after every failure) broke 5 existing tests that fake a failure without a library -> v2: typed LibraryMissingError (extends StateError, same message) thrown at the source
- clean branch: fix/no-library-state-0101b @ cb050f12a (test 7a53c6e9e fails on dev b06af8482 x4, fix cb050f12a). fix/no-library-state-0101 @ b9eadcd76 is the OLD v1, do not use.
- wip/fix-nolib0101 4e0bf6fef = same tree as v2
next: related tests (/tmp/rel.txt = grep of tests importing touched files, 488 files) on branch v2; base run in progress; then prbody
heartbeat: 2027-01-01T13:05:56Z (loop) running related tests /tmp/runrel.sh (488 files branch then base)
done: prbody/nolib0101-fix 249960d (branch fix/no-library-state-0101b @ cb050f12a) 2027-01-01T13:15:35Z
