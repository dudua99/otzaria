claim: qa-find8237
start: 2026-12-31T12:36:01Z
worker: 00-D
instructions: QA.md + notes/dec31.md section find8237 + SHOTS.md
plan: independent QA + real shots of feat/find-ref-personal-pdf-outline-8237 @ bf78a0a4e
done so far:
- flutter 3.50.1 at /opt/flutter; apt gtk deps installed (needed for super_native_extensions build)
- fail-on-base: new test 2 fail on dev aa70ad07f, 4/4 pass on branch bf78a0a4e
- code review: errors (missing/encrypted) -> [] in ReferenceBooksCache._parsePdfOutlineEntries; bounded by maxSecondaryTocLookups=50
next: own break-it tests (200 PDFs, cancel, same-name library book), related tests branch vs base, analyze/format/ui_lint, merge-tree, real shots
heartbeat: 2026-12-31T12:45:56Z
