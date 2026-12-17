claim fix-7630d — worker 00-B
instructions: FIX.md + notes/7630d.md
wip: wip/fix-7630d 9c14c9b9e
branch: fix/partially-loaded-diagnostics-7630
done so far:
- test 7766108fb fails on upstream/dev 48208cfd8 (Expected false, Actual true for all-true flags)
- fix 9c14c9b9e: loadedLineFlags?.contains(false) ?? false; root cause f4937f61b
next: related tests branch vs base, ui_lint, merge-tree vs open PRs, prbody
heartbeat: 2026-12-17T21:31:54Z
done: prbody/7630d-fix 45c74511c27df0c483c1f365355cc236a002648d (branch fix/partially-loaded-diagnostics-7630 @ 9c14c9b9e) 2026-12-17T21:38:55Z
