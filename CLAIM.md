claim: fix-7665r3
worker: 00-D
started: 2026-12-18T13:25:09Z
instructions: FIX.md + QUEUE.md line 7665r3 (+ notes/7665*.md)
plan: fix fold threshold for 'קדימה' in PDF toolbar on feat/reader-forward-next-to-back-7665-r2 @ d03495da60; result prbody/7665r3-fix
heartbeat: 2026-12-18T13:29:54Z
done so far:
- flutter 3.50.1 at /home/user/flutter, pub get ok, branch checked out at d03495da6
- analysis: _AdaptiveTopBarLayout lays out leading (incl. foldable forward) without middleReserve; ReaderNavCenter shows 4 arrows when center>=navButtonsWidth leaving page field ~0
next: probe widget test at 248..264, then failing test + fix
heartbeat: 2026-12-18T13:43:46Z
wip: wip/fix-7665r3 e1a298944
- failing test cbe7da681 (pdf_page_keys_test 'שדה מספר הדף נשאר נלחץ'), fix committed; 7665 tests 5/5 pass
next: related suites branch vs d03495da6, ui_lint, merge-tree, shots, prbody
heartbeat: 2026-12-18T13:59:15Z (loop; suites running: /tmp/runsuite.sh on branch+base with /tmp/suite.txt)
heartbeat: 2026-12-18T14:10:51Z
- real shots done: qa-shots/7665r3 @ 6d1fd6846 (AE=0 all 4; split pane has no page field: isInCombinedView)
next: wait suites (logs /home/user/suite_*.log), write prbody/7665r3-fix + prbody/7665r3-shots
heartbeat: 2026-12-18T14:14:18Z (loop; suites running: /tmp/runsuite.sh on branch+base with /tmp/suite.txt)
done: prbody/7665r3-fix 9228ad79a (READY; branch feat/reader-forward-next-to-back-7665-r2 @ e1a298944; shots qa-shots/7665r3 6d1fd6846, prbody/7665r3-shots cec99db63) 2026-12-18T14:21:08Z
