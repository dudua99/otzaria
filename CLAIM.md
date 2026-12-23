claim: fix-7955s
time: 2026-12-23T23:04Z
worker: 99-U7
instructions: WORKER.md + FIX.md + notes/7955s.md (+ notes/in/rev8014.md)
wip: wip/fix-7955s 756118f1e (squashed: test 93cdfcf81 + fix 756118f1e on top of revert d50f46b64 + merge b5bf969c4)
done so far:
- branch fix/find-ref-numeral-location-7955 @3ab9a12b2 + merge upstream/dev 4badfe05e + revert of 3ab9a12b2 + new test commit (wip)
- new test fails 3/6 on dev (expected), checking that it fails on 3ab9a12b2 (regressions)
plan: keep dev's detection/TOC plan/global search; extra step in _multiWordResults: shorter exact name (namesBookExactly) + numeral tail -> separate TOC request; add only full (non-partial, all tokens) locations, ranking key verifiedLocation after directNameMatch; skip when detection has exact title/alias
next: merged (dev+8068+8106) real-DB compare running; suite rerun; then push fix branch FF + prbody/7955s-fix
heartbeat: 2026-12-23T23:50:05Z
heartbeat: 2026-12-23T23:50:05Z
done: prbody/7955s-fix 6e54a8d (READY; fix/find-ref-numeral-location-7955 @ 756118f1e) 2026-12-23T23:59:29Z
