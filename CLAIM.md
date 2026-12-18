2026-12-18T08:59:17Z worker 00-G: QA of prbody/7715r2-fix (fix/close-emptied-window-7715-r2 @ bb425e9ea) per QA.md + notes/7715.md ROUND 2 -> prbody/7715r2-qa
wip: wip/qa-7715r2 (none yet)
instructions: QA.md + notes/7715.md
done so far: claimed
next: setup flutter, verify tests fail on old head/base
2026-12-18T09:09:22Z progress: flutter 3.50.1 at /home/user/work/flutter (needs apt libgtk-3-dev for native build). Verified: new close tests 5/5 pass on branch bb425e9ea; on old head 9fe0b8a69 (merge, closeHandler sig adapted) 3 fail (closeRequests 1≠0, destroyed true×2).
next: format/analyze/ui_lint, suites test/core/windowing test/navigation test/tabs on branch vs base, merge-tree vs open PRs
heartbeat: 2026-12-18T09:25:18Z (loop)
2026-12-18T09:37:13Z done: prbody/7715r2-qa 3a49b8d1f (READY; branch head bb425e9ea unchanged)
