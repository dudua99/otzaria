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
