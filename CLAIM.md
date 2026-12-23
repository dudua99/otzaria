claim: qa-offD
time: 2026-12-23T11:10:17Z
worker: 99-U1
what: independent QA of prbody/offD-fix (Otzaria_Offline_update#414 patch)
instructions: WORKER.md + QA.md + notes/off23.md (general + offD)
next: read prbody/offD-fix, apply patch on Offline_update main, review + tests
done so far:
- patch applies on Otzaria_Offline_update main 3dd8c81; code read (controller/status/screen)
next: run custom_apps tests on fix and base, analyze/format, edge cases
heartbeat: 2026-12-23T11:21:01Z
done so far:
- fail-on-base OK (3 new tests fail on main 3dd8c81), fix 155/4skip in custom_apps+updates
- found: reason text stored translated -> stale after AppL10n.use; reworked to store error, new test fails on original patch
next: related suites qa vs base, then format-patch + prbody/offD-qa
heartbeat: 2026-12-23T11:25:25Z
done: prbody/offD-qa a1ac2ba6df5eb4681480e40b2257d39c784a2a03 (READY + 0002 language fix)
time: 2026-12-23T11:30:04Z
