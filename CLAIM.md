claim: qa-pdfrx390
time: 2027-01-01T18:43:40Z
worker: 00-C
what: independent QA per QA.md of prbody/pdfrx390-fix (branch fix/pdfrx-390 @ a55ccaeae)
instructions: QA.md + notes/jan01.md pdfrx390
heartbeat: 2027-01-01T18:45:39Z
done so far:
- pin b6f53307 = 1 commit over 5ac52cd8 (in 3.9.0); its lib diff lines == 0cfe4095 (#939 as merged), test file identical. Confirmed.
- branch a55ccaeae merges clean with dev 8bd2d6a12; lock hosted-names check OK; pub get with Flutter 3.50.4 keeps pdfrx 3.9.1 (only the window_manager quoting rewrite that dev also gets locally).
running: flutter test -j 1 on /tmp/qa_tests.txt (files importing pdfrx + test/pdf_book + test/printing) in /home/user/qamerge (branch merged with dev, local) and /home/user/base (dev). Re-run: same command on both.
next: compare counts, review initial-page change (#935) vs pdf_book_screen onViewerReady/_initialPageNumber guard, write prbody/pdfrx390-qa.
heartbeat: 2027-01-01T19:01:11Z (loop, tests running)
heartbeat: 2027-01-01T19:16:14Z (loop, tests running)
done: prbody/pdfrx390-qa 2cd9c1b45 (READY, no commits needed)
