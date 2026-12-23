claim: shots-7421s
time: 2026-12-23T06:46:47Z
worker: U10
what: PR #7421 real-app shots of very long section hover (notes/pr23.md 7421s)
instructions: FIX.md + notes/pr23.md section 7421s
wip: wip/shots-7421s (none yet)
next: rebase
done so far:
- 06:48Z env setup started (apt, flutter 3.50.1, v41 library download); no prior harness for 7094 found (prbody/7094fd-fix only has BODY)
next: build linux app on PR head 1a0dfb7ec (cherry-pick onto upstream/dev 5d9aabf7e), shots test integration_test/shots_7421_test.dart: TextBookTab + CommentatorsTab, mouse hover on long sections
- 06:53Z env ready (WPE+lunar libs+libjpeg62, v41 DB+index sha ok), linux debug build running; harness integration_test/shots_7421_test.dart (Tur, אורח חיים: longest section cut, longest not cut, cut row at bottom; 1280x800 + 1024x700)
