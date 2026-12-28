claim: qa-8312b
time: 2026-12-28T11:36:36Z
worker: 00-D
what: independent QA of prbody/8312b-fix (feat/calendar-parasha-link-8227 @ 035b8f0f2) per QA.md + notes/new28.md 8312b
instructions: QA.md + notes/new28.md section 8312b
heartbeat: 2026-12-28T11:53:07Z
done so far:
- diff reviewed (LayoutBuilder + Expanded scroll + fixed footer)
- panel-level probe: overflow only under 100px panel height (FlutterTest font); times area collapses to 0 at text scale 1.3-2 in short panels
next: screen-level probe (test/qa_probe, local only), tests branch vs base, merge-tree, prbody/8312b-qa
heartbeat: 2026-12-28T12:08:30Z
- FOUND: on 035b8f0f2 a times panel shorter than the buttons overflows (700x300 phone landscape: panel 105px, RenderFlex overflowed by 19/20/32 px at text scale 1/1.3/1.5); base 44132a72a clean
- wip/qa-8312b: a20666225 failing test, 0830fb39f fix (fixed footer only when panel >= textScaler.scale(180), else old all-scroll layout)
next: probes on fix, suites branch vs 035b8f0f2 vs 44132a72a, analyze/ui_lint, merge-tree, push to feat/calendar-parasha-link-8227, prbody/8312b-qa
heartbeat: 2026-12-28T12:15:27Z
- fix amended locally: 82c4ce070 (hasBoundedHeight guard; first version broke unbounded panels) on top of a20666225; wip/qa-8312b still has the older 0830fb39f
running: flutter test -j 1 test/tools/calendar + personal_tools_responsive on branch (base 44132a72a: +1052 ~12 -3, the 3 fails = the new footer tests)
next: counts, push to feat/calendar-parasha-link-8227, prbody/8312b-qa
done: prbody/8312b-qa 307df99bb (READY; branch feat/calendar-parasha-link-8227 @ 82c4ce070, overflow fix for short panels) 2026-12-28T12:21:05Z
