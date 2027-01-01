claim: 2027-01-01T05:51:27Z worker 00-E
unit: qa-speed56 (QA backlog: prbody/speed56-fix READY)
instructions: QA.md + notes/jan01.md section speed56 + notes/round29.md perf rules
wip: wip/qa-speed56 (not yet)
done so far: -
next: read prbody/speed56-fix, setup flutter, checkout the branch, reproduce measurements
heartbeat: 2027-01-01T05:58:30Z
done so far:
- flutter 3.50.1 at ~/flutter; apt zstd libgtk-3-dev pkg-config needed
- new test pdf_zoom_bar_rebuild_test fails on dev 1c6c0fe91 (line 176 barBuilds)
- lib diff read: both zoom paths (_applyZoom, controller listener) require isReady, so dropping zoom from buildWhen loses nothing
running: flutter test -j 2 test/pdf_book test/tabs on branch and on a dev worktree
next: compare counts, analyze/format/ui_lint, merge-tree vs open PRs, VERDICT/BODY -> prbody/speed56-qa
done: prbody/speed56-qa 384e777 (READY, branch perf/pdf-0101 @ b938d0472) 2027-01-01T06:16:23Z
