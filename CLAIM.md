claim: qa-7385t
worker: 99-U8
instructions: QA.md + prbody/7385t-fix + notes/7385t.md
wip: none (QA; fixes would go fast-forward on fix/trackpad-tab-swipe-spring-7385)
done so far:
- fail-on-base verified: new test fails on upstream/dev 96f094866 (0.43 vs 0.565), +22 -1
- needs: apt libgtk-3-dev, rustup toolchain 1.99.0 for native assets in flutter test
next: merged suite (branch+dev f25feaa3b) test/tabs -j1 vs dev 997; ui_lint; merge-tree vs open PRs; write prbody
heartbeat: 2026-12-22T05:29:06Z
- pushed 404cc64af (macOS: drop sourceTimeStamp; Bouncing threshold swallowed ~19px; new macOS test fails at 616d37b5b, passes)
- branch test/tabs @616d37b5b: 976/976; dev f25feaa3b test/tabs: 997/997; merge-tree vs dev clean
