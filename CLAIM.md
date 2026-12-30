claim perf30-first
UTC: 2026-12-30T00:15:26Z
worker: U10
will do: first vs second use timings (search, find-ref, book open, commentary pane, settings)
instructions: notes/round29.md perf29 rules + notes/new29d.md perf30-first
wip: wip/fix-perf30-first 30148d08a04c586b075b8b38839055067490cfde
instructions: notes/round29.md perf29 rules + notes/new29d.md perf30-first
done so far:
- find-ref first vs second query measured (NOTES.md in wip)
next: break down the ~500ms extra of the first find-ref query; then first text search, first book open, commentary pane, settings
heartbeat: 2026-12-30T00:19:07Z
wip: wip/fix-perf30-first c74dbeba6494a3b89c67a35158656b3e70a3aece
done so far:
- find-ref: first vs second use about 110ms in an app-like state (JIT). The earlier 500ms was a harness artifact. Typing while the panel prewarm runs costs +250-300ms; measure in AOT. Details in NOTES.md
next: Linux profile build + v44 library + index (SHOTS.md). Measure the first text search, first book open, first commentary pane, first settings, and find-ref typeAtOnce in AOT. Fix only a gap >300ms, nothing new before the first frame
interrupted: U10 run time limit (3h), clean handoff 2026-12-30T00:22:46Z
