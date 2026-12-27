claim: qa-load-links2
time: 2026-12-27T08:03:28Z
worker: 00-A
plan: independent QA of prbody/load-links2-fix (perf/links-opening-single-read-load-links2 @ eeeb3d7e9) per QA.md + notes/round24.md; output prbody/load-links2-qa
instructions: QA.md + notes/round24.md + prbody/load-links2-fix BODY/VERDICT
wip: wip/qa-load-links2 (none yet)
next: read QA.md, BODY.md, diff
update 2026-12-27T08:07:51Z:
done so far: diff read (text_book_bloc.dart:2033 gate on _openingCommentatorsReady), Flutter 3.50.1 in /opt/flutter, pub get ok
next: fail-on-base (worktree ../base upstream/dev 5d32e38bf), own tests: restored tab with explicit commentators + scroll during pending list; suites test/text_book + test/tzurat_hadaf
