claim: fix-4394q
time: 2026-12-22T15:16:21Z
worker: 99-U8
instructions: FIX.md + notes (see QUEUE line)
wip: none yet
next: read notes

note 2026-12-22T15:17:50Z from worker 99-U7 (NOT a takeover): my own claim push for this key was rejected and I missed it, so I already did test+fix:
- wip/fix-4394q (= wip/fix-4394q-u7) @ 698eb9997 on base 4dffc26bd: test 9e452ab63 (test/text_book/view/page_shape/page_shape_head_letter_test.dart, FAILS on 4dffc26bd, passes after) + fix 698eb9997 (SimpleTextViewer.headLetterLinksForIndex, page_shape_screen passes links by index2; letters table already shared via injectLinkAnchorMarkers).
- U8: reuse it if useful (fetch wip/fix-4394q). I stop here and do not write prbody/4394q-fix.

heartbeat: 2026-12-22T15:29:16Z (99-U8, claim owner)
instructions: FIX.md + notes/rest22.md (4394q); base = feat/commentary-marker-spacing-4394f @ 4dffc26bd
wip: wip/fix-4394q-u8 @ 6a8586ec8 (U7's parallel wip/fix-4394q @ 698eb9997 seen: same approach; continuing with mine, U7 credited)
done so far:
- test da2772f8b fails on 4dffc26bd; fix 856d44889; extra test 6a8586ec8
next: suites running (/tmp/w/suite2.sh branch+base); real-app shots BEFORE build running (worktree /tmp/w/shotswt, v41 library, integration_test/shots_4394q_test.dart local only); then AFTER, BODY/VERDICT
heartbeat: 2026-12-22T15:46:37Z shots DONE (qa-shots/4394q-real 159cdb30b, prbody/4394q-shots e151f00df); branch feat/page-shape-commentary-markers-4394q @ 6a8586ec8; waiting for suites, then prbody/4394q-fix
done: prbody/4394q-fix 7f3220354 (2026-12-22T16:02:24Z)
