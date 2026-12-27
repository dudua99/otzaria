claim qa-8227f
time: 2026-12-27T05:52:42Z
worker: 00-F
what: independent QA of prbody/8227f-fix, branch feat/calendar-parasha-link-8227 @ 44132a72a (QA.md + QUEUE row)
instructions: QA.md + QUEUE row 8227f qa + notes/ms27.md section 8227f
heartbeat: 2026-12-27T06:03:34Z
done so far:
- weeklyParasha vs hebcal 5 (@hebcal/core Sedra): every day 2020-01-01..2040-12-31, IL+abroad: 15338/15338 equal, 0 mismatch (1246 combined weeks)
- all 54 kosher_dart names vs v41 AltToc 'Parasha' roots: one hit each, start verse = @hebcal/leyning aliyah 1 for all
- cost: ~28 us per weeklyParasha call (JIT, test)
next: tests branch/base, analyze/format/ui_lint, merge-tree vs open PRs, BODY/VERDICT
done: prbody/8227f-qa 941cc2a01 (2026-12-27T06:20:13Z) READY
