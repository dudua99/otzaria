claim: qa-7385t
worker: 99-U8
instructions: QA.md + prbody/7385t-fix + notes/7385t.md
wip: none (QA; fixes would go fast-forward on fix/trackpad-tab-swipe-spring-7385)
done so far:
- fail-on-base verified: new test fails on upstream/dev 96f094866 (0.43 vs 0.565), +22 -1
- needs: apt libgtk-3-dev, rustup toolchain 1.99.0 for native assets in flutter test
next: suites test/tabs -j1 branch+base; check macOS BouncingScrollPhysics dragStartDistanceMotionThreshold (3.5px) swallowing via sourceTimeStamp in drag.update
heartbeat: 2026-12-22T05:07:58Z
