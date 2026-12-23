claim: fix-7955s
time: 2026-12-23T23:04Z
worker: 99-U7
instructions: WORKER.md + FIX.md + notes/7955s.md (+ notes/in/rev8014.md)
wip: wip/fix-7955s d64ad5571
done so far:
- branch fix/find-ref-numeral-location-7955 @3ab9a12b2 + merge upstream/dev 4badfe05e + revert of 3ab9a12b2 + new test commit (wip)
- new test fails 3/6 on dev (expected), checking that it fails on 3ab9a12b2 (regressions)
plan: keep dev's detection/TOC plan/global search; extra step in _multiWordResults: shorter exact name (namesBookExactly) + numeral tail -> separate TOC request; add only full (non-partial, all tokens) locations, ranking key verifiedLocation after directNameMatch; skip when detection has exact title/alias
next: final real-DB run (gone must be 0; was 0 after cap fix), timing alternating, suites -j1 branch+base, ui_lint, BODY/VERDICT
heartbeat: 2026-12-23T23:30:22Z
heartbeat: 2026-12-23T23:47:25Z (loop, suites running)
