claim: qa-lib8187 by worker 00-G at 2026-12-27T05:59:02Z
what: independent QA of prbody/lib8187-fix (SeforimAcronymizer patches) per QA.md + QUEUE row lib8187 qa
instructions: QA.md + notes/ms27.md section lib8187 + QUEUE row
wip: wip/qa-lib8187 (none yet)
next: read prbody/lib8187-fix, fetch wip/fix-lib8187, set up SeforimAcronymizer
heartbeat: 2026-12-27T06:06:12Z
wip: wip/qa-lib8187 90d22eacb1b10ebe5fcf562d0cf0e3552c8dcffa
done so far:
- patches apply on dcbce5e and on PR #150; validate-db passes; ownership test fails 4 before; alias pair diff = 6 out, 2 in (base.pairs/qa.pairs in wip)
- running: /tmp/q/run.sh on v44 base / patched / exp (exp = also drop other bare one-word aliases), 729 own queries
next: compare base vs patched (only intended changes?), exp vs patched (numbers per alias), write prbody/lib8187-qa
done: prbody/lib8187-qa e60e0c733 (wip/qa-lib8187 8ca4d8a21) 2026-12-27T06:15:18Z
